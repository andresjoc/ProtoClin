<?xml version='1.0' encoding='utf-8'?>
<model ref="r:571eaf86-2a44-5973-8009-854848343729(protoclin.sandbox.Observacion)">
  <persistence version="9" />
  <languages>
    <use id="45fe6292-6f5c-5be1-ba94-0038c2856d7f" name="protoclin" version="0" />
  </languages>
  <imports />
  <registry>
    <language id="45fe6292-6f5c-5be1-ba94-0038c2856d7f" name="protoclin">
      <concept id="9210000" name="protoclin.structure.Protocolo" flags="ng" index="e4">
        <child id="9210015" name="roles" index="hc" />
        <child id="9210016" name="equipo" index="hd" />
        <child id="9210017" name="eventos" index="he" />
        <child id="9210018" name="estados" index="hf" />
        <child id="9210019" name="transiciones" index="hg" />
        <child id="9210020" name="reglas" index="hh" />
      </concept>
      <concept id="9210001" name="protoclin.structure.Rol" flags="ng" index="e5" />
      <concept id="9210002" name="protoclin.structure.Participante" flags="nn" index="e6">
        <reference id="9210022" name="rol" index="hi" />
      </concept>
      <concept id="9210004" name="protoclin.structure.EventoClinico" flags="nn" index="e8">
        <reference id="9210024" name="ejecutor" index="hj" />
      </concept>
      <concept id="9210007" name="protoclin.structure.Inicial" flags="nn" index="eb" />
      <concept id="9210008" name="protoclin.structure.Intermedio" flags="nn" index="ec" />
      <concept id="9210009" name="protoclin.structure.Cierre" flags="nn" index="ed" />
      <concept id="9210011" name="protoclin.structure.PasoEvento" flags="nn" index="ef">
        <reference id="9210028" name="evento" index="hm" />
      </concept>
      <concept id="9210010" name="protoclin.structure.Transicion" flags="nn" index="ee">
        <reference id="9210026" name="origen" index="hk" />
        <reference id="9210027" name="destino" index="hl" />
      </concept>
      <concept id="9210005" name="protoclin.structure.EventoTemporal" flags="nn" index="e9" />
      <concept id="9210013" name="protoclin.structure.Precedencia" flags="ng" index="eh">
        <reference id="9210030" name="previo" index="hn" />
        <reference id="9210031" name="restringido" index="ho" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="e4" id="z8B0">
    <property role="TrG5h" value="Observacion" />
    <node concept="e5" id="z8B1" role="hc">
      <property role="TrG5h" value="Médico" />
    </node>
    <node concept="e6" id="z8B2" role="hd">
      <ref role="hi" node="z8B1" resolve="Médico" />
    </node>
    <node concept="e8" id="z8B3" role="he">
      <property role="TrG5h" value="registrar" />
      <ref role="hj" node="z8B1" resolve="Médico" />
    </node>
    <node concept="e8" id="z8B4" role="he">
      <property role="TrG5h" value="cerrar" />
      <ref role="hj" node="z8B1" resolve="Médico" />
    </node>
    <node concept="eb" id="z8B5" role="hf">
      <property role="TrG5h" value="Ingreso" />
    </node>
    <node concept="ec" id="z8B6" role="hf">
      <property role="TrG5h" value="Valorado" />
    </node>
    <node concept="ed" id="z8B7" role="hf">
      <property role="TrG5h" value="Alta" />
    </node>
    <node concept="ef" id="z8B8" role="hg">
      <ref role="hk" node="z8B5" resolve="Ingreso" />
      <ref role="hl" node="z8B6" resolve="Valorado" />
      <ref role="hm" node="z8B3" resolve="registrar" />
    </node>
    <node concept="ef" id="z8B9" role="hg">
      <ref role="hk" node="z8B6" resolve="Valorado" />
      <ref role="hl" node="z8B7" resolve="Alta" />
      <ref role="hm" node="z8B4" resolve="cerrar" />
    </node>
    <node concept="e9" id="z8Ba" role="he">
      <property role="TrG5h" value="espera" />
    </node>
    <node concept="ef" id="z8Bb" role="hg">
      <ref role="hk" node="z8B6" resolve="Valorado" />
      <ref role="hl" node="z8B6" resolve="Valorado" />
      <ref role="hm" node="z8Ba" resolve="espera" />
    </node>
    <node concept="eh" id="z8Bc" role="hh">
      <property role="TrG5h" value="OrdenSeguro" />
      <ref role="hn" node="z8B3" resolve="registrar" />
      <ref role="ho" node="z8B4" resolve="cerrar" />
    </node>
  </node>
</model>