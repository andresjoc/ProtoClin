package protoclin.runtime;

import java.util.*;
import org.jetbrains.mps.openapi.model.SNode;
import org.jetbrains.mps.openapi.language.SReferenceLink;

/** Analiza los nodos de un protocolo dentro de una acción de lectura de MPS. */
public final class Verifier {
    private Verifier() {}

    private static String type(SNode n) { return n.getConcept().getName(); }

    private static List<SNode> children(SNode n, String role) {
        List<SNode> result = new ArrayList<>();
        for (SNode child : n.getChildren()) {
            if (child.getContainmentLink().getName().equals(role)) result.add(child);
        }
        return result;
    }

    private static SNode target(SNode n, String role) {
        for (SReferenceLink link : n.getConcept().getReferenceLinks()) {
            if (link.getName().equals(role)) return n.getReferenceTarget(link);
        }
        return null;
    }

    private static Set<SNode> ofType(List<SNode> nodes, String concept) {
        Set<SNode> matches = new LinkedHashSet<>();
        for (SNode node : nodes) if (type(node).equals(concept)) matches.add(node);
        return matches;
    }

    public static String staticError(SNode p) {
        for (String group : List.of("roles", "estados", "eventos", "reglas")) {
            var names = new HashSet<String>();
            for (SNode item : children(p, group)) {
                String name = item.getName();
                if (name == null || name.isBlank() || !names.add(name))
                    return "C0 · Se requieren nombres distintos y no vacíos en " + group + ".";
            }
        }
        List<SNode> states = children(p, "estados");
        if (ofType(states, "Inicial").size() != 1) return "C3 · Se requiere exactamente un estado inicial.";
        Set<SNode> roles = new HashSet<>(children(p, "roles"));
        Set<SNode> participants = new HashSet<>();
        Set<SNode> events = new HashSet<>(children(p, "eventos"));
        Set<SNode> localStates = new HashSet<>(states);
        for (SNode participant : children(p, "equipo")) {
            SNode role = target(participant, "rol");
            if (!roles.contains(role)) return "C2 · Participante ajeno al protocolo.";
            participants.add(role);
        }
        for (SNode event : events) {
            if (type(event).equals("EventoClinico") && !roles.contains(target(event, "ejecutor")))
                return "C2 · El evento requiere un rol declarado.";
        }
        for (SNode edge : children(p, "transiciones")) {
            if (!localStates.contains(target(edge, "origen")) || !localStates.contains(target(edge, "destino")))
                return "C1 · Origen y destino deben pertenecer al protocolo.";
            if (!type(edge).equals("PasoEvento")) continue;
            SNode event = target(edge, "evento");
            if (!events.contains(event)) return "C2 · Evento ajeno al protocolo.";
            if (type(event).equals("EventoClinico") && !participants.contains(target(event, "ejecutor")))
                return "T1 · El rol de «" + event.getName() + "» no participa en el protocolo.";
        }
        for (SNode rule : children(p, "reglas")) {
            SNode before = target(rule, "previo"), restricted = target(rule, "restringido");
            if (!events.contains(before) || !events.contains(restricted) || before.equals(restricted))
                return "C4 · La regla requiere dos eventos locales distintos.";
        }
        return "";
    }

    private record Edge(SNode from, SNode event, SNode to) {}
    private record Position(SNode state, int monitor) {}
    private record Visit(Position position, int distance) {}
    private record Parent(Position previous, Edge edge) {}

    private static Map<SNode, List<Edge>> index(List<Edge> edges, boolean reverse) {
        Map<SNode, List<Edge>> result = new HashMap<>();
        for (Edge e : edges) result.computeIfAbsent(reverse ? e.to : e.from, k -> new ArrayList<>()).add(e);
        return result;
    }

    private static Set<SNode> reachable(Collection<SNode> seeds, Map<SNode, List<Edge>> graph, boolean reverse) {
        Set<SNode> seen = new LinkedHashSet<>(seeds);
        var queue = new ArrayDeque<>(seeds);
        while (!queue.isEmpty()) {
            for (Edge edge : graph.getOrDefault(queue.remove(), List.of())) {
                SNode next = reverse ? edge.from : edge.to;
                if (seen.add(next)) queue.add(next);
            }
        }
        return seen;
    }

