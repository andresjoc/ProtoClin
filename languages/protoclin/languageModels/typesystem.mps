<?xml version='1.0' encoding='utf-8'?>
<model ref="r:344044a9-1d30-5369-9573-2060f078a4a2(protoclin.typesystem)">
  <persistence version="9" />
  <languages>
    <devkit ref="00000000-0000-4000-0000-1de82b3a4936(jetbrains.mps.devkit.aspect.typesystem)" />
  </languages>
  <imports>
    <import index="pc" ref="r:b7f759d8-608a-56b5-a971-0ce582b3f9ea(protoclin.structure)" />
    <import index="rt" ref="e32b65ea-f2b5-56db-85df-95c1956ae24c/java:protoclin.runtime(protoclin.runtime/)" />
    <import index="jl" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
  </imports>
  <registry>
    <language id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem">
      <concept id="1195214364922" name="jetbrains.mps.lang.typesystem.structure.NonTypesystemRule" flags="ig" index="18kY7G" />
      <concept id="1174648085619" name="jetbrains.mps.lang.typesystem.structure.AbstractRule" flags="ng" index="1YuPPy">
        <child id="1174648101952" name="applicableNode" index="1YuTPh" />
      </concept>
      <concept id="1195213580585" name="jetbrains.mps.lang.typesystem.structure.AbstractCheckingRule" flags="ig" index="18hYwZ">
        <child id="1195213635060" name="body" index="18ibNy" />
      </concept>
      <concept id="1174642788531" name="jetbrains.mps.lang.typesystem.structure.ConceptReference" flags="ig" index="1YaCAy">
        <reference id="1174642800329" name="concept" index="1YaFvo" />
      </concept>
      <concept id="1174650418652" name="jetbrains.mps.lang.typesystem.structure.ApplicableNodeReference" flags="nn" index="1YBJjd">
        <reference id="1174650432090" name="applicableNode" index="1YBMHb" />
      </concept>
      <concept id="1175517767210" name="jetbrains.mps.lang.typesystem.structure.ReportErrorStatement" flags="nn" index="2MkqsV">
        <child id="1175517851849" name="errorString" index="2MkJ7o" />
      </concept>
      <concept id="3937244445246642777" name="jetbrains.mps.lang.typesystem.structure.AbstractReportStatement" flags="ng" index="1urrMJ">
        <child id="3937244445246642781" name="nodeToReport" index="1urrMF" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068581242864" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclarationStatement" flags="nn" index="3cpWs8">
        <child id="1068581242865" name="localVariableDeclaration" index="3cpWs9" />
      </concept>
      <concept id="1068581242863" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclaration" flags="nr" index="3cpWsn" />
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1225271177708" name="jetbrains.mps.baseLanguage.structure.StringType" flags="in" index="17QB3L" />
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1081516740877" name="jetbrains.mps.baseLanguage.structure.NotExpression" flags="nn" index="3fqX7Q">
        <child id="1081516765348" name="expression" index="3fr31v" />
      </concept>
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
    </language>
  </registry>
  <node concept="18kY7G" id="z8_U">
    <property role="TrG5h" value="validarReferenciasYRoles" />
    <node concept="1YaCAy" id="z8_V" role="1YuTPh">
      <property role="TrG5h" value="protocolo" />
      <ref role="1YaFvo" to="pc:z8yg" resolve="Protocolo" />
    </node>
    <node concept="3clFbS" id="z8_W" role="18ibNy">
      <node concept="3cpWs8" id="z8_Y" role="3cqZAp">
        <node concept="3cpWsn" id="z8_Z" role="3cpWs9">
          <property role="TrG5h" value="diagnostico" />
          <node concept="17QB3L" id="z8A0" role="1tU5fm" />
          <node concept="2YIFZM" id="z8A1" role="33vP2m">
            <ref role="1Pybhc" to="rt:~Verifier" resolve="Verifier" />
            <ref role="37wK5l" to="rt:~Verifier.staticError(org.jetbrains.mps.openapi.model.SNode)" resolve="staticError" />
            <node concept="1YBJjd" id="z8A2" role="37wK5m">
              <ref role="1YBMHb" node="z8_V" resolve="protocolo" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="z8_X" role="3cqZAp">
        <node concept="3fqX7Q" id="z8A3" role="3clFbw">
          <node concept="2OqwBi" id="z8A4" role="3fr31v">
            <node concept="37vLTw" id="z8A5" role="2Oq$k0">
              <ref role="3cqZAo" node="z8_Z" resolve="diagnostico" />
            </node>
            <node concept="liA8E" id="z8A6" role="2OqNvi">
              <ref role="37wK5l" to="jl:~String.isEmpty()" resolve="isEmpty" />
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="z8A7" role="3clFbx">
          <node concept="2MkqsV" id="z8A8" role="3cqZAp">
            <node concept="37vLTw" id="z8A9" role="2MkJ7o">
              <ref role="3cqZAo" node="z8_Z" resolve="diagnostico" />
            </node>
            <node concept="1YBJjd" id="z8Aa" role="1urrMF">
              <ref role="1YBMHb" node="z8_V" resolve="protocolo" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="z8Ab">
    <property role="TrG5h" value="verificarProtocolo" />
    <node concept="1YaCAy" id="z8Ac" role="1YuTPh">
      <property role="TrG5h" value="protocolo" />
      <ref role="1YaFvo" to="pc:z8yg" resolve="Protocolo" />
    </node>
    <node concept="3clFbS" id="z8Ad" role="18ibNy">
      <node concept="3cpWs8" id="z8Af" role="3cqZAp">
        <node concept="3cpWsn" id="z8Ag" role="3cpWs9">
          <property role="TrG5h" value="diagnostico" />
          <node concept="17QB3L" id="z8Ah" role="1tU5fm" />
          <node concept="2YIFZM" id="z8Ai" role="33vP2m">
            <ref role="1Pybhc" to="rt:~Verifier" resolve="Verifier" />
            <ref role="37wK5l" to="rt:~Verifier.finding(org.jetbrains.mps.openapi.model.SNode)" resolve="finding" />
            <node concept="1YBJjd" id="z8Aj" role="37wK5m">
              <ref role="1YBMHb" node="z8Ac" resolve="protocolo" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="z8Ae" role="3cqZAp">
        <node concept="3fqX7Q" id="z8Ak" role="3clFbw">
          <node concept="2OqwBi" id="z8Al" role="3fr31v">
            <node concept="37vLTw" id="z8Am" role="2Oq$k0">
              <ref role="3cqZAo" node="z8Ag" resolve="diagnostico" />
            </node>
            <node concept="liA8E" id="z8An" role="2OqNvi">
              <ref role="37wK5l" to="jl:~String.isEmpty()" resolve="isEmpty" />
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="z8Ao" role="3clFbx">
          <node concept="2MkqsV" id="z8Ap" role="3cqZAp">
            <node concept="37vLTw" id="z8Aq" role="2MkJ7o">
              <ref role="3cqZAo" node="z8Ag" resolve="diagnostico" />
            </node>
            <node concept="1YBJjd" id="z8Ar" role="1urrMF">
              <ref role="1YBMHb" node="z8Ac" resolve="protocolo" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>