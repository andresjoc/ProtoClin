<?xml version='1.0' encoding='utf-8'?>
<model ref="r:758462ed-2b0f-5f26-8660-6a233d9a807c(protoclin.sandbox.pruebas@tests)">
  <persistence version="9" />
  <languages>
    <use id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test" version="6" />
    <use id="f61473f9-130f-42f6-b98d-6c438812c2f6" name="jetbrains.mps.baseLanguage.unitTest" version="1" />
    <use id="45fe6292-6f5c-5be1-ba94-0038c2856d7f" name="protoclin" version="0" />
  </languages>
  <imports />
  <registry>
    <language id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test">
      <concept id="1216913645126" name="jetbrains.mps.lang.test.structure.NodesTestCase" flags="lg" index="1lH9Xt">
        <child id="1217501822150" name="nodesToCheck" index="1SKRRt" />
        <property id="2616911529524314943" name="accessMode" index="3DII0k" />
      </concept>
      <concept id="1216989428737" name="jetbrains.mps.lang.test.structure.TestNode" flags="ng" index="1qefOq">
        <child id="1216989461394" name="nodeToCheck" index="1qenE9" />
      </concept>
      <concept id="1215603922101" name="jetbrains.mps.lang.test.structure.NodeOperationsContainer" flags="ng" index="7CXmI">
        <child id="1215604436604" name="nodeOperations" index="7EUXB" />
      </concept>
      <concept id="1215607067978" name="jetbrains.mps.lang.test.structure.CheckNodeForErrorMessagesOperation" flags="ng" index="7OXhh">
        <property id="3743352646565420194" name="includeSelf" index="GvXf4" />
      </concept>
      <concept id="7835233914436786109" name="jetbrains.mps.lang.test.structure.NodeUnknownErrorCheckOperation" flags="ng" index="mDk06" />
      <concept id="7835233914439520906" name="jetbrains.mps.lang.test.structure.AbstractNodeRuleCheckOperation" flags="ng" index="mZCkL">
        <child id="710597951278798299" name="expectedMessage" index="1DMPz9" />
      </concept>
      <concept id="710597951278798236" name="jetbrains.mps.lang.test.structure.ExpectedMessageContainer" flags="ng" index="1DMPye">
        <property id="710597951278798237" name="text" index="1DMPyf" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <child id="5169995583184591170" name="smodelAttribute" index="lGtFl" />
      </concept>
    </language>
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
      <concept id="9210013" name="protoclin.structure.Precedencia" flags="ng" index="eh">
        <reference id="9210030" name="previo" index="hn" />
        <reference id="9210031" name="restringido" index="ho" />
      </concept>
      <concept id="9210012" name="protoclin.structure.PasoSilencioso" flags="nn" index="eg" />
      <concept id="9210005" name="protoclin.structure.EventoTemporal" flags="nn" index="e9" />
    </language>
  </registry>
  <node concept="1lH9Xt" id="z8Cl">
    <property role="TrG5h" value="PruebaTriaje" />
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <node concept="1qefOq" id="z8Cm" role="1SKRRt">
      <node concept="e4" id="z8Cn" role="1qenE9">
        <property role="TrG5h" value="Triaje" />
        <node concept="e5" id="z8Co" role="hc">
          <property role="TrG5h" value="Médico" />
        </node>
        <node concept="e6" id="z8Cp" role="hd">
          <ref role="hi" node="z8Co" resolve="Médico" />
        </node>
        <node concept="e8" id="z8Cq" role="he">
          <property role="TrG5h" value="valorar" />
          <ref role="hj" node="z8Co" resolve="Médico" />
        </node>
        <node concept="e8" id="z8Cr" role="he">
          <property role="TrG5h" value="tratar" />
          <ref role="hj" node="z8Co" resolve="Médico" />
        </node>
        <node concept="eb" id="z8Cs" role="hf">
          <property role="TrG5h" value="Ingreso" />
        </node>
        <node concept="ec" id="z8Ct" role="hf">
          <property role="TrG5h" value="Valorado" />
        </node>
        <node concept="ed" id="z8Cu" role="hf">
          <property role="TrG5h" value="Alta" />
        </node>
        <node concept="ef" id="z8Cv" role="hg">
          <ref role="hk" node="z8Cs" resolve="Ingreso" />
          <ref role="hl" node="z8Ct" resolve="Valorado" />
          <ref role="hm" node="z8Cq" resolve="valorar" />
        </node>
        <node concept="ef" id="z8Cw" role="hg">
          <ref role="hk" node="z8Ct" resolve="Valorado" />
          <ref role="hl" node="z8Cu" resolve="Alta" />
          <ref role="hm" node="z8Cr" resolve="tratar" />
        </node>
        <node concept="eh" id="z8Cx" role="hh">
          <property role="TrG5h" value="OrdenSeguro" />
          <ref role="hn" node="z8Cq" resolve="valorar" />
          <ref role="ho" node="z8Cr" resolve="tratar" />
        </node>
        <node concept="7CXmI" id="z8Cy" role="lGtFl">
          <node concept="7OXhh" id="z8Cz" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="z8C$">
    <property role="TrG5h" value="PruebaMedicacion" />
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <node concept="1qefOq" id="z8C_" role="1SKRRt">
      <node concept="e4" id="z8CA" role="1qenE9">
        <property role="TrG5h" value="Medicacion" />
        <node concept="e5" id="z8CB" role="hc">
          <property role="TrG5h" value="Médico" />
        </node>
        <node concept="e6" id="z8CC" role="hd">
          <ref role="hi" node="z8CB" resolve="Médico" />
        </node>
        <node concept="e8" id="z8CD" role="he">
          <property role="TrG5h" value="revisar" />
          <ref role="hj" node="z8CB" resolve="Médico" />
        </node>
        <node concept="e8" id="z8CE" role="he">
          <property role="TrG5h" value="administrar" />
          <ref role="hj" node="z8CB" resolve="Médico" />
        </node>
        <node concept="eb" id="z8CF" role="hf">
          <property role="TrG5h" value="Ingreso" />
        </node>
        <node concept="ec" id="z8CG" role="hf">
          <property role="TrG5h" value="Valorado" />
        </node>
        <node concept="ed" id="z8CH" role="hf">
          <property role="TrG5h" value="Alta" />
        </node>
        <node concept="ef" id="z8CI" role="hg">
          <ref role="hk" node="z8CF" resolve="Ingreso" />
          <ref role="hl" node="z8CG" resolve="Valorado" />
          <ref role="hm" node="z8CD" resolve="revisar" />
        </node>
        <node concept="ef" id="z8CJ" role="hg">
          <ref role="hk" node="z8CG" resolve="Valorado" />
          <ref role="hl" node="z8CH" resolve="Alta" />
          <ref role="hm" node="z8CE" resolve="administrar" />
        </node>
        <node concept="ec" id="z8CK" role="hf">
          <property role="TrG5h" value="Preparación" />
        </node>
        <node concept="eg" id="z8CL" role="hg">
          <ref role="hk" node="z8CF" resolve="Ingreso" />
          <ref role="hl" node="z8CK" resolve="Preparación" />
        </node>
        <node concept="ef" id="z8CM" role="hg">
          <ref role="hk" node="z8CK" resolve="Preparación" />
          <ref role="hl" node="z8CG" resolve="Valorado" />
          <ref role="hm" node="z8CD" resolve="revisar" />
        </node>
        <node concept="eh" id="z8CN" role="hh">
          <property role="TrG5h" value="OrdenSeguro" />
          <ref role="hn" node="z8CD" resolve="revisar" />
          <ref role="ho" node="z8CE" resolve="administrar" />
        </node>
        <node concept="7CXmI" id="z8CO" role="lGtFl">
          <node concept="7OXhh" id="z8CP" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="z8CQ">
    <property role="TrG5h" value="PruebaObservacion" />
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <node concept="1qefOq" id="z8CR" role="1SKRRt">
      <node concept="e4" id="z8CS" role="1qenE9">
        <property role="TrG5h" value="Observacion" />
        <node concept="e5" id="z8CT" role="hc">
          <property role="TrG5h" value="Médico" />
        </node>
        <node concept="e6" id="z8CU" role="hd">
          <ref role="hi" node="z8CT" resolve="Médico" />
        </node>
        <node concept="e8" id="z8CV" role="he">
          <property role="TrG5h" value="registrar" />
          <ref role="hj" node="z8CT" resolve="Médico" />
        </node>
        <node concept="e8" id="z8CW" role="he">
          <property role="TrG5h" value="cerrar" />
          <ref role="hj" node="z8CT" resolve="Médico" />
        </node>
        <node concept="eb" id="z8CX" role="hf">
          <property role="TrG5h" value="Ingreso" />
        </node>
        <node concept="ec" id="z8CY" role="hf">
          <property role="TrG5h" value="Valorado" />
        </node>
        <node concept="ed" id="z8CZ" role="hf">
          <property role="TrG5h" value="Alta" />
        </node>
        <node concept="ef" id="z8D0" role="hg">
          <ref role="hk" node="z8CX" resolve="Ingreso" />
          <ref role="hl" node="z8CY" resolve="Valorado" />
          <ref role="hm" node="z8CV" resolve="registrar" />
        </node>
        <node concept="ef" id="z8D1" role="hg">
          <ref role="hk" node="z8CY" resolve="Valorado" />
          <ref role="hl" node="z8CZ" resolve="Alta" />
          <ref role="hm" node="z8CW" resolve="cerrar" />
        </node>
        <node concept="e9" id="z8D2" role="he">
          <property role="TrG5h" value="espera" />
        </node>
        <node concept="ef" id="z8D3" role="hg">
          <ref role="hk" node="z8CY" resolve="Valorado" />
          <ref role="hl" node="z8CY" resolve="Valorado" />
          <ref role="hm" node="z8D2" resolve="espera" />
        </node>
        <node concept="eh" id="z8D4" role="hh">
          <property role="TrG5h" value="OrdenSeguro" />
          <ref role="hn" node="z8CV" resolve="registrar" />
          <ref role="ho" node="z8CW" resolve="cerrar" />
        </node>
        <node concept="7CXmI" id="z8D5" role="lGtFl">
          <node concept="7OXhh" id="z8D6" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="z8D7">
    <property role="TrG5h" value="PruebaDosIniciales" />
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <node concept="1qefOq" id="z8D8" role="1SKRRt">
      <node concept="e4" id="z8D9" role="1qenE9">
        <property role="TrG5h" value="DosIniciales" />
        <node concept="e5" id="z8Da" role="hc">
          <property role="TrG5h" value="Médico" />
        </node>
        <node concept="e6" id="z8Db" role="hd">
          <ref role="hi" node="z8Da" resolve="Médico" />
        </node>
        <node concept="e8" id="z8Dc" role="he">
          <property role="TrG5h" value="valorar" />
          <ref role="hj" node="z8Da" resolve="Médico" />
        </node>
        <node concept="e8" id="z8Dd" role="he">
          <property role="TrG5h" value="tratar" />
          <ref role="hj" node="z8Da" resolve="Médico" />
        </node>
        <node concept="eb" id="z8De" role="hf">
          <property role="TrG5h" value="Ingreso" />
        </node>
        <node concept="ec" id="z8Df" role="hf">
          <property role="TrG5h" value="Valorado" />
        </node>
        <node concept="ed" id="z8Dg" role="hf">
          <property role="TrG5h" value="Alta" />
        </node>
        <node concept="ef" id="z8Dh" role="hg">
          <ref role="hk" node="z8De" resolve="Ingreso" />
          <ref role="hl" node="z8Df" resolve="Valorado" />
          <ref role="hm" node="z8Dc" resolve="valorar" />
        </node>
        <node concept="ef" id="z8Di" role="hg">
          <ref role="hk" node="z8Df" resolve="Valorado" />
          <ref role="hl" node="z8Dg" resolve="Alta" />
          <ref role="hm" node="z8Dd" resolve="tratar" />
        </node>
        <node concept="eb" id="z8Dj" role="hf">
          <property role="TrG5h" value="IngresoAlterno" />
        </node>
        <node concept="eh" id="z8Dk" role="hh">
          <property role="TrG5h" value="OrdenSeguro" />
          <ref role="hn" node="z8Dc" resolve="valorar" />
          <ref role="ho" node="z8Dd" resolve="tratar" />
        </node>
        <node concept="7CXmI" id="z8Dl" role="lGtFl">
          <node concept="mDk06" id="z8Dm" role="7EUXB">
            <node concept="1DMPye" id="z8Dn" role="1DMPz9">
              <property role="1DMPyf" value="Error: C3 · Se requiere exactamente un estado inicial." />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="z8Do">
    <property role="TrG5h" value="PruebaRolAusente" />
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <node concept="1qefOq" id="z8Dp" role="1SKRRt">
      <node concept="e4" id="z8Dq" role="1qenE9">
        <property role="TrG5h" value="RolAusente" />
        <node concept="e5" id="z8Dr" role="hc">
          <property role="TrG5h" value="Médico" />
        </node>
        <node concept="e6" id="z8Ds" role="hd">
          <ref role="hi" node="z8Dr" resolve="Médico" />
        </node>
        <node concept="e8" id="z8Dt" role="he">
          <property role="TrG5h" value="valorar" />
          <ref role="hj" node="z8Dr" resolve="Médico" />
        </node>
        <node concept="e8" id="z8Du" role="he">
          <property role="TrG5h" value="tratar" />
          <ref role="hj" node="z8Dv" resolve="Farmacia" />
        </node>
        <node concept="e5" id="z8Dv" role="hc">
          <property role="TrG5h" value="Farmacia" />
        </node>
        <node concept="eb" id="z8Dw" role="hf">
          <property role="TrG5h" value="Ingreso" />
        </node>
        <node concept="ec" id="z8Dx" role="hf">
          <property role="TrG5h" value="Valorado" />
        </node>
        <node concept="ed" id="z8Dy" role="hf">
          <property role="TrG5h" value="Alta" />
        </node>
        <node concept="ef" id="z8Dz" role="hg">
          <ref role="hk" node="z8Dw" resolve="Ingreso" />
          <ref role="hl" node="z8Dx" resolve="Valorado" />
          <ref role="hm" node="z8Dt" resolve="valorar" />
        </node>
        <node concept="ef" id="z8D$" role="hg">
          <ref role="hk" node="z8Dx" resolve="Valorado" />
          <ref role="hl" node="z8Dy" resolve="Alta" />
          <ref role="hm" node="z8Du" resolve="tratar" />
        </node>
        <node concept="eh" id="z8D_" role="hh">
          <property role="TrG5h" value="OrdenSeguro" />
          <ref role="hn" node="z8Dt" resolve="valorar" />
          <ref role="ho" node="z8Du" resolve="tratar" />
        </node>
        <node concept="7CXmI" id="z8DA" role="lGtFl">
          <node concept="mDk06" id="z8DB" role="7EUXB">
            <node concept="1DMPye" id="z8DC" role="1DMPz9">
              <property role="1DMPyf" value="Error: T1 · El rol de «tratar» no participa en el protocolo." />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="z8DD">
    <property role="TrG5h" value="PruebaAtajo" />
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <node concept="1qefOq" id="z8DE" role="1SKRRt">
      <node concept="e4" id="z8DF" role="1qenE9">
        <property role="TrG5h" value="Atajo" />
        <node concept="e5" id="z8DG" role="hc">
          <property role="TrG5h" value="Médico" />
        </node>
        <node concept="e6" id="z8DH" role="hd">
          <ref role="hi" node="z8DG" resolve="Médico" />
        </node>
        <node concept="e8" id="z8DI" role="he">
          <property role="TrG5h" value="valorar" />
          <ref role="hj" node="z8DG" resolve="Médico" />
        </node>
        <node concept="e8" id="z8DJ" role="he">
          <property role="TrG5h" value="tratar" />
          <ref role="hj" node="z8DG" resolve="Médico" />
        </node>
        <node concept="eb" id="z8DK" role="hf">
          <property role="TrG5h" value="Ingreso" />
        </node>
        <node concept="ec" id="z8DL" role="hf">
          <property role="TrG5h" value="Valorado" />
        </node>
        <node concept="ed" id="z8DM" role="hf">
          <property role="TrG5h" value="Alta" />
        </node>
        <node concept="ef" id="z8DN" role="hg">
          <ref role="hk" node="z8DK" resolve="Ingreso" />
          <ref role="hl" node="z8DL" resolve="Valorado" />
          <ref role="hm" node="z8DI" resolve="valorar" />
        </node>
        <node concept="ef" id="z8DO" role="hg">
          <ref role="hk" node="z8DL" resolve="Valorado" />
          <ref role="hl" node="z8DM" resolve="Alta" />
          <ref role="hm" node="z8DJ" resolve="tratar" />
        </node>
        <node concept="ec" id="z8DP" role="hf">
          <property role="TrG5h" value="Abandono" />
        </node>
        <node concept="ec" id="z8DQ" role="hf">
          <property role="TrG5h" value="Archivo" />
        </node>
        <node concept="ef" id="z8DR" role="hg">
          <ref role="hk" node="z8DK" resolve="Ingreso" />
          <ref role="hl" node="z8DP" resolve="Abandono" />
          <ref role="hm" node="z8DJ" resolve="tratar" />
        </node>
        <node concept="eh" id="z8DS" role="hh">
          <property role="TrG5h" value="OrdenSeguro" />
          <ref role="hn" node="z8DI" resolve="valorar" />
          <ref role="ho" node="z8DJ" resolve="tratar" />
        </node>
        <node concept="7CXmI" id="z8DT" role="lGtFl">
          <node concept="mDk06" id="z8DU" role="7EUXB">
            <node concept="1DMPye" id="z8DV" role="1DMPz9">
              <property role="1DMPyf" value="Error: Inalcanzables: Archivo. Sin cierre: Abandono. OrdenSeguro incumple: tratar" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="z8DW">
    <property role="TrG5h" value="PruebaAtajoSilencioso" />
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <node concept="1qefOq" id="z8DX" role="1SKRRt">
      <node concept="e4" id="z8DY" role="1qenE9">
        <property role="TrG5h" value="AtajoSilencioso" />
        <node concept="e5" id="z8DZ" role="hc">
          <property role="TrG5h" value="Médico" />
        </node>
        <node concept="e6" id="z8E0" role="hd">
          <ref role="hi" node="z8DZ" resolve="Médico" />
        </node>
        <node concept="e8" id="z8E1" role="he">
          <property role="TrG5h" value="valorar" />
          <ref role="hj" node="z8DZ" resolve="Médico" />
        </node>
        <node concept="e8" id="z8E2" role="he">
          <property role="TrG5h" value="tratar" />
          <ref role="hj" node="z8DZ" resolve="Médico" />
        </node>
        <node concept="eb" id="z8E3" role="hf">
          <property role="TrG5h" value="Ingreso" />
        </node>
        <node concept="ec" id="z8E4" role="hf">
          <property role="TrG5h" value="Valorado" />
        </node>
        <node concept="ed" id="z8E5" role="hf">
          <property role="TrG5h" value="Alta" />
        </node>
        <node concept="ef" id="z8E6" role="hg">
          <ref role="hk" node="z8E3" resolve="Ingreso" />
          <ref role="hl" node="z8E4" resolve="Valorado" />
          <ref role="hm" node="z8E1" resolve="valorar" />
        </node>
        <node concept="ef" id="z8E7" role="hg">
          <ref role="hk" node="z8E4" resolve="Valorado" />
          <ref role="hl" node="z8E5" resolve="Alta" />
          <ref role="hm" node="z8E2" resolve="tratar" />
        </node>
        <node concept="ec" id="z8E8" role="hf">
          <property role="TrG5h" value="Abandono" />
        </node>
        <node concept="ec" id="z8E9" role="hf">
          <property role="TrG5h" value="Archivo" />
        </node>
        <node concept="ec" id="z8Ea" role="hf">
          <property role="TrG5h" value="Espera" />
        </node>
        <node concept="e9" id="z8Eb" role="he">
          <property role="TrG5h" value="esperar" />
        </node>
        <node concept="ef" id="z8Ec" role="hg">
          <ref role="hk" node="z8E3" resolve="Ingreso" />
          <ref role="hl" node="z8Ea" resolve="Espera" />
          <ref role="hm" node="z8Eb" resolve="esperar" />
        </node>
        <node concept="eg" id="z8Ed" role="hg">
          <ref role="hk" node="z8E3" resolve="Ingreso" />
          <ref role="hl" node="z8Ea" resolve="Espera" />
        </node>
        <node concept="eg" id="z8Ee" role="hg">
          <ref role="hk" node="z8Ea" resolve="Espera" />
          <ref role="hl" node="z8E3" resolve="Ingreso" />
        </node>
        <node concept="ef" id="z8Ef" role="hg">
          <ref role="hk" node="z8Ea" resolve="Espera" />
          <ref role="hl" node="z8E8" resolve="Abandono" />
          <ref role="hm" node="z8E2" resolve="tratar" />
        </node>
        <node concept="eh" id="z8Eg" role="hh">
          <property role="TrG5h" value="OrdenSeguro" />
          <ref role="hn" node="z8E1" resolve="valorar" />
          <ref role="ho" node="z8E2" resolve="tratar" />
        </node>
        <node concept="7CXmI" id="z8Eh" role="lGtFl">
          <node concept="mDk06" id="z8Ei" role="7EUXB">
            <node concept="1DMPye" id="z8Ej" role="1DMPz9">
              <property role="1DMPyf" value="Error: Inalcanzables: Archivo. Sin cierre: Abandono. OrdenSeguro incumple: tratar" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="z8Ek">
    <property role="TrG5h" value="PruebaDestinoAjeno" />
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <node concept="1qefOq" id="z8El" role="1SKRRt">
      <node concept="e4" id="z8Em" role="1qenE9">
        <property role="TrG5h" value="DestinoAjeno" />
        <node concept="e5" id="z8En" role="hc">
          <property role="TrG5h" value="Médico" />
        </node>
        <node concept="e6" id="z8Eo" role="hd">
          <ref role="hi" node="z8En" resolve="Médico" />
        </node>
        <node concept="e8" id="z8Ep" role="he">
          <property role="TrG5h" value="valorar" />
          <ref role="hj" node="z8En" resolve="Médico" />
        </node>
        <node concept="e8" id="z8Eq" role="he">
          <property role="TrG5h" value="tratar" />
          <ref role="hj" node="z8En" resolve="Médico" />
        </node>
        <node concept="eb" id="z8Er" role="hf">
          <property role="TrG5h" value="Ingreso" />
        </node>
        <node concept="ec" id="z8Es" role="hf">
          <property role="TrG5h" value="Valorado" />
        </node>
        <node concept="ed" id="z8Et" role="hf">
          <property role="TrG5h" value="Alta" />
        </node>
        <node concept="ef" id="z8Eu" role="hg">
          <ref role="hk" node="z8Er" resolve="Ingreso" />
          <ref role="hl" node="z8Es" resolve="Valorado" />
          <ref role="hm" node="z8Ep" resolve="valorar" />
        </node>
        <node concept="ef" id="z8Ev" role="hg">
          <ref role="hk" node="z8Es" resolve="Valorado" />
          <ref role="hm" node="z8Eq" resolve="tratar" />
          <ref role="hl" node="z8Ey" resolve="FinExterno" />
        </node>
        <node concept="eh" id="z8E$" role="hh">
          <property role="TrG5h" value="OrdenSeguro" />
          <ref role="hn" node="z8Ep" resolve="valorar" />
          <ref role="ho" node="z8Eq" resolve="tratar" />
        </node>
        <node concept="7CXmI" id="z8E_" role="lGtFl">
          <node concept="mDk06" id="z8EA" role="7EUXB">
            <node concept="1DMPye" id="z8EB" role="1DMPz9">
              <property role="1DMPyf" value="Error: C1 · Origen y destino deben pertenecer al protocolo." />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="e4" id="z8Ew">
    <property role="TrG5h" value="OtroCircuito" />
    <node concept="eb" id="z8Ex" role="hf">
      <property role="TrG5h" value="InicioExterno" />
    </node>
    <node concept="ed" id="z8Ey" role="hf">
      <property role="TrG5h" value="FinExterno" />
    </node>
    <node concept="eg" id="z8Ez" role="hg">
      <ref role="hk" node="z8Ex" resolve="InicioExterno" />
      <ref role="hl" node="z8Ey" resolve="FinExterno" />
    </node>
  </node>
</model>