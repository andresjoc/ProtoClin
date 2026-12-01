<?xml version='1.0' encoding='utf-8'?>
<model ref="r:2a3a6724-04f2-5cf9-9450-7822de121227(protoclin.constraints)">
  <persistence version="9" />
  <languages>
    <devkit ref="00000000-0000-4000-0000-5604ebd4f22c(jetbrains.mps.devkit.aspect.constraints)" />
  </languages>
  <imports>
    <import index="pc" ref="r:b7f759d8-608a-56b5-a971-0ce582b3f9ea(protoclin.structure)" />
    <import index="o8zo" ref="r:314576fc-3aee-4386-a0a5-a38348ac317d(jetbrains.mps.scope)" />
  </imports>
  <registry>
    <language id="3f4bc5f5-c6c1-4a28-8b10-c83066ffa4a1" name="jetbrains.mps.lang.constraints">
      <concept id="1213093968558" name="jetbrains.mps.lang.constraints.structure.ConceptConstraints" flags="ng" index="1M2fIO">
        <reference id="1213093996982" name="concept" index="1M2myG" />
        <child id="1213100494875" name="referent" index="1Mr941" />
      </concept>
      <concept id="1148687176410" name="jetbrains.mps.lang.constraints.structure.NodeReferentConstraint" flags="ng" index="1N5Pfh">
        <reference id="1148687202698" name="applicableLink" index="1N5Vy1" />
        <child id="1148687345559" name="searchScopeFactory" index="1N6uqs" />
      </concept>
      <concept id="5564765827938091039" name="jetbrains.mps.lang.constraints.structure.ConstraintFunction_ReferentSearchScope_Scope" flags="ig" index="3dgokm" />
      <concept id="8966504967485224688" name="jetbrains.mps.lang.constraints.structure.ConstraintFunctionParameter_contextNode" flags="nn" index="2rP1CM" />
    </language>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1137021947720" name="jetbrains.mps.baseLanguage.structure.ConceptFunction" flags="in" index="2VMwT0">
        <child id="1137022507850" name="body" index="2VODD2" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068580123155" name="jetbrains.mps.baseLanguage.structure.ExpressionStatement" flags="nn" index="3clFbF">
        <child id="1068580123156" name="expression" index="3clFbG" />
      </concept>
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
    </language>
    <language id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel">
      <concept id="1171407110247" name="jetbrains.mps.lang.smodel.structure.Node_GetAncestorOperation" flags="nn" index="2Xjw5R" />
      <concept id="1138411891628" name="jetbrains.mps.lang.smodel.structure.SNodeOperation" flags="nn" index="eCIE_">
        <child id="1144104376918" name="parameter" index="1xVPHs" />
      </concept>
      <concept id="1144101972840" name="jetbrains.mps.lang.smodel.structure.OperationParm_Concept" flags="ng" index="1xMEDy">
        <child id="1207343664468" name="conceptArgument" index="ri$Ld" />
      </concept>
      <concept id="1177026924588" name="jetbrains.mps.lang.smodel.structure.RefConcept_Reference" flags="nn" index="chp4Y">
        <reference id="1177026940964" name="conceptDeclaration" index="cht4Q" />
      </concept>
      <concept id="1144100932627" name="jetbrains.mps.lang.smodel.structure.OperationParm_Inclusion" flags="ng" index="1xIGOp" />
      <concept id="1138056282393" name="jetbrains.mps.lang.smodel.structure.SLinkListAccess" flags="nn" index="3Tsc0h">
        <reference id="1138056546658" name="link" index="3TtcxE" />
      </concept>
    </language>
  </registry>
  <node concept="1M2fIO" id="z8$q">
    <ref role="1M2myG" to="pc:z8yi" resolve="Participante" />
    <node concept="1N5Pfh" id="z8$r" role="1Mr941">
      <ref role="1N5Vy1" to="pc:z8yA" resolve="rol" />
      <node concept="3dgokm" id="z8$s" role="1N6uqs">
        <node concept="3clFbS" id="z8$t" role="2VODD2">
          <node concept="3clFbF" id="z8$u" role="3cqZAp">
            <node concept="2YIFZM" id="z8$v" role="3clFbG">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="z8$w" role="37wK5m">
                <node concept="2OqwBi" id="z8$x" role="2Oq$k0">
                  <node concept="2rP1CM" id="z8$y" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="z8$z" role="2OqNvi">
                    <node concept="1xMEDy" id="z8$$" role="1xVPHs">
                      <node concept="chp4Y" id="z8$_" role="ri$Ld">
                        <ref role="cht4Q" to="pc:z8yg" resolve="Protocolo" />
                      </node>
                    </node>
                    <node concept="1xIGOp" id="z8$A" role="1xVPHs" />
                  </node>
                </node>
                <node concept="3Tsc0h" id="z8$B" role="2OqNvi">
                  <ref role="3TtcxE" to="pc:z8yv" resolve="roles" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="z8$C">
    <ref role="1M2myG" to="pc:z8yk" resolve="EventoClinico" />
    <node concept="1N5Pfh" id="z8$D" role="1Mr941">
      <ref role="1N5Vy1" to="pc:z8yC" resolve="ejecutor" />
      <node concept="3dgokm" id="z8$E" role="1N6uqs">
        <node concept="3clFbS" id="z8$F" role="2VODD2">
          <node concept="3clFbF" id="z8$G" role="3cqZAp">
            <node concept="2YIFZM" id="z8$H" role="3clFbG">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="z8$I" role="37wK5m">
                <node concept="2OqwBi" id="z8$J" role="2Oq$k0">
                  <node concept="2rP1CM" id="z8$K" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="z8$L" role="2OqNvi">
                    <node concept="1xMEDy" id="z8$M" role="1xVPHs">
                      <node concept="chp4Y" id="z8$N" role="ri$Ld">
                        <ref role="cht4Q" to="pc:z8yg" resolve="Protocolo" />
                      </node>
                    </node>
                    <node concept="1xIGOp" id="z8$O" role="1xVPHs" />
                  </node>
                </node>
                <node concept="3Tsc0h" id="z8$P" role="2OqNvi">
                  <ref role="3TtcxE" to="pc:z8yv" resolve="roles" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="z8$Q">
    <ref role="1M2myG" to="pc:z8yq" resolve="Transicion" />
    <node concept="1N5Pfh" id="z8$R" role="1Mr941">
      <ref role="1N5Vy1" to="pc:z8yE" resolve="origen" />
      <node concept="3dgokm" id="z8$S" role="1N6uqs">
        <node concept="3clFbS" id="z8$T" role="2VODD2">
          <node concept="3clFbF" id="z8$U" role="3cqZAp">
            <node concept="2YIFZM" id="z8$V" role="3clFbG">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="z8$W" role="37wK5m">
                <node concept="2OqwBi" id="z8$X" role="2Oq$k0">
                  <node concept="2rP1CM" id="z8$Y" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="z8$Z" role="2OqNvi">
                    <node concept="1xMEDy" id="z8_0" role="1xVPHs">
                      <node concept="chp4Y" id="z8_1" role="ri$Ld">
                        <ref role="cht4Q" to="pc:z8yg" resolve="Protocolo" />
                      </node>
                    </node>
                    <node concept="1xIGOp" id="z8_2" role="1xVPHs" />
                  </node>
                </node>
                <node concept="3Tsc0h" id="z8_3" role="2OqNvi">
                  <ref role="3TtcxE" to="pc:z8yy" resolve="estados" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1N5Pfh" id="z8_4" role="1Mr941">
      <ref role="1N5Vy1" to="pc:z8yF" resolve="destino" />
      <node concept="3dgokm" id="z8_5" role="1N6uqs">
        <node concept="3clFbS" id="z8_6" role="2VODD2">
          <node concept="3clFbF" id="z8_7" role="3cqZAp">
            <node concept="2YIFZM" id="z8_8" role="3clFbG">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="z8_9" role="37wK5m">
                <node concept="2OqwBi" id="z8_a" role="2Oq$k0">
                  <node concept="2rP1CM" id="z8_b" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="z8_c" role="2OqNvi">
                    <node concept="1xMEDy" id="z8_d" role="1xVPHs">
                      <node concept="chp4Y" id="z8_e" role="ri$Ld">
                        <ref role="cht4Q" to="pc:z8yg" resolve="Protocolo" />
                      </node>
                    </node>
                    <node concept="1xIGOp" id="z8_f" role="1xVPHs" />
                  </node>
                </node>
                <node concept="3Tsc0h" id="z8_g" role="2OqNvi">
                  <ref role="3TtcxE" to="pc:z8yy" resolve="estados" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="z8_h">
    <ref role="1M2myG" to="pc:z8yr" resolve="PasoEvento" />
    <node concept="1N5Pfh" id="z8_i" role="1Mr941">
      <ref role="1N5Vy1" to="pc:z8yG" resolve="evento" />
      <node concept="3dgokm" id="z8_j" role="1N6uqs">
        <node concept="3clFbS" id="z8_k" role="2VODD2">
          <node concept="3clFbF" id="z8_l" role="3cqZAp">
            <node concept="2YIFZM" id="z8_m" role="3clFbG">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="z8_n" role="37wK5m">
                <node concept="2OqwBi" id="z8_o" role="2Oq$k0">
                  <node concept="2rP1CM" id="z8_p" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="z8_q" role="2OqNvi">
                    <node concept="1xMEDy" id="z8_r" role="1xVPHs">
                      <node concept="chp4Y" id="z8_s" role="ri$Ld">
                        <ref role="cht4Q" to="pc:z8yg" resolve="Protocolo" />
                      </node>
                    </node>
                    <node concept="1xIGOp" id="z8_t" role="1xVPHs" />
                  </node>
                </node>
                <node concept="3Tsc0h" id="z8_u" role="2OqNvi">
                  <ref role="3TtcxE" to="pc:z8yx" resolve="eventos" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="z8_v">
    <ref role="1M2myG" to="pc:z8yt" resolve="Precedencia" />
    <node concept="1N5Pfh" id="z8_w" role="1Mr941">
      <ref role="1N5Vy1" to="pc:z8yI" resolve="previo" />
      <node concept="3dgokm" id="z8_x" role="1N6uqs">
        <node concept="3clFbS" id="z8_y" role="2VODD2">
          <node concept="3clFbF" id="z8_z" role="3cqZAp">
            <node concept="2YIFZM" id="z8_$" role="3clFbG">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="z8__" role="37wK5m">
                <node concept="2OqwBi" id="z8_A" role="2Oq$k0">
                  <node concept="2rP1CM" id="z8_B" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="z8_C" role="2OqNvi">
                    <node concept="1xMEDy" id="z8_D" role="1xVPHs">
                      <node concept="chp4Y" id="z8_E" role="ri$Ld">
                        <ref role="cht4Q" to="pc:z8yg" resolve="Protocolo" />
                      </node>
                    </node>
                    <node concept="1xIGOp" id="z8_F" role="1xVPHs" />
                  </node>
                </node>
                <node concept="3Tsc0h" id="z8_G" role="2OqNvi">
                  <ref role="3TtcxE" to="pc:z8yx" resolve="eventos" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1N5Pfh" id="z8_H" role="1Mr941">
      <ref role="1N5Vy1" to="pc:z8yJ" resolve="restringido" />
      <node concept="3dgokm" id="z8_I" role="1N6uqs">
        <node concept="3clFbS" id="z8_J" role="2VODD2">
          <node concept="3clFbF" id="z8_K" role="3cqZAp">
            <node concept="2YIFZM" id="z8_L" role="3clFbG">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="z8_M" role="37wK5m">
                <node concept="2OqwBi" id="z8_N" role="2Oq$k0">
                  <node concept="2rP1CM" id="z8_O" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="z8_P" role="2OqNvi">
                    <node concept="1xMEDy" id="z8_Q" role="1xVPHs">
                      <node concept="chp4Y" id="z8_R" role="ri$Ld">
                        <ref role="cht4Q" to="pc:z8yg" resolve="Protocolo" />
                      </node>
                    </node>
                    <node concept="1xIGOp" id="z8_S" role="1xVPHs" />
                  </node>
                </node>
                <node concept="3Tsc0h" id="z8_T" role="2OqNvi">
                  <ref role="3TtcxE" to="pc:z8yx" resolve="eventos" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>