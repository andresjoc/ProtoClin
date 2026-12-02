# ProtoClin

ProtoClin es un lenguaje de JetBrains MPS para modelar flujos académicos de atención y verificar su estructura y sus reglas de precedencia. Cada protocolo declara sus roles, participantes, eventos y estados. El editor organiza las declaraciones en bloques y representa cada transición en una fila.

## Abrir y probar

1. En JetBrains MPS, elige **File → Open** y selecciona la carpeta que contiene este archivo y el directorio oculto `.mps`. La versión utilizada para construir el proyecto es **MPS 2026.2**.
2. Ejecuta **Rebuild Project**. En la solución `protoclin.sandbox`, abre el modelo `Triaje` y después su raíz `Triaje`.
3. Encontrarás un camino desde Ingreso hasta Alta. El evento valorar habilita el tratamiento. Abre el modelo `Atajo` para ver lo que cambia al introducir un arco directo con el evento tratar.
4. Para crear otro caso, agrega una raíz **Protocolo** a un modelo que use el lenguaje `protoclin`. Declara un rol, agrégalo al equipo, declara dos eventos, un estado inicial y un cierre. En cada fila de transición selecciona sus referencias. Agrega una regla **Precedencia** con los eventos previo y restringido.
5. La comprobación del protocolo muestra los diagnósticos en la raíz. La generación con **Make** escribe un informe Markdown por protocolo en `sandbox/source_gen/protoclin/sandbox/<modelo>/`. Para los modelos que contienen errores intencionales, el objetivo de Ant `sandbox` permite regenerar también sus informes.

## Verificación desde PowerShell

La distribución de MPS incluye Ant. El script usa el JDK indicado y compila el runtime desde su fuente Java. Sustituye las rutas de ejemplo por las de tu instalación.

```powershell
.\verificar.ps1 -MpsHome 'C:\Herramientas\MPS 2026.2' -JdkHome 'C:\Herramientas\jdk-25'
```

La ejecución completa genera el lenguaje y la Sandbox, ejecuta las pruebas de `jetbrains.mps.lang.test` y contrasta ocho informes con los resultados esperados. Los resultados JUnit quedan en `build/test-reports`. Para repetir únicamente los tests ya generados, añade `-Objetivo tests`. Para comprobar la generación después de editar modelos, usa `-Objetivo sandbox`.

## Casos de la Sandbox

| Modelo | Qué permite comprobar |
| --- | --- |
| Triaje | El camino valorar · tratar respeta la precedencia y llega a Alta. |
| Medicacion | Una preparación opcional incluye un paso silencioso. |
| Observacion | Un ciclo temporal permite esperar y conserva una salida. |
| DestinoAjeno | Una transición apunta a un estado de otro protocolo. El enlace persiste en este modelo de prueba y queda fuera del alcance permitido por el editor. |
| RolAusente | El evento tratar tiene un ejecutor declarado que falta en el equipo participante. |
| DosIniciales | La existencia de dos estados iniciales impide elegir el origen único. |
| Atajo | Archivo es inalcanzable y Abandono carece de cierre. El testigo mínimo de la violación es tratar. |
| AtajoSilencioso | Un ciclo λ comprueba la terminación de la búsqueda. El testigo observable sigue siendo tratar. |

## Diseño y archivos

- `languages/protoclin/languageModels` contiene Structure, Editor, Constraints, Typesystem y TextGen. Se usan 14 conceptos del dominio, herencia en tres familias y la interfaz de MPS INamedConcept.
- `runtime/src/protoclin/runtime/Verifier.java` implementa las comprobaciones estáticas, la búsqueda directa, la búsqueda inversa desde los cierres y el producto con un monitor de precedencia. `runtime/lib` incluye el JAR que MPS carga al abrir el proyecto.
- `sandbox/models/pruebas@tests.mps` contiene las pruebas nativas de los diagnósticos. El script verifica por separado el texto generado por TextGen.

La precedencia tiene alcance de protocolo completo. Tras observar una vez el evento previo, todas las ocurrencias posteriores del restringido quedan habilitadas. Los pasos λ consumen cero eventos. Cada testigo informa la secuencia observable y el recorrido concreto que la produce. El diseño formal del Hito 1 acompaña al proyecto.
