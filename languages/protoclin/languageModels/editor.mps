<?xml version='1.0' encoding='utf-8'?>
<model ref="r:696fe1cc-f875-5038-afa9-8ff1bfd8fdb1(protoclin.editor)">
  <persistence version="9" />
  <languages>
    <use id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor" version="15" />
    <devkit ref="fbc25dd2-5da4-483a-8b19-70928e1b62d7(jetbrains.mps.devkit.general-purpose)" />
  </languages>
  <imports>
    <import index="pc" ref="r:b7f759d8-608a-56b5-a971-0ce582b3f9ea(protoclin.structure)" />
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
  </imports>
  <registry>
    <language id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor">
      <concept id="1071666914219" name="jetbrains.mps.lang.editor.structure.ConceptEditorDeclaration" flags="ig" index="24kQdi" />
      <concept id="1166049232041" name="jetbrains.mps.lang.editor.structure.AbstractComponent" flags="ng" index="1XWOmA">
        <reference id="1166049300910" name="conceptDeclaration" index="1XX52x" />
      </concept>
      <concept id="1080736578640" name="jetbrains.mps.lang.editor.structure.BaseEditorComponent" flags="ig" index="2wURMF">
        <child id="1080736633877" name="cellModel" index="2wV5jI" />
      </concept>
      <concept id="1073389446423" name="jetbrains.mps.lang.editor.structure.CellModel_Collection" flags="sn" stub="3013115976261988961" index="3EZMnI">
        <child id="1106270802874" name="cellLayout" index="2iSdaV" />
        <child id="1073389446424" name="childCellModel" index="3EZMnx" />
      </concept>
      <concept id="1106270571710" name="jetbrains.mps.lang.editor.structure.CellLayout_Vertical" flags="nn" index="2iRkQZ" />
      <concept id="1106270549637" name="jetbrains.mps.lang.editor.structure.CellLayout_Horizontal" flags="nn" index="2iRfu4" />
      <concept id="1073389577006" name="jetbrains.mps.lang.editor.structure.CellModel_Constant" flags="sn" stub="3610246225209162225" index="3F0ifn">
        <property id="1073389577007" name="text" index="3F0ifm" />
      </concept>
      <concept id="1073389658414" name="jetbrains.mps.lang.editor.structure.CellModel_Property" flags="sg" stub="730538219796134133" index="3F0A7n" />
      <concept id="1139848536355" name="jetbrains.mps.lang.editor.structure.CellModel_WithRole" flags="ng" index="1$h60E">
        <property id="1140017977771" name="readOnly" index="1Intyy" />
        <reference id="1140103550593" name="relationDeclaration" index="1NtTu8" />
      </concept>
      <concept id="1073390211982" name="jetbrains.mps.lang.editor.structure.CellModel_RefNodeList" flags="sg" stub="2794558372793454595" index="3F2HdR" />
      <concept id="1140524381322" name="jetbrains.mps.lang.editor.structure.CellModel_ListWithRole" flags="ng" index="2czfm3">
        <child id="1140524464360" name="cellLayout" index="2czzBx" />
      </concept>
      <concept id="1088013125922" name="jetbrains.mps.lang.editor.structure.CellModel_RefCell" flags="sg" stub="730538219795941030" index="1iCGBv">
        <child id="1088186146602" name="editorComponent" index="1sWHZn" />
      </concept>
      <concept id="1088185857835" name="jetbrains.mps.lang.editor.structure.InlineEditorComponent" flags="ig" index="1sVBvm" />
    </language>
  </registry>
  <node concept="24kQdi" id="z8yK">
    <ref role="1XX52x" to="pc:z8yg" resolve="Protocolo" />
    <node concept="3EZMnI" id="z8yL" role="2wV5jI">
      <node concept="2iRkQZ" id="z8yM" role="2iSdaV" />
      <node concept="3EZMnI" id="z8yN" role="3EZMnx">
        <node concept="2iRfu4" id="z8yO" role="2iSdaV" />
        <node concept="3F0ifn" id="z8yP" role="3EZMnx">
          <property role="3F0ifm" value="Protocolo" />
        </node>
        <node concept="3F0A7n" id="z8yQ" role="3EZMnx">
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
      <node concept="3F0ifn" id="z8yR" role="3EZMnx">
        <property role="3F0ifm" value="Roles" />
      </node>
      <node concept="3F2HdR" id="z8yS" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yv" resolve="roles" />
        <node concept="2iRkQZ" id="z8yT" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="z8yU" role="3EZMnx">
        <property role="3F0ifm" value="Roles participantes" />
      </node>
      <node concept="3F2HdR" id="z8yV" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yw" resolve="equipo" />
        <node concept="2iRkQZ" id="z8yW" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="z8yX" role="3EZMnx">
        <property role="3F0ifm" value="Eventos" />
      </node>
      <node concept="3F2HdR" id="z8yY" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yx" resolve="eventos" />
        <node concept="2iRkQZ" id="z8yZ" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="z8z0" role="3EZMnx">
        <property role="3F0ifm" value="Estados" />
      </node>
      <node concept="3F2HdR" id="z8z1" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yy" resolve="estados" />
        <node concept="2iRkQZ" id="z8z2" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="z8z3" role="3EZMnx">
        <property role="3F0ifm" value="Transiciones   ·   origen / evento / destino" />
      </node>
      <node concept="3F2HdR" id="z8z4" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yz" resolve="transiciones" />
        <node concept="2iRkQZ" id="z8z5" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="z8z6" role="3EZMnx">
        <property role="3F0ifm" value="Reglas de seguridad" />
      </node>
      <node concept="3F2HdR" id="z8z7" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8y$" resolve="reglas" />
        <node concept="2iRkQZ" id="z8z8" role="2czzBx" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="z8z9">
    <ref role="1XX52x" to="pc:z8yh" resolve="Rol" />
    <node concept="3EZMnI" id="z8za" role="2wV5jI">
      <node concept="2iRfu4" id="z8zb" role="2iSdaV" />
      <node concept="3F0ifn" id="z8zc" role="3EZMnx">
        <property role="3F0ifm" value="Rol" />
      </node>
      <node concept="3F0A7n" id="z8zd" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="z8ze">
    <ref role="1XX52x" to="pc:z8yi" resolve="Participante" />
    <node concept="3EZMnI" id="z8zf" role="2wV5jI">
      <node concept="2iRfu4" id="z8zg" role="2iSdaV" />
      <node concept="3F0ifn" id="z8zh" role="3EZMnx">
        <property role="3F0ifm" value="Participante" />
      </node>
      <node concept="3F0ifn" id="z8zi" role="3EZMnx">
        <property role="3F0ifm" value="rol" />
      </node>
      <node concept="1iCGBv" id="z8zj" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yA" resolve="rol" />
        <node concept="1sVBvm" id="z8zk" role="1sWHZn">
          <node concept="3F0A7n" id="z8zl" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="z8zm">
    <ref role="1XX52x" to="pc:z8yk" resolve="EventoClinico" />
    <node concept="3EZMnI" id="z8zn" role="2wV5jI">
      <node concept="2iRfu4" id="z8zo" role="2iSdaV" />
      <node concept="3F0ifn" id="z8zp" role="3EZMnx">
        <property role="3F0ifm" value="EventoClinico" />
      </node>
      <node concept="3F0A7n" id="z8zq" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="z8zr" role="3EZMnx">
        <property role="3F0ifm" value="ejecutor" />
      </node>
      <node concept="1iCGBv" id="z8zs" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yC" resolve="ejecutor" />
        <node concept="1sVBvm" id="z8zt" role="1sWHZn">
          <node concept="3F0A7n" id="z8zu" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="z8zv">
    <ref role="1XX52x" to="pc:z8yl" resolve="EventoTemporal" />
    <node concept="3EZMnI" id="z8zw" role="2wV5jI">
      <node concept="2iRfu4" id="z8zx" role="2iSdaV" />
      <node concept="3F0ifn" id="z8zy" role="3EZMnx">
        <property role="3F0ifm" value="EventoTemporal" />
      </node>
      <node concept="3F0A7n" id="z8zz" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="z8z$">
    <ref role="1XX52x" to="pc:z8yn" resolve="Inicial" />
    <node concept="3EZMnI" id="z8z_" role="2wV5jI">
      <node concept="2iRfu4" id="z8zA" role="2iSdaV" />
      <node concept="3F0ifn" id="z8zB" role="3EZMnx">
        <property role="3F0ifm" value="Inicial" />
      </node>
      <node concept="3F0A7n" id="z8zC" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="z8zD">
    <ref role="1XX52x" to="pc:z8yo" resolve="Intermedio" />
    <node concept="3EZMnI" id="z8zE" role="2wV5jI">
      <node concept="2iRfu4" id="z8zF" role="2iSdaV" />
      <node concept="3F0ifn" id="z8zG" role="3EZMnx">
        <property role="3F0ifm" value="Intermedio" />
      </node>
      <node concept="3F0A7n" id="z8zH" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="z8zI">
    <ref role="1XX52x" to="pc:z8yp" resolve="Cierre" />
    <node concept="3EZMnI" id="z8zJ" role="2wV5jI">
      <node concept="2iRfu4" id="z8zK" role="2iSdaV" />
      <node concept="3F0ifn" id="z8zL" role="3EZMnx">
        <property role="3F0ifm" value="Cierre" />
      </node>
      <node concept="3F0A7n" id="z8zM" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="z8zN">
    <ref role="1XX52x" to="pc:z8yr" resolve="PasoEvento" />
    <node concept="3EZMnI" id="z8zO" role="2wV5jI">
      <node concept="2iRfu4" id="z8zP" role="2iSdaV" />
      <node concept="1iCGBv" id="z8zQ" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yE" resolve="origen" />
        <node concept="1sVBvm" id="z8zR" role="1sWHZn">
          <node concept="3F0A7n" id="z8zS" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="z8zT" role="3EZMnx">
        <property role="3F0ifm" value="→" />
      </node>
      <node concept="1iCGBv" id="z8zU" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yG" resolve="evento" />
        <node concept="1sVBvm" id="z8zV" role="1sWHZn">
          <node concept="3F0A7n" id="z8zW" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="z8zX" role="3EZMnx">
        <property role="3F0ifm" value="→" />
      </node>
      <node concept="1iCGBv" id="z8zY" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yF" resolve="destino" />
        <node concept="1sVBvm" id="z8zZ" role="1sWHZn">
          <node concept="3F0A7n" id="z8$0" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="z8$1">
    <ref role="1XX52x" to="pc:z8ys" resolve="PasoSilencioso" />
    <node concept="3EZMnI" id="z8$2" role="2wV5jI">
      <node concept="2iRfu4" id="z8$3" role="2iSdaV" />
      <node concept="1iCGBv" id="z8$4" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yE" resolve="origen" />
        <node concept="1sVBvm" id="z8$5" role="1sWHZn">
          <node concept="3F0A7n" id="z8$6" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="z8$7" role="3EZMnx">
        <property role="3F0ifm" value="→" />
      </node>
      <node concept="3F0ifn" id="z8$8" role="3EZMnx">
        <property role="3F0ifm" value="λ" />
      </node>
      <node concept="3F0ifn" id="z8$9" role="3EZMnx">
        <property role="3F0ifm" value="→" />
      </node>
      <node concept="1iCGBv" id="z8$a" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yF" resolve="destino" />
        <node concept="1sVBvm" id="z8$b" role="1sWHZn">
          <node concept="3F0A7n" id="z8$c" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="z8$d">
    <ref role="1XX52x" to="pc:z8yt" resolve="Precedencia" />
    <node concept="3EZMnI" id="z8$e" role="2wV5jI">
      <node concept="2iRfu4" id="z8$f" role="2iSdaV" />
      <node concept="3F0ifn" id="z8$g" role="3EZMnx">
        <property role="3F0ifm" value="Precedencia" />
      </node>
      <node concept="3F0A7n" id="z8$h" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="z8$i" role="3EZMnx">
        <property role="3F0ifm" value="previo" />
      </node>
      <node concept="1iCGBv" id="z8$j" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yI" resolve="previo" />
        <node concept="1sVBvm" id="z8$k" role="1sWHZn">
          <node concept="3F0A7n" id="z8$l" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="z8$m" role="3EZMnx">
        <property role="3F0ifm" value="restringido" />
      </node>
      <node concept="1iCGBv" id="z8$n" role="3EZMnx">
        <ref role="1NtTu8" to="pc:z8yJ" resolve="restringido" />
        <node concept="1sVBvm" id="z8$o" role="1sWHZn">
          <node concept="3F0A7n" id="z8$p" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
</model>