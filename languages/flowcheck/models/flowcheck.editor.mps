<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:9c01a2f1-2c07-48c0-ba79-eed90a67156c(flowcheck.editor)">
  <persistence version="9" />
  <languages>
    <use id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor" version="15" />
    <use id="aee9cad2-acd4-4608-aef2-0004f6a1cdbd" name="jetbrains.mps.lang.actions" version="4" />
    <devkit ref="fbc25dd2-5da4-483a-8b19-70928e1b62d7(jetbrains.mps.devkit.general-purpose)" />
  </languages>
  <imports>
    <import index="z439" ref="r:996d7ffb-72e6-400d-bbfb-3df6e61a1d75(flowcheck.structure)" implicit="true" />
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" implicit="true" />
  </imports>
  <registry>
    <language id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor">
      <concept id="1071666914219" name="jetbrains.mps.lang.editor.structure.ConceptEditorDeclaration" flags="ig" index="24kQdi" />
      <concept id="1140524381322" name="jetbrains.mps.lang.editor.structure.CellModel_ListWithRole" flags="ng" index="2czfm3">
        <child id="1140524464360" name="cellLayout" index="2czzBx" />
        <child id="1140524464359" name="emptyCellModel" index="2czzBI" />
      </concept>
      <concept id="1106270571710" name="jetbrains.mps.lang.editor.structure.CellLayout_Vertical" flags="nn" index="2iRkQZ" />
      <concept id="1237303669825" name="jetbrains.mps.lang.editor.structure.CellLayout_Indent" flags="nn" index="l2Vlx" />
      <concept id="1080736578640" name="jetbrains.mps.lang.editor.structure.BaseEditorComponent" flags="ig" index="2wURMF">
        <child id="1080736633877" name="cellModel" index="2wV5jI" />
      </concept>
      <concept id="1186414928363" name="jetbrains.mps.lang.editor.structure.SelectableStyleSheetItem" flags="ln" index="VPM3Z" />
      <concept id="1088013125922" name="jetbrains.mps.lang.editor.structure.CellModel_RefCell" flags="sg" stub="730538219795941030" index="1iCGBv">
        <child id="1088186146602" name="editorComponent" index="1sWHZn" />
      </concept>
      <concept id="1088185857835" name="jetbrains.mps.lang.editor.structure.InlineEditorComponent" flags="ig" index="1sVBvm" />
      <concept id="1139848536355" name="jetbrains.mps.lang.editor.structure.CellModel_WithRole" flags="ng" index="1$h60E">
        <property id="1140017977771" name="readOnly" index="1Intyy" />
        <reference id="1140103550593" name="relationDeclaration" index="1NtTu8" />
      </concept>
      <concept id="1073389446423" name="jetbrains.mps.lang.editor.structure.CellModel_Collection" flags="sn" stub="3013115976261988961" index="3EZMnI">
        <child id="1106270802874" name="cellLayout" index="2iSdaV" />
        <child id="1073389446424" name="childCellModel" index="3EZMnx" />
      </concept>
      <concept id="1073389577006" name="jetbrains.mps.lang.editor.structure.CellModel_Constant" flags="sn" stub="3610246225209162225" index="3F0ifn">
        <property id="1073389577007" name="text" index="3F0ifm" />
      </concept>
      <concept id="1073389658414" name="jetbrains.mps.lang.editor.structure.CellModel_Property" flags="sg" stub="730538219796134133" index="3F0A7n" />
      <concept id="1219418625346" name="jetbrains.mps.lang.editor.structure.IStyleContainer" flags="ngI" index="3F0Thp">
        <child id="1219418656006" name="styleItem" index="3F10Kt" />
      </concept>
      <concept id="1073389882823" name="jetbrains.mps.lang.editor.structure.CellModel_RefNode" flags="sg" stub="730538219795960754" index="3F1sOY" />
      <concept id="1073390211982" name="jetbrains.mps.lang.editor.structure.CellModel_RefNodeList" flags="sg" stub="2794558372793454595" index="3F2HdR" />
      <concept id="1166049232041" name="jetbrains.mps.lang.editor.structure.AbstractComponent" flags="ng" index="1XWOmA">
        <reference id="1166049300910" name="conceptDeclaration" index="1XX52x" />
      </concept>
    </language>
  </registry>
  <node concept="24kQdi" id="2s0vYoqjnFD">
    <ref role="1XX52x" to="z439:2s0vYoqjaRR" resolve="Role" />
    <node concept="3EZMnI" id="2s0vYoqjnFH" role="2wV5jI">
      <node concept="3F0ifn" id="2s0vYoqjnFL" role="3EZMnx">
        <property role="3F0ifm" value="role" />
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnFO" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="l2Vlx" id="2s0vYoqjnFK" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnFR">
    <ref role="1XX52x" to="z439:2s0vYoqjaRT" resolve="User" />
    <node concept="3EZMnI" id="2s0vYoqjnFT" role="2wV5jI">
      <node concept="3F0ifn" id="2s0vYoqjnFZ" role="3EZMnx">
        <property role="3F0ifm" value="user" />
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnG4" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="l2Vlx" id="2s0vYoqjnFW" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnG6">
    <ref role="1XX52x" to="z439:7J5FS7XwsDS" resolve="StartEvent" />
    <node concept="3EZMnI" id="2s0vYoqjnG8" role="2wV5jI">
      <node concept="3F0ifn" id="2s0vYoqjnGe" role="3EZMnx">
        <property role="3F0ifm" value="start" />
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnGh" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="l2Vlx" id="2s0vYoqjnGb" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnGj">
    <ref role="1XX52x" to="z439:7J5FS7XwsDT" resolve="EndEvent" />
    <node concept="3EZMnI" id="2s0vYoqjnGl" role="2wV5jI">
      <node concept="3F0ifn" id="2s0vYoqjnGr" role="3EZMnx">
        <property role="3F0ifm" value="end" />
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnGw" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="l2Vlx" id="2s0vYoqjnGo" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnGy">
    <ref role="1XX52x" to="z439:2s0vYoqjaS4" resolve="DataObject" />
    <node concept="3EZMnI" id="2s0vYoqjnG$" role="2wV5jI">
      <node concept="3F0ifn" id="2s0vYoqjnGE" role="3EZMnx">
        <property role="3F0ifm" value="data" />
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnGH" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnGN" role="3EZMnx">
        <property role="3F0ifm" value=":" />
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnGK" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaS6" resolve="type" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnGR" role="3EZMnx">
        <property role="3F0ifm" value="=" />
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnGU" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaS7" resolve="initialValue" />
      </node>
      <node concept="l2Vlx" id="2s0vYoqjnGB" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnGW">
    <ref role="1XX52x" to="z439:7J5FS7XwsDQ" resolve="Task" />
    <node concept="3EZMnI" id="2s0vYoqjnGY" role="2wV5jI">
      <node concept="3F0ifn" id="2s0vYoqjnH4" role="3EZMnx">
        <property role="3F0ifm" value="task" />
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnH9" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnJH" role="3EZMnx">
        <property role="3F0ifm" value="by" />
      </node>
      <node concept="1iCGBv" id="2s0vYoqjnHc" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSr" resolve="responsible" />
        <node concept="1sVBvm" id="2s0vYoqjnHe" role="1sWHZn">
          <node concept="3F0A7n" id="2s0vYoqjnHi" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="l2Vlx" id="2s0vYoqjnH1" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnHk">
    <ref role="1XX52x" to="z439:7J5FS7XwsDR" resolve="Decision" />
    <node concept="3EZMnI" id="2s0vYoqjnHm" role="2wV5jI">
      <node concept="3F0ifn" id="2s0vYoqjnHs" role="3EZMnx">
        <property role="3F0ifm" value="decision" />
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnHv" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnJK" role="3EZMnx">
        <property role="3F0ifm" value="by" />
      </node>
      <node concept="1iCGBv" id="2s0vYoqjnH$" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSr" resolve="responsible" />
        <node concept="1sVBvm" id="2s0vYoqjnHA" role="1sWHZn">
          <node concept="3F0A7n" id="2s0vYoqjnHE" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="l2Vlx" id="2s0vYoqjnHp" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnHG">
    <ref role="1XX52x" to="z439:2s0vYoqjaSc" resolve="Assignment" />
    <node concept="3EZMnI" id="2s0vYoqjnHI" role="2wV5jI">
      <node concept="3F0ifn" id="2s0vYoqjnHO" role="3EZMnx">
        <property role="3F0ifm" value="assign" />
      </node>
      <node concept="1iCGBv" id="2s0vYoqjnHR" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSd" resolve="user" />
        <node concept="1sVBvm" id="2s0vYoqjnHT" role="1sWHZn">
          <node concept="3F0A7n" id="2s0vYoqjnHX" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnJN" role="3EZMnx">
        <property role="3F0ifm" value="as" />
      </node>
      <node concept="1iCGBv" id="2s0vYoqjnI0" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSe" resolve="role" />
        <node concept="1sVBvm" id="2s0vYoqjnI2" role="1sWHZn">
          <node concept="3F0A7n" id="2s0vYoqjnI6" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="l2Vlx" id="2s0vYoqjnHL" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnI8">
    <ref role="1XX52x" to="z439:2s0vYoqjaS8" resolve="Condition" />
    <node concept="3EZMnI" id="2s0vYoqjnIc" role="2wV5jI">
      <node concept="3F0ifn" id="2s0vYoqjnIg" role="3EZMnx">
        <property role="3F0ifm" value="when" />
      </node>
      <node concept="1iCGBv" id="2s0vYoqjnIj" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSb" resolve="variable" />
        <node concept="1sVBvm" id="2s0vYoqjnIl" role="1sWHZn">
          <node concept="3F0A7n" id="2s0vYoqjnIp" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnIs" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaS9" resolve="operator" />
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnIv" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSa" resolve="value" />
      </node>
      <node concept="l2Vlx" id="2s0vYoqjnIf" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnIx">
    <ref role="1XX52x" to="z439:2s0vYoqjaSj" resolve="Rule" />
    <node concept="3EZMnI" id="2s0vYoqjnIz" role="2wV5jI">
      <node concept="3F0ifn" id="2s0vYoqjnIB" role="3EZMnx">
        <property role="3F0ifm" value="rule" />
      </node>
      <node concept="3F0A7n" id="2s0vYoqjnIE" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnIH" role="3EZMnx">
        <property role="3F0ifm" value=":" />
      </node>
      <node concept="1iCGBv" id="2s0vYoqjnIM" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSl" resolve="before" />
        <node concept="1sVBvm" id="2s0vYoqjnIO" role="1sWHZn">
          <node concept="3F0A7n" id="2s0vYoqjnIU" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnIZ" role="3EZMnx">
        <property role="3F0ifm" value="before" />
      </node>
      <node concept="1iCGBv" id="2s0vYoqjnJ2" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSm" resolve="after" />
        <node concept="1sVBvm" id="2s0vYoqjnJ4" role="1sWHZn">
          <node concept="3F0A7n" id="2s0vYoqjnJ8" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="l2Vlx" id="2s0vYoqjnIA" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnJa">
    <ref role="1XX52x" to="z439:2s0vYoqjaSf" resolve="Transition" />
    <node concept="3EZMnI" id="2s0vYoqjnKW" role="2wV5jI">
      <node concept="3F1sOY" id="2s0vYoqjnL0" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjnKH" resolve="source" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnL5" role="3EZMnx">
        <property role="3F0ifm" value="to" />
      </node>
      <node concept="3F1sOY" id="2s0vYoqjnL8" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjnKI" resolve="target" />
      </node>
      <node concept="3F1sOY" id="2s0vYoqjnLb" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSi" resolve="condition" />
      </node>
      <node concept="l2Vlx" id="2s0vYoqjnKZ" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnJP">
    <ref role="1XX52x" to="z439:7J5FS7XwsD$" resolve="ProcessModel" />
    <node concept="3EZMnI" id="2s0vYoqjnJR" role="2wV5jI">
      <node concept="3EZMnI" id="2s0vYoqjnJV" role="3EZMnx">
        <node concept="VPM3Z" id="2s0vYoqjnJX" role="3F10Kt" />
        <node concept="3F0ifn" id="2s0vYoqjnK3" role="3EZMnx">
          <property role="3F0ifm" value="model" />
        </node>
        <node concept="3F0A7n" id="2s0vYoqjnK6" role="3EZMnx">
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
        <node concept="l2Vlx" id="2s0vYoqjnK0" role="2iSdaV" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnK9" role="3EZMnx">
        <property role="3F0ifm" value="roles:" />
      </node>
      <node concept="3F2HdR" id="2s0vYoqjnKc" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSx" resolve="roles" />
        <node concept="2iRkQZ" id="2s0vYoqjnKe" role="2czzBx" />
        <node concept="3F0ifn" id="2s0vYoqjnKf" role="2czzBI" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnKh" role="3EZMnx">
        <property role="3F0ifm" value="users:" />
      </node>
      <node concept="3F2HdR" id="2s0vYoqjnKk" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSy" resolve="users" />
        <node concept="2iRkQZ" id="2s0vYoqjnKm" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnKn" role="3EZMnx">
        <property role="3F0ifm" value="assignments:" />
      </node>
      <node concept="3F2HdR" id="2s0vYoqjnKp" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaS$" resolve="assignments" />
        <node concept="2iRkQZ" id="2s0vYoqjnKr" role="2czzBx" />
      </node>
      <node concept="3F2HdR" id="2s0vYoqjnKt" role="3EZMnx">
        <ref role="1NtTu8" to="z439:7J5FS7XwsDG" resolve="processes" />
        <node concept="2iRkQZ" id="2s0vYoqjnKv" role="2czzBx" />
      </node>
      <node concept="2iRkQZ" id="2s0vYoqjnJU" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnKz">
    <ref role="1XX52x" to="z439:2s0vYoqjnKx" resolve="ActivityRef" />
    <node concept="1iCGBv" id="2s0vYoqjnK_" role="2wV5jI">
      <ref role="1NtTu8" to="z439:2s0vYoqjnKy" resolve="activity" />
      <node concept="1sVBvm" id="2s0vYoqjnKB" role="1sWHZn">
        <node concept="3F0A7n" id="2s0vYoqjnKF" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="2s0vYoqjnLg">
    <ref role="1XX52x" to="z439:7J5FS7XwsCE" resolve="Process" />
    <node concept="3EZMnI" id="2s0vYoqjnLi" role="2wV5jI">
      <node concept="3EZMnI" id="2s0vYoqjnLm" role="3EZMnx">
        <node concept="VPM3Z" id="2s0vYoqjnLo" role="3F10Kt" />
        <node concept="3F0ifn" id="2s0vYoqjnLv" role="3EZMnx">
          <property role="3F0ifm" value="process" />
        </node>
        <node concept="3F0A7n" id="2s0vYoqjnLy" role="3EZMnx">
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
        <node concept="l2Vlx" id="2s0vYoqjnLr" role="2iSdaV" />
      </node>
      <node concept="3EZMnI" id="2s0vYoqjnLA" role="3EZMnx">
        <node concept="VPM3Z" id="2s0vYoqjnLC" role="3F10Kt" />
        <node concept="3F0ifn" id="2s0vYoqjnLH" role="3EZMnx">
          <property role="3F0ifm" value="description" />
        </node>
        <node concept="3F0A7n" id="2s0vYoqjnLK" role="3EZMnx">
          <ref role="1NtTu8" to="z439:7J5FS7XwsDy" resolve="description" />
        </node>
        <node concept="l2Vlx" id="2s0vYoqjnLF" role="2iSdaV" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnLN" role="3EZMnx">
        <property role="3F0ifm" value="activities:" />
      </node>
      <node concept="3F2HdR" id="2s0vYoqjnLQ" role="3EZMnx">
        <ref role="1NtTu8" to="z439:7J5FS7XwsDK" resolve="activities" />
        <node concept="2iRkQZ" id="2s0vYoqjnLS" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnM0" role="3EZMnx">
        <property role="3F0ifm" value="data:" />
      </node>
      <node concept="3F2HdR" id="2s0vYoqjnM4" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSv" resolve="dataObjects" />
        <node concept="2iRkQZ" id="2s0vYoqjnM6" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnMb" role="3EZMnx">
        <property role="3F0ifm" value="transitions:" />
      </node>
      <node concept="3F0ifn" id="2s0vYoqjnMp" role="3EZMnx">
        <property role="3F0ifm" value="rules:" />
      </node>
      <node concept="3F2HdR" id="2s0vYoqjnMs" role="3EZMnx">
        <ref role="1NtTu8" to="z439:2s0vYoqjaSw" resolve="rules" />
        <node concept="2iRkQZ" id="2s0vYoqjnMu" role="2czzBx" />
      </node>
      <node concept="2iRkQZ" id="2s0vYoqjnLl" role="2iSdaV" />
    </node>
  </node>
</model>

