<?xml version='1.0' encoding='utf-8'?>
<model ref="r:287d3653-7ed7-5693-887d-6733e23e4e44(protoclin.textGen)">
  <persistence version="9" />
  <languages>
    <use id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel" version="19" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <use id="760a0a8c-eabb-4521-8bfd-65db761a9ba3" name="jetbrains.mps.baseLanguage.logging" version="0" />
    <devkit ref="fa73d85a-ac7f-447b-846c-fcdc41caa600(jetbrains.mps.devkit.aspect.textgen)" />
  </languages>
  <imports>
    <import index="pc" ref="r:b7f759d8-608a-56b5-a971-0ce582b3f9ea(protoclin.structure)" />
    <import index="rt" ref="e32b65ea-f2b5-56db-85df-95c1956ae24c/java:protoclin.runtime(protoclin.runtime/)" />
  </imports>
  <registry>
    <language id="b83431fe-5c8f-40bc-8a36-65e25f4dd253" name="jetbrains.mps.lang.textGen">
      <concept id="1233670071145" name="jetbrains.mps.lang.textGen.structure.ConceptTextGenDeclaration" flags="ig" index="WtQ9Q">
        <child id="1233749296504" name="textGenBlock" index="11c4hB" />
        <child id="7991274449437422201" name="extension" index="33IsuW" />
        <reference id="1233670257997" name="conceptDeclaration" index="WuzLi" />
      </concept>
      <concept id="1233749247888" name="jetbrains.mps.lang.textGen.structure.GenerateTextDeclaration" flags="in" index="11bSqf" />
      <concept id="1237306079178" name="jetbrains.mps.lang.textGen.structure.AppendOperation" flags="nn" index="lc7rE">
        <child id="1237306115446" name="part" index="lcghm" />
      </concept>
      <concept id="1237305334312" name="jetbrains.mps.lang.textGen.structure.NodeAppendPart" flags="ng" index="l9hG8">
        <child id="1237305790512" name="value" index="lb14g" />
      </concept>
      <concept id="1233748055915" name="jetbrains.mps.lang.textGen.structure.NodeParameter" flags="nn" index="117lpO" />
      <concept id="8931911391946696733" name="jetbrains.mps.lang.textGen.structure.ExtensionDeclaration" flags="in" index="9MYSb" />
    </language>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1137021947720" name="jetbrains.mps.baseLanguage.structure.ConceptFunction" flags="in" index="2VMwT0">
        <child id="1137022507850" name="body" index="2VODD2" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1068580123155" name="jetbrains.mps.baseLanguage.structure.ExpressionStatement" flags="nn" index="3clFbF">
        <child id="1068580123156" name="expression" index="3clFbG" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
    </language>
  </registry>
  <node concept="WtQ9Q" id="z8As">
    <ref role="WuzLi" to="pc:z8yg" resolve="Protocolo" />
    <node concept="11bSqf" id="z8At" role="11c4hB">
      <node concept="3clFbS" id="z8Au" role="2VODD2">
        <node concept="lc7rE" id="z8Av" role="3cqZAp">
          <node concept="l9hG8" id="z8Aw" role="lcghm">
            <node concept="2YIFZM" id="z8Ax" role="lb14g">
              <ref role="1Pybhc" to="rt:~Verifier" resolve="Verifier" />
              <ref role="37wK5l" to="rt:~Verifier.report(org.jetbrains.mps.openapi.model.SNode)" resolve="report" />
              <node concept="117lpO" id="z8Ay" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="9MYSb" id="z8Az" role="33IsuW">
      <node concept="3clFbS" id="z8A$" role="2VODD2">
        <node concept="3clFbF" id="z8A_" role="3cqZAp">
          <node concept="Xl_RD" id="z8AA" role="3clFbG">
            <property role="Xl_RC" value="md" />
          </node>
        </node>
      </node>
    </node>
  </node>
</model>