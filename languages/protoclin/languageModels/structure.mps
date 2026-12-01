<?xml version='1.0' encoding='utf-8'?>
<model ref="r:b7f759d8-608a-56b5-a971-0ce582b3f9ea(protoclin.structure)">
  <persistence version="9" />
  <languages>
    <devkit ref="78434eb8-b0e5-444b-850d-e7c4ad2da9ab(jetbrains.mps.devkit.aspect.structure)" />
  </languages>
  <imports>
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
  </imports>
  <registry>
    <language id="c72da2b9-7cce-4447-8389-f407dc1158b7" name="jetbrains.mps.lang.structure">
      <concept id="1071489090640" name="jetbrains.mps.lang.structure.structure.ConceptDeclaration" flags="ig" index="1TIwiD">
        <property id="1096454100552" name="rootable" index="19KtqR" />
        <reference id="1071489389519" name="extends" index="1TJDcQ" />
        <child id="1169129564478" name="implements" index="PzmwI" />
      </concept>
      <concept id="1169125787135" name="jetbrains.mps.lang.structure.structure.AbstractConceptDeclaration" flags="ig" index="PkWjJ">
        <child id="1071489727083" name="linkDeclaration" index="1TKVEi" />
        <property id="6714410169261853888" name="conceptId" index="EcuMT" />
        <property id="4628067390765956802" name="abstract" index="R5$K7" />
      </concept>
      <concept id="1169127622168" name="jetbrains.mps.lang.structure.structure.InterfaceConceptReference" flags="ig" index="PrWs8">
        <reference id="1169127628841" name="intfc" index="PrY4T" />
      </concept>
      <concept id="1071489288298" name="jetbrains.mps.lang.structure.structure.LinkDeclaration" flags="ig" index="1TJgyj">
        <property id="1071599776563" name="role" index="20kJfa" />
        <property id="1071599893252" name="sourceCardinality" index="20lbJX" />
        <property id="1071599937831" name="metaClass" index="20lmBu" />
        <reference id="1071599976176" name="target" index="20lvS9" />
        <property id="241647608299431140" name="linkId" index="IQ2ns" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="1TIwiD" id="z8yg">
    <property role="TrG5h" value="Protocolo" />
    <property role="EcuMT" value="9210000" />
    <property role="19KtqR" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="z8yu" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
    <node concept="1TJgyj" id="z8yv" role="1TKVEi">
      <property role="20kJfa" value="roles" />
      <property role="IQ2ns" value="9210015" />
      <property role="20lbJX" value="fLJekj5/0..n" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="z8yh" resolve="Rol" />
    </node>
    <node concept="1TJgyj" id="z8yw" role="1TKVEi">
      <property role="20kJfa" value="equipo" />
      <property role="IQ2ns" value="9210016" />
      <property role="20lbJX" value="fLJekj5/0..n" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="z8yi" resolve="Participante" />
    </node>
    <node concept="1TJgyj" id="z8yx" role="1TKVEi">
      <property role="20kJfa" value="eventos" />
      <property role="IQ2ns" value="9210017" />
      <property role="20lbJX" value="fLJekj5/0..n" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="z8yj" resolve="Evento" />
    </node>
    <node concept="1TJgyj" id="z8yy" role="1TKVEi">
      <property role="20kJfa" value="estados" />
      <property role="IQ2ns" value="9210018" />
      <property role="20lbJX" value="fLJekj5/0..n" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="z8ym" resolve="Estado" />
    </node>
    <node concept="1TJgyj" id="z8yz" role="1TKVEi">
      <property role="20kJfa" value="transiciones" />
      <property role="IQ2ns" value="9210019" />
      <property role="20lbJX" value="fLJekj5/0..n" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="z8yq" resolve="Transicion" />
    </node>
    <node concept="1TJgyj" id="z8y$" role="1TKVEi">
      <property role="20kJfa" value="reglas" />
      <property role="IQ2ns" value="9210020" />
      <property role="20lbJX" value="fLJekj5/0..n" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="z8yt" resolve="Precedencia" />
    </node>
  </node>
  <node concept="1TIwiD" id="z8yh">
    <property role="TrG5h" value="Rol" />
    <property role="EcuMT" value="9210001" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="z8y_" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="z8yi">
    <property role="TrG5h" value="Participante" />
    <property role="EcuMT" value="9210002" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="z8yA" role="1TKVEi">
      <property role="20kJfa" value="rol" />
      <property role="IQ2ns" value="9210022" />
      <property role="20lbJX" value="fLJekj4/1" />
      <ref role="20lvS9" node="z8yh" resolve="Rol" />
    </node>
  </node>
  <node concept="1TIwiD" id="z8yj">
    <property role="TrG5h" value="Evento" />
    <property role="EcuMT" value="9210003" />
    <property role="R5$K7" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="z8yB" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="z8yk">
    <property role="TrG5h" value="EventoClinico" />
    <property role="EcuMT" value="9210004" />
    <ref role="1TJDcQ" node="z8yj" resolve="Evento" />
    <node concept="1TJgyj" id="z8yC" role="1TKVEi">
      <property role="20kJfa" value="ejecutor" />
      <property role="IQ2ns" value="9210024" />
      <property role="20lbJX" value="fLJekj4/1" />
      <ref role="20lvS9" node="z8yh" resolve="Rol" />
    </node>
  </node>
  <node concept="1TIwiD" id="z8yl">
    <property role="TrG5h" value="EventoTemporal" />
    <property role="EcuMT" value="9210005" />
    <ref role="1TJDcQ" node="z8yj" resolve="Evento" />
  </node>
  <node concept="1TIwiD" id="z8ym">
    <property role="TrG5h" value="Estado" />
    <property role="EcuMT" value="9210006" />
    <property role="R5$K7" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="z8yD" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="z8yn">
    <property role="TrG5h" value="Inicial" />
    <property role="EcuMT" value="9210007" />
    <ref role="1TJDcQ" node="z8ym" resolve="Estado" />
  </node>
  <node concept="1TIwiD" id="z8yo">
    <property role="TrG5h" value="Intermedio" />
    <property role="EcuMT" value="9210008" />
    <ref role="1TJDcQ" node="z8ym" resolve="Estado" />
  </node>
  <node concept="1TIwiD" id="z8yp">
    <property role="TrG5h" value="Cierre" />
    <property role="EcuMT" value="9210009" />
    <ref role="1TJDcQ" node="z8ym" resolve="Estado" />
  </node>
  <node concept="1TIwiD" id="z8yq">
    <property role="TrG5h" value="Transicion" />
    <property role="EcuMT" value="9210010" />
    <property role="R5$K7" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="z8yE" role="1TKVEi">
      <property role="20kJfa" value="origen" />
      <property role="IQ2ns" value="9210026" />
      <property role="20lbJX" value="fLJekj4/1" />
      <ref role="20lvS9" node="z8ym" resolve="Estado" />
    </node>
    <node concept="1TJgyj" id="z8yF" role="1TKVEi">
      <property role="20kJfa" value="destino" />
      <property role="IQ2ns" value="9210027" />
      <property role="20lbJX" value="fLJekj4/1" />
      <ref role="20lvS9" node="z8ym" resolve="Estado" />
    </node>
  </node>
  <node concept="1TIwiD" id="z8yr">
    <property role="TrG5h" value="PasoEvento" />
    <property role="EcuMT" value="9210011" />
    <ref role="1TJDcQ" node="z8yq" resolve="Transicion" />
    <node concept="1TJgyj" id="z8yG" role="1TKVEi">
      <property role="20kJfa" value="evento" />
      <property role="IQ2ns" value="9210028" />
      <property role="20lbJX" value="fLJekj4/1" />
      <ref role="20lvS9" node="z8yj" resolve="Evento" />
    </node>
  </node>
  <node concept="1TIwiD" id="z8ys">
    <property role="TrG5h" value="PasoSilencioso" />
    <property role="EcuMT" value="9210012" />
    <ref role="1TJDcQ" node="z8yq" resolve="Transicion" />
  </node>
  <node concept="1TIwiD" id="z8yt">
    <property role="TrG5h" value="Precedencia" />
    <property role="EcuMT" value="9210013" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="z8yH" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
    <node concept="1TJgyj" id="z8yI" role="1TKVEi">
      <property role="20kJfa" value="previo" />
      <property role="IQ2ns" value="9210030" />
      <property role="20lbJX" value="fLJekj4/1" />
      <ref role="20lvS9" node="z8yj" resolve="Evento" />
    </node>
    <node concept="1TJgyj" id="z8yJ" role="1TKVEi">
      <property role="20kJfa" value="restringido" />
      <property role="IQ2ns" value="9210031" />
      <property role="20lbJX" value="fLJekj4/1" />
      <ref role="20lvS9" node="z8yj" resolve="Evento" />
    </node>
  </node>
</model>