    // BFS 0-1. Las aristas silenciosas cuestan cero eventos observables.
    private static Optional<List<Edge>> witness(SNode initial, Map<SNode, List<Edge>> graph, SNode rule) {
        SNode required = target(rule, "previo"), restricted = target(rule, "restringido");
        var start = new Position(initial, 0);
        var queue = new ArrayDeque<Visit>();
        var distances = new HashMap<Position, Integer>();
        var parents = new HashMap<Position, Parent>();
        queue.add(new Visit(start, 0));
        distances.put(start, 0);
        while (!queue.isEmpty()) {
            Visit v = queue.removeFirst();
            Position pos = v.position;
            if (v.distance != distances.get(pos)) continue;
            if (pos.monitor == 2) {
                var path = new LinkedList<Edge>();
                while (!pos.equals(start)) {
                    Parent parent = parents.get(pos);
                    path.addFirst(parent.edge);
                    pos = parent.previous;
                }
                return Optional.of(path);
            }
            for (Edge e : graph.getOrDefault(pos.state, List.of())) {
                int monitor = pos.monitor;
                if (monitor == 0 && required.equals(e.event)) monitor = 1;
                else if (monitor == 0 && restricted.equals(e.event)) monitor = 2;
                var next = new Position(e.to, monitor);
                int cost = e.event == null ? 0 : 1;
                int distance = v.distance + cost;
                if (distance >= distances.getOrDefault(next, Integer.MAX_VALUE)) continue;
                distances.put(next, distance);
                parents.put(next, new Parent(pos, e));
                var pending = new Visit(next, distance);
                if (cost == 0) queue.addFirst(pending);
                else queue.addLast(pending);
            }
        }
        return Optional.empty();
    }

    private static String names(Collection<SNode> nodes) {
        if (nodes.isEmpty()) return "ninguno";
        return String.join(", ", nodes.stream().map(SNode::getName).toList());
    }

    public static String finding(SNode p) {
        if (!staticError(p).isEmpty()) return "";
        return analyze(p, true);
    }

    public static String report(SNode p) {
        return analyze(p, false);
    }

    private static String analyze(SNode p, boolean diagnosticsOnly) {
        StringBuilder out = new StringBuilder("# " + p.getName() + "\n\n");
        String error = staticError(p);
        if (!error.isEmpty()) return out + "Modelo inválido. " + error + "\n";
        List<SNode> states = children(p, "estados");
        SNode initial = ofType(states, "Inicial").iterator().next();
        var edges = children(p, "transiciones").stream()
            .map(n -> new Edge(target(n, "origen"), target(n, "evento"), target(n, "destino"))).toList();
        var graph = index(edges, false);
        var reached = reachable(List.of(initial), graph, false);
        var canClose = reachable(ofType(states, "Cierre"), index(edges, true), true);
        var unreachable = new LinkedHashSet<>(states);
        unreachable.removeAll(reached);
        var dead = new LinkedHashSet<>(reached);
        dead.removeAll(canClose);
        var diagnostics = new ArrayList<String>();
        if (!unreachable.isEmpty()) diagnostics.add("Inalcanzables: " + names(unreachable));
        if (!dead.isEmpty()) diagnostics.add("Sin cierre: " + names(dead));
        out.append("- Estados inalcanzables: ").append(names(unreachable)).append("\n");
        out.append("- Estados alcanzables sin cierre posible: ").append(names(dead)).append("\n");
        for (SNode rule : children(p, "reglas")) {
            var path = witness(initial, graph, rule);
            out.append("\n## ").append(rule.getName()).append("\n\n");
            if (path.isEmpty()) {
                out.append("Cumple en todas las trazas ejecutables.\n");
            } else {
                List<String> word = new ArrayList<>();
                StringBuilder route = new StringBuilder(initial.getName());
                for (Edge e : path.get()) {
                    String label = e.event == null ? "λ" : e.event.getName();
                    if (e.event != null) word.add(label);
                    route.append(" —").append(label).append("→ ").append(e.to.getName());
                }
                out.append("Incumple. Contraejemplo mínimo: ").append(String.join(" · ", word));
                diagnostics.add(rule.getName() + " incumple: " + String.join(" · ", word));
                out.append("\n\nRecorrido: ").append(route).append("\n");
            }
        }
        return diagnosticsOnly ? String.join(". ", diagnostics) : out.toString();
    }
}
