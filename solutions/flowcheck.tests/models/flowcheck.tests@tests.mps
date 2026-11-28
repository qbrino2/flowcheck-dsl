<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:658931b7-4557-4697-aa6e-b9d4a1e249bd(flowcheck.tests@tests)">
  <persistence version="9" />
  <languages>
    <use id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test" version="6" />
    <use id="acaeb276-1045-471f-8dfc-11c39bbe7ec6" name="flowcheck" version="0" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <use id="f61473f9-130f-42f6-b98d-6c438812c2f6" name="jetbrains.mps.baseLanguage.unitTest" version="1" />
    <use id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel" version="19" />
  </languages>
  <imports>
    <import index="wxln" ref="r:37a43264-1219-49a0-81a3-6d519eb64d8e(flowcheck.typesystem)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
  </imports>
  <registry>
    <language id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test">
      <concept id="1215507671101" name="jetbrains.mps.lang.test.structure.NodeErrorCheckOperation" flags="ng" index="1TM$A" />
      <concept id="1215511704609" name="jetbrains.mps.lang.test.structure.NodeWarningCheckOperation" flags="ng" index="29bkU" />
      <concept id="1215603922101" name="jetbrains.mps.lang.test.structure.NodeOperationsContainer" flags="ng" index="7CXmI">
        <child id="1215604436604" name="nodeOperations" index="7EUXB" />
      </concept>
      <concept id="1215607067978" name="jetbrains.mps.lang.test.structure.CheckNodeForErrorMessagesOperation" flags="ng" index="7OXhh">
        <property id="3743352646565420194" name="includeSelf" index="GvXf4" />
      </concept>
      <concept id="7835233914439520906" name="jetbrains.mps.lang.test.structure.AbstractNodeRuleCheckOperation" flags="ng" index="mZCkL">
        <child id="710597951278798299" name="expectedMessage" index="1DMPz9" />
      </concept>
      <concept id="511191073233700873" name="jetbrains.mps.lang.test.structure.ScopesTest" flags="ng" index="2rqxmr">
        <reference id="5449224527592117654" name="checkingReference" index="1BTHP0" />
        <child id="3655334166513314307" name="nodes" index="3KTr4d" />
      </concept>
      <concept id="1216913645126" name="jetbrains.mps.lang.test.structure.NodesTestCase" flags="lg" index="1lH9Xt">
        <property id="2616911529524314943" name="accessMode" index="3DII0k" />
        <child id="1217501822150" name="nodesToCheck" index="1SKRRt" />
        <child id="1217501895093" name="testMethods" index="1SL9yI" />
      </concept>
      <concept id="1216989428737" name="jetbrains.mps.lang.test.structure.TestNode" flags="ng" index="1qefOq">
        <child id="1216989461394" name="nodeToCheck" index="1qenE9" />
      </concept>
      <concept id="1210673684636" name="jetbrains.mps.lang.test.structure.TestNodeAnnotation" flags="ng" index="3xLA65" />
      <concept id="1210674524691" name="jetbrains.mps.lang.test.structure.TestNodeReference" flags="nn" index="3xONca">
        <reference id="1210674534086" name="declaration" index="3xOPvv" />
      </concept>
      <concept id="710597951278798236" name="jetbrains.mps.lang.test.structure.ExpectedMessageContainer" flags="ng" index="1DMPye">
        <property id="710597951278798237" name="text" index="1DMPyf" />
      </concept>
      <concept id="3655334166513314291" name="jetbrains.mps.lang.test.structure.ScopesExpectedNode" flags="ng" index="3KTrbX">
        <reference id="4052780437578824735" name="ref" index="3AHY9a" />
      </concept>
      <concept id="1225978065297" name="jetbrains.mps.lang.test.structure.SimpleNodeTest" flags="ng" index="1LZb2c" />
    </language>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1068580123132" name="jetbrains.mps.baseLanguage.structure.BaseMethodDeclaration" flags="ng" index="3clF44">
        <child id="1068580123133" name="returnType" index="3clF45" />
        <child id="1068580123135" name="body" index="3clF47" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068580320020" name="jetbrains.mps.baseLanguage.structure.IntegerConstant" flags="nn" index="3cmrfG">
        <property id="1068580320021" name="value" index="3cmrfH" />
      </concept>
      <concept id="1068581517677" name="jetbrains.mps.baseLanguage.structure.VoidType" flags="in" index="3cqZAl" />
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
    </language>
    <language id="acaeb276-1045-471f-8dfc-11c39bbe7ec6" name="flowcheck">
      <concept id="8918727609915918890" name="flowcheck.structure.Process" flags="ng" index="26h6mF">
        <property id="8918727609915918946" name="description" index="26h6nz" />
        <child id="8918727609915918960" name="activities" index="26h6nL" />
        <child id="2810386793739628064" name="rules" index="Xjd76" />
        <child id="2810386793739628062" name="transitions" index="Xjd7S" />
        <child id="2810386793739628063" name="dataObjects" index="Xjd7T" />
      </concept>
      <concept id="8918727609915918948" name="flowcheck.structure.ProcessModel" flags="ng" index="26h6n_">
        <child id="8918727609915918956" name="processes" index="26h6nH" />
        <child id="2810386793739628068" name="assignments" index="Xjd72" />
        <child id="2810386793739628066" name="users" index="Xjd74" />
        <child id="2810386793739628065" name="roles" index="Xjd77" />
      </concept>
      <concept id="8918727609915918967" name="flowcheck.structure.Decision" flags="ng" index="26h6nQ" />
      <concept id="8918727609915918966" name="flowcheck.structure.Task" flags="ng" index="26h6nR" />
      <concept id="8918727609915918969" name="flowcheck.structure.EndEvent" flags="ng" index="26h6nS" />
      <concept id="8918727609915918968" name="flowcheck.structure.StartEvent" flags="ng" index="26h6nT" />
      <concept id="2810386793739628036" name="flowcheck.structure.DataObject" flags="ng" index="Xjd7y">
        <property id="2810386793739628038" name="type" index="Xjd7w" />
        <property id="2810386793739628039" name="initialValue" index="Xjd7x" />
      </concept>
      <concept id="2810386793739628047" name="flowcheck.structure.Transition" flags="ng" index="Xjd7D">
        <child id="2810386793739628050" name="condition" index="Xjd7O" />
        <child id="2810386793739680814" name="target" index="Xjgf8" />
        <child id="2810386793739680813" name="source" index="Xjgfb" />
      </concept>
      <concept id="2810386793739628044" name="flowcheck.structure.Assignment" flags="ng" index="Xjd7E">
        <reference id="2810386793739628046" name="role" index="Xjd7C" />
        <reference id="2810386793739628045" name="user" index="Xjd7F" />
      </concept>
      <concept id="2810386793739628040" name="flowcheck.structure.Condition" flags="ng" index="Xjd7I">
        <property id="2810386793739628042" name="value" index="Xjd7G" />
        <property id="2810386793739628041" name="operator" index="Xjd7J" />
        <reference id="2810386793739628043" name="variable" index="Xjd7H" />
      </concept>
      <concept id="2810386793739628051" name="flowcheck.structure.Rule" flags="ng" index="Xjd7P">
        <reference id="2810386793739628054" name="after" index="Xjd7K" />
        <reference id="2810386793739628053" name="before" index="Xjd7N" />
      </concept>
      <concept id="2810386793739628058" name="flowcheck.structure.IHasResponsible" flags="ngI" index="Xjd7W">
        <reference id="2810386793739628059" name="responsible" index="Xjd7X" />
      </concept>
      <concept id="2810386793739628023" name="flowcheck.structure.Role" flags="ng" index="Xjd8h" />
      <concept id="2810386793739628025" name="flowcheck.structure.User" flags="ng" index="Xjd8v" />
      <concept id="2810386793739680801" name="flowcheck.structure.ActivityRef" flags="ng" index="Xjgf7">
        <reference id="2810386793739680802" name="activity" index="Xjgf4" />
      </concept>
    </language>
    <language id="f61473f9-130f-42f6-b98d-6c438812c2f6" name="jetbrains.mps.baseLanguage.unitTest">
      <concept id="8427750732757990717" name="jetbrains.mps.baseLanguage.unitTest.structure.BinaryAssert" flags="nn" index="3tpDYu">
        <child id="8427750732757990725" name="actual" index="3tpDZA" />
        <child id="8427750732757990724" name="expected" index="3tpDZB" />
      </concept>
      <concept id="1171978097730" name="jetbrains.mps.baseLanguage.unitTest.structure.AssertEquals" flags="nn" index="3vlDli" />
      <concept id="1171981022339" name="jetbrains.mps.baseLanguage.unitTest.structure.AssertTrue" flags="nn" index="3vwNmj">
        <child id="1171981057159" name="condition" index="3vwVQn" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <child id="5169995583184591170" name="smodelAttribute" index="lGtFl" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="1lH9Xt" id="1HwAKocovz$">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="DetectsErrors" />
    <node concept="1qefOq" id="1HwAKocovz_" role="1SKRRt">
      <node concept="26h6n_" id="1HwAKocovzA" role="1qenE9">
        <property role="TrG5h" value="Valid1_PurchaseFlow" />
        <node concept="Xjd7E" id="1HwAKocovzB" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovzD" resolve="ana" />
          <ref role="Xjd7C" node="1HwAKocovzF" resolve="Clerk" />
        </node>
        <node concept="Xjd7E" id="1HwAKocovzC" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovzE" resolve="luis" />
          <ref role="Xjd7C" node="1HwAKocovzG" resolve="Manager" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovzD" role="Xjd74">
          <property role="TrG5h" value="ana" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovzE" role="Xjd74">
          <property role="TrG5h" value="luis" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovzF" role="Xjd77">
          <property role="TrG5h" value="Clerk" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovzG" role="Xjd77">
          <property role="TrG5h" value="Manager" />
        </node>
        <node concept="26h6mF" id="1HwAKocovzH" role="26h6nH">
          <property role="TrG5h" value="Purchase" />
          <property role="26h6nz" value="Approval of purchase orders" />
          <node concept="26h6nT" id="1HwAKocovzI" role="26h6nL">
            <property role="TrG5h" value="Begin" />
          </node>
          <node concept="26h6nR" id="1HwAKocovzJ" role="26h6nL">
            <property role="TrG5h" value="Request" />
            <ref role="Xjd7X" node="1HwAKocovzF" resolve="Clerk" />
          </node>
          <node concept="26h6nQ" id="1HwAKocovzK" role="26h6nL">
            <property role="TrG5h" value="Approve" />
            <ref role="Xjd7X" node="1HwAKocovzG" resolve="Manager" />
          </node>
          <node concept="26h6nR" id="1HwAKocovzL" role="26h6nL">
            <property role="TrG5h" value="Pay" />
            <ref role="Xjd7X" node="1HwAKocovzF" resolve="Clerk" />
          </node>
          <node concept="26h6nS" id="1HwAKocovzM" role="26h6nL">
            <property role="TrG5h" value="Done" />
          </node>
          <node concept="Xjd7y" id="1HwAKocovzN" role="Xjd7T">
            <property role="TrG5h" value="amount" />
            <property role="Xjd7w" value="2s0vYoqjaRX/number" />
            <property role="Xjd7x" value="500" />
          </node>
          <node concept="Xjd7P" id="1HwAKocovzO" role="Xjd76">
            <property role="TrG5h" value="R1" />
            <ref role="Xjd7N" node="1HwAKocovzJ" resolve="Request" />
            <ref role="Xjd7K" node="1HwAKocovzL" resolve="Pay" />
          </node>
          <node concept="Xjd7D" id="1HwAKocovzP" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovzQ" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovzI" resolve="Begin" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovzR" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovzJ" resolve="Request" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovzS" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovzT" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovzJ" resolve="Request" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovzU" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovzK" resolve="Approve" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovzV" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovzW" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovzK" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovzX" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovzL" resolve="Pay" />
            </node>
            <node concept="Xjd7I" id="1HwAKocovzY" role="Xjd7O">
              <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
              <property role="Xjd7G" value="100" />
              <ref role="Xjd7H" node="1HwAKocovzN" resolve="amount" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovzZ" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov$0" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovzK" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov$1" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovzM" resolve="Done" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov$2" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov$3" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovzL" resolve="Pay" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov$4" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovzM" resolve="Done" />
            </node>
          </node>
        </node>
        <node concept="7CXmI" id="1HwAKocoYKU" role="lGtFl">
          <node concept="7OXhh" id="1HwAKocoYKV" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="1HwAKocov$5" role="1SKRRt">
      <node concept="26h6n_" id="1HwAKocov$d" role="1qenE9">
        <property role="TrG5h" value="Valid2_LeaveRequest" />
        <node concept="Xjd7E" id="1HwAKocov$e" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocov$g" resolve="carla" />
          <ref role="Xjd7C" node="1HwAKocov$i" resolve="Employee" />
        </node>
        <node concept="Xjd7E" id="1HwAKocov$f" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocov$h" resolve="diego" />
          <ref role="Xjd7C" node="1HwAKocov$j" resolve="Boss" />
        </node>
        <node concept="Xjd8v" id="1HwAKocov$g" role="Xjd74">
          <property role="TrG5h" value="carla" />
        </node>
        <node concept="Xjd8v" id="1HwAKocov$h" role="Xjd74">
          <property role="TrG5h" value="diego" />
        </node>
        <node concept="Xjd8h" id="1HwAKocov$i" role="Xjd77">
          <property role="TrG5h" value="Employee" />
        </node>
        <node concept="Xjd8h" id="1HwAKocov$j" role="Xjd77">
          <property role="TrG5h" value="Boss" />
        </node>
        <node concept="26h6mF" id="1HwAKocov$k" role="26h6nH">
          <property role="TrG5h" value="Leave" />
          <property role="26h6nz" value="Vacation request with revision loop" />
          <node concept="26h6nT" id="1HwAKocov$l" role="26h6nL">
            <property role="TrG5h" value="Begin" />
          </node>
          <node concept="26h6nR" id="1HwAKocov$m" role="26h6nL">
            <property role="TrG5h" value="Submit" />
            <ref role="Xjd7X" node="1HwAKocov$i" resolve="Employee" />
          </node>
          <node concept="26h6nQ" id="1HwAKocov$n" role="26h6nL">
            <property role="TrG5h" value="Review" />
            <ref role="Xjd7X" node="1HwAKocov$j" resolve="Boss" />
          </node>
          <node concept="26h6nR" id="1HwAKocov$o" role="26h6nL">
            <property role="TrG5h" value="Revise" />
            <ref role="Xjd7X" node="1HwAKocov$i" resolve="Employee" />
            <node concept="7CXmI" id="1HwAKocovBJ" role="lGtFl">
              <node concept="29bkU" id="1HwAKocovBK" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovBL" role="1DMPz9">
                  <property role="1DMPyf" value="Warning: [reasoner] Cycle detected {Revise, Review, Submit} (it has an exit, so it may terminate)" />
                </node>
              </node>
            </node>
          </node>
          <node concept="26h6nS" id="1HwAKocov$p" role="26h6nL">
            <property role="TrG5h" value="Approved" />
          </node>
          <node concept="Xjd7P" id="1HwAKocov$q" role="Xjd76">
            <property role="TrG5h" value="R1" />
            <ref role="Xjd7N" node="1HwAKocov$m" resolve="Submit" />
            <ref role="Xjd7K" node="1HwAKocov$p" resolve="Approved" />
          </node>
          <node concept="Xjd7D" id="1HwAKocov$r" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov$s" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov$l" resolve="Begin" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov$t" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov$m" resolve="Submit" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov$u" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov$v" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov$m" resolve="Submit" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov$w" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov$n" resolve="Review" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov$x" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov$y" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov$n" resolve="Review" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov$z" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov$p" resolve="Approved" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov$$" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov$_" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov$n" resolve="Review" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov$A" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov$o" resolve="Revise" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov$B" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov$C" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov$o" resolve="Revise" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov$D" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov$m" resolve="Submit" />
            </node>
          </node>
        </node>
        <node concept="7CXmI" id="1HwAKocp2p4" role="lGtFl">
          <node concept="7OXhh" id="1HwAKocp2p5" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="1HwAKocov$6" role="1SKRRt">
      <node concept="26h6n_" id="1HwAKocov$E" role="1qenE9">
        <property role="TrG5h" value="Valid3_Onboarding" />
        <node concept="Xjd7E" id="1HwAKocov$F" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocov$H" resolve="sofia" />
          <ref role="Xjd7C" node="1HwAKocov$J" resolve="ITAdmin" />
        </node>
        <node concept="Xjd7E" id="1HwAKocov$G" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocov$I" resolve="mateo" />
          <ref role="Xjd7C" node="1HwAKocov$K" resolve="Mentor" />
        </node>
        <node concept="Xjd8v" id="1HwAKocov$H" role="Xjd74">
          <property role="TrG5h" value="sofia" />
        </node>
        <node concept="Xjd8v" id="1HwAKocov$I" role="Xjd74">
          <property role="TrG5h" value="mateo" />
        </node>
        <node concept="Xjd8h" id="1HwAKocov$J" role="Xjd77">
          <property role="TrG5h" value="ITAdmin" />
        </node>
        <node concept="Xjd8h" id="1HwAKocov$K" role="Xjd77">
          <property role="TrG5h" value="Mentor" />
        </node>
        <node concept="26h6mF" id="1HwAKocov$L" role="26h6nH">
          <property role="TrG5h" value="Onboarding" />
          <property role="26h6nz" value="New employee onboarding" />
          <node concept="26h6nT" id="1HwAKocov$M" role="26h6nL">
            <property role="TrG5h" value="Hire" />
          </node>
          <node concept="26h6nR" id="1HwAKocov$N" role="26h6nL">
            <property role="TrG5h" value="CreateAccount" />
            <ref role="Xjd7X" node="1HwAKocov$J" resolve="ITAdmin" />
          </node>
          <node concept="26h6nR" id="1HwAKocov$O" role="26h6nL">
            <property role="TrG5h" value="Training" />
            <ref role="Xjd7X" node="1HwAKocov$K" resolve="Mentor" />
          </node>
          <node concept="26h6nS" id="1HwAKocov$P" role="26h6nL">
            <property role="TrG5h" value="Ready" />
          </node>
          <node concept="Xjd7y" id="1HwAKocov$Q" role="Xjd7T">
            <property role="TrG5h" value="department" />
            <property role="Xjd7w" value="2s0vYoqjaRY/text" />
            <property role="Xjd7x" value="sales" />
          </node>
          <node concept="Xjd7P" id="1HwAKocov$R" role="Xjd76">
            <property role="TrG5h" value="R1" />
            <ref role="Xjd7N" node="1HwAKocov$N" resolve="CreateAccount" />
            <ref role="Xjd7K" node="1HwAKocov$O" resolve="Training" />
          </node>
          <node concept="Xjd7D" id="1HwAKocov$S" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov$T" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov$M" resolve="Hire" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov$U" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov$N" resolve="CreateAccount" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov$V" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov$W" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov$N" resolve="CreateAccount" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov$X" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov$O" resolve="Training" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov$Y" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov$Z" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov$O" resolve="Training" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov_0" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov$P" resolve="Ready" />
            </node>
            <node concept="Xjd7I" id="1HwAKocov_1" role="Xjd7O">
              <property role="Xjd7J" value="2s0vYoqjaS0/eq" />
              <property role="Xjd7G" value="sales" />
              <ref role="Xjd7H" node="1HwAKocov$Q" resolve="department" />
            </node>
          </node>
        </node>
        <node concept="7CXmI" id="1HwAKocp2p6" role="lGtFl">
          <node concept="7OXhh" id="1HwAKocp2p7" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="1HwAKocov$7" role="1SKRRt">
      <node concept="26h6n_" id="1HwAKocov_2" role="1qenE9">
        <property role="TrG5h" value="Invalid1_Unreachable" />
        <node concept="Xjd7E" id="1HwAKocov_3" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocov_5" resolve="ana" />
          <ref role="Xjd7C" node="1HwAKocov_7" resolve="Clerk" />
        </node>
        <node concept="Xjd7E" id="1HwAKocov_4" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocov_6" resolve="luis" />
          <ref role="Xjd7C" node="1HwAKocov_8" resolve="Manager" />
        </node>
        <node concept="Xjd8v" id="1HwAKocov_5" role="Xjd74">
          <property role="TrG5h" value="ana" />
        </node>
        <node concept="Xjd8v" id="1HwAKocov_6" role="Xjd74">
          <property role="TrG5h" value="luis" />
        </node>
        <node concept="Xjd8h" id="1HwAKocov_7" role="Xjd77">
          <property role="TrG5h" value="Clerk" />
        </node>
        <node concept="Xjd8h" id="1HwAKocov_8" role="Xjd77">
          <property role="TrG5h" value="Manager" />
        </node>
        <node concept="26h6mF" id="1HwAKocov_9" role="26h6nH">
          <property role="TrG5h" value="Purchase" />
          <property role="26h6nz" value="Audit task never reached" />
          <node concept="26h6nT" id="1HwAKocov_a" role="26h6nL">
            <property role="TrG5h" value="Begin" />
          </node>
          <node concept="26h6nR" id="1HwAKocov_b" role="26h6nL">
            <property role="TrG5h" value="Request" />
            <ref role="Xjd7X" node="1HwAKocov_7" resolve="Clerk" />
          </node>
          <node concept="26h6nQ" id="1HwAKocov_c" role="26h6nL">
            <property role="TrG5h" value="Approve" />
            <ref role="Xjd7X" node="1HwAKocov_8" resolve="Manager" />
          </node>
          <node concept="26h6nR" id="1HwAKocov_d" role="26h6nL">
            <property role="TrG5h" value="Pay" />
            <ref role="Xjd7X" node="1HwAKocov_7" resolve="Clerk" />
          </node>
          <node concept="26h6nR" id="1HwAKocov_e" role="26h6nL">
            <property role="TrG5h" value="Audit" />
            <ref role="Xjd7X" node="1HwAKocov_7" resolve="Clerk" />
            <node concept="7CXmI" id="1HwAKocp7nH" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocp7nI" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocp7nJ" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [reasoner] Unreachable activity: no path from the start event to 'Audit'" />
                </node>
              </node>
            </node>
          </node>
          <node concept="26h6nS" id="1HwAKocov_f" role="26h6nL">
            <property role="TrG5h" value="Done" />
          </node>
          <node concept="Xjd7y" id="1HwAKocov_g" role="Xjd7T">
            <property role="TrG5h" value="amount" />
            <property role="Xjd7w" value="2s0vYoqjaRX/number" />
            <property role="Xjd7x" value="500" />
          </node>
          <node concept="Xjd7P" id="1HwAKocov_h" role="Xjd76">
            <property role="TrG5h" value="R1" />
            <ref role="Xjd7N" node="1HwAKocov_b" resolve="Request" />
            <ref role="Xjd7K" node="1HwAKocov_d" resolve="Pay" />
          </node>
          <node concept="Xjd7D" id="1HwAKocov_i" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov_j" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov_a" resolve="Begin" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov_k" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov_b" resolve="Request" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov_l" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov_m" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov_b" resolve="Request" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov_n" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov_c" resolve="Approve" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov_o" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov_p" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov_c" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov_q" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov_d" resolve="Pay" />
            </node>
            <node concept="Xjd7I" id="1HwAKocov_r" role="Xjd7O">
              <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
              <property role="Xjd7G" value="100" />
              <ref role="Xjd7H" node="1HwAKocov_g" resolve="amount" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov_s" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov_t" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov_c" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov_u" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov_f" resolve="Done" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov_v" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov_w" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov_d" resolve="Pay" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov_x" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov_f" resolve="Done" />
            </node>
          </node>
        </node>
        <node concept="7CXmI" id="1HwAKocp2p8" role="lGtFl">
          <node concept="7OXhh" id="1HwAKocp2p9" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="1HwAKocov$8" role="1SKRRt">
      <node concept="26h6n_" id="1HwAKocov_y" role="1qenE9">
        <property role="TrG5h" value="Invalid2_Deadlock" />
        <node concept="Xjd7E" id="1HwAKocov_z" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocov__" resolve="ana" />
          <ref role="Xjd7C" node="1HwAKocov_B" resolve="Clerk" />
        </node>
        <node concept="Xjd7E" id="1HwAKocov_$" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocov_A" resolve="luis" />
          <ref role="Xjd7C" node="1HwAKocov_C" resolve="Manager" />
        </node>
        <node concept="Xjd8v" id="1HwAKocov__" role="Xjd74">
          <property role="TrG5h" value="ana" />
        </node>
        <node concept="Xjd8v" id="1HwAKocov_A" role="Xjd74">
          <property role="TrG5h" value="luis" />
        </node>
        <node concept="Xjd8h" id="1HwAKocov_B" role="Xjd77">
          <property role="TrG5h" value="Clerk" />
        </node>
        <node concept="Xjd8h" id="1HwAKocov_C" role="Xjd77">
          <property role="TrG5h" value="Manager" />
        </node>
        <node concept="26h6mF" id="1HwAKocov_D" role="26h6nH">
          <property role="TrG5h" value="Purchase" />
          <property role="26h6nz" value="Pay has no outgoing transition" />
          <node concept="26h6nT" id="1HwAKocov_E" role="26h6nL">
            <property role="TrG5h" value="Begin" />
          </node>
          <node concept="26h6nR" id="1HwAKocov_F" role="26h6nL">
            <property role="TrG5h" value="Request" />
            <ref role="Xjd7X" node="1HwAKocov_B" resolve="Clerk" />
          </node>
          <node concept="26h6nQ" id="1HwAKocov_G" role="26h6nL">
            <property role="TrG5h" value="Approve" />
            <ref role="Xjd7X" node="1HwAKocov_C" resolve="Manager" />
          </node>
          <node concept="26h6nR" id="1HwAKocov_H" role="26h6nL">
            <property role="TrG5h" value="Pay" />
            <ref role="Xjd7X" node="1HwAKocov_B" resolve="Clerk" />
            <node concept="7CXmI" id="1HwAKocovBM" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocovBN" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovBO" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [reasoner] Deadlock: 'Pay' is not an end event and has no enabled outgoing transition" />
                </node>
              </node>
            </node>
          </node>
          <node concept="26h6nS" id="1HwAKocov_I" role="26h6nL">
            <property role="TrG5h" value="Done" />
          </node>
          <node concept="Xjd7y" id="1HwAKocov_J" role="Xjd7T">
            <property role="TrG5h" value="amount" />
            <property role="Xjd7w" value="2s0vYoqjaRX/number" />
            <property role="Xjd7x" value="500" />
          </node>
          <node concept="Xjd7P" id="1HwAKocov_K" role="Xjd76">
            <property role="TrG5h" value="R1" />
            <ref role="Xjd7N" node="1HwAKocov_F" resolve="Request" />
            <ref role="Xjd7K" node="1HwAKocov_H" resolve="Pay" />
          </node>
          <node concept="Xjd7D" id="1HwAKocov_L" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov_M" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov_E" resolve="Begin" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov_N" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov_F" resolve="Request" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov_O" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov_P" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov_F" resolve="Request" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov_Q" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov_G" resolve="Approve" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov_R" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov_S" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov_G" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov_T" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov_H" resolve="Pay" />
            </node>
            <node concept="Xjd7I" id="1HwAKocov_U" role="Xjd7O">
              <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
              <property role="Xjd7G" value="100" />
              <ref role="Xjd7H" node="1HwAKocov_J" resolve="amount" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocov_V" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocov_W" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocov_G" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocov_X" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocov_I" resolve="Done" />
            </node>
          </node>
          <node concept="3xLA65" id="1HwAKocovDB" role="lGtFl">
            <property role="TrG5h" value="deadlockProc" />
          </node>
        </node>
        <node concept="7CXmI" id="1HwAKocp2pa" role="lGtFl">
          <node concept="7OXhh" id="1HwAKocp2pb" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="1HwAKocov$9" role="1SKRRt">
      <node concept="26h6n_" id="1HwAKocov_Y" role="1qenE9">
        <property role="TrG5h" value="Invalid3_InfiniteLoop" />
        <node concept="Xjd7E" id="1HwAKocov_Z" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovA0" resolve="pedro" />
          <ref role="Xjd7C" node="1HwAKocovA1" resolve="Operator" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovA0" role="Xjd74">
          <property role="TrG5h" value="pedro" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovA1" role="Xjd77">
          <property role="TrG5h" value="Operator" />
        </node>
        <node concept="26h6mF" id="1HwAKocovA2" role="26h6nH">
          <property role="TrG5h" value="Production" />
          <property role="26h6nz" value="Rework loop without exit" />
          <node concept="26h6nT" id="1HwAKocovA3" role="26h6nL">
            <property role="TrG5h" value="Begin" />
            <node concept="7CXmI" id="1HwAKocovBP" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocovBQ" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovBR" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [reasoner] No path to an end event from 'Begin' (the process can never finish)" />
                </node>
              </node>
            </node>
          </node>
          <node concept="26h6nR" id="1HwAKocovA4" role="26h6nL">
            <property role="TrG5h" value="Produce" />
            <ref role="Xjd7X" node="1HwAKocovA1" resolve="Operator" />
            <node concept="7CXmI" id="1HwAKocovBS" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocovBT" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovBU" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [reasoner] No path to an end event from 'Produce' (the process can never finish)" />
                </node>
              </node>
            </node>
          </node>
          <node concept="26h6nR" id="1HwAKocovA5" role="26h6nL">
            <property role="TrG5h" value="Inspect" />
            <ref role="Xjd7X" node="1HwAKocovA1" resolve="Operator" />
            <node concept="7CXmI" id="1HwAKocovBV" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocovBW" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovBX" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [reasoner] No path to an end event from 'Inspect' (the process can never finish)" />
                </node>
              </node>
              <node concept="1TM$A" id="1HwAKocovBY" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovBZ" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [reasoner] Infinite loop: cycle {Inspect, Produce} has no exit transition" />
                </node>
              </node>
            </node>
          </node>
          <node concept="26h6nS" id="1HwAKocovA6" role="26h6nL">
            <property role="TrG5h" value="Done" />
            <node concept="7CXmI" id="1HwAKocovC0" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocovC1" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovC2" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [reasoner] Unreachable activity: no path from the start event to 'Done'" />
                </node>
              </node>
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovA7" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovA8" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovA3" resolve="Begin" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovA9" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovA4" resolve="Produce" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovAa" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovAb" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovA4" resolve="Produce" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovAc" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovA5" resolve="Inspect" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovAd" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovAe" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovA5" resolve="Inspect" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovAf" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovA4" resolve="Produce" />
            </node>
          </node>
          <node concept="3xLA65" id="1HwAKocovDC" role="lGtFl">
            <property role="TrG5h" value="loopProc" />
          </node>
        </node>
        <node concept="7CXmI" id="1HwAKocoYKW" role="lGtFl">
          <node concept="7OXhh" id="1HwAKocoYKX" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="1HwAKocov$a" role="1SKRRt">
      <node concept="26h6n_" id="1HwAKocovAg" role="1qenE9">
        <property role="TrG5h" value="Invalid4_TypeErrors" />
        <node concept="Xjd7E" id="1HwAKocovAh" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovAj" resolve="ana" />
          <ref role="Xjd7C" node="1HwAKocovAl" resolve="Clerk" />
        </node>
        <node concept="Xjd7E" id="1HwAKocovAi" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovAk" resolve="luis" />
          <ref role="Xjd7C" node="1HwAKocovAm" resolve="Manager" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovAj" role="Xjd74">
          <property role="TrG5h" value="ana" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovAk" role="Xjd74">
          <property role="TrG5h" value="luis" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovAl" role="Xjd77">
          <property role="TrG5h" value="Clerk" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovAm" role="Xjd77">
          <property role="TrG5h" value="Manager" />
        </node>
        <node concept="26h6mF" id="1HwAKocovAn" role="26h6nH">
          <property role="TrG5h" value="Purchase" />
          <property role="26h6nz" value="Boolean data used as a number" />
          <node concept="26h6nT" id="1HwAKocovAo" role="26h6nL">
            <property role="TrG5h" value="Begin" />
          </node>
          <node concept="26h6nR" id="1HwAKocovAp" role="26h6nL">
            <property role="TrG5h" value="Request" />
            <ref role="Xjd7X" node="1HwAKocovAl" resolve="Clerk" />
          </node>
          <node concept="26h6nQ" id="1HwAKocovAq" role="26h6nL">
            <property role="TrG5h" value="Approve" />
            <ref role="Xjd7X" node="1HwAKocovAm" resolve="Manager" />
          </node>
          <node concept="26h6nR" id="1HwAKocovAr" role="26h6nL">
            <property role="TrG5h" value="Pay" />
            <ref role="Xjd7X" node="1HwAKocovAl" resolve="Clerk" />
          </node>
          <node concept="26h6nS" id="1HwAKocovAs" role="26h6nL">
            <property role="TrG5h" value="Done" />
          </node>
          <node concept="Xjd7y" id="1HwAKocovAt" role="Xjd7T">
            <property role="TrG5h" value="approved" />
            <property role="Xjd7w" value="2s0vYoqjaRW/boolean" />
            <property role="Xjd7x" value="yes" />
            <node concept="7CXmI" id="1HwAKocovC3" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocovC4" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovC5" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [static] Type error: 'approved' is boolean but its initial value 'yes' is not true/false" />
                </node>
              </node>
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovAu" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovAv" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovAo" resolve="Begin" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovAw" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovAp" resolve="Request" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovAx" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovAy" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovAp" resolve="Request" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovAz" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovAq" resolve="Approve" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovA$" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovA_" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovAq" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovAA" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovAr" resolve="Pay" />
            </node>
            <node concept="Xjd7I" id="1HwAKocovAB" role="Xjd7O">
              <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
              <property role="Xjd7G" value="5" />
              <ref role="Xjd7H" node="1HwAKocovAt" resolve="approved" />
              <node concept="7CXmI" id="1HwAKocovC9" role="lGtFl">
                <node concept="1TM$A" id="1HwAKocovCa" role="7EUXB">
                  <node concept="1DMPye" id="1HwAKocovCb" role="1DMPz9">
                    <property role="1DMPyf" value="Error: [static] Type error: boolean 'approved' compared with '5' (expected true/false)" />
                  </node>
                </node>
                <node concept="1TM$A" id="1HwAKocovCc" role="7EUXB">
                  <node concept="1DMPye" id="1HwAKocovCd" role="1DMPz9">
                    <property role="1DMPyf" value="Error: [static] Type error: operator '&lt;'/'&gt;' cannot be applied to boolean 'approved'" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="7CXmI" id="1HwAKocovC6" role="lGtFl">
              <node concept="29bkU" id="1HwAKocovC7" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovC8" role="1DMPz9">
                  <property role="1DMPyf" value="Warning: [reasoner] Dead transition: its condition is never true with the declared data values" />
                </node>
              </node>
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovAC" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovAD" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovAq" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovAE" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovAs" resolve="Done" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovAF" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovAG" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovAr" resolve="Pay" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovAH" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovAs" resolve="Done" />
            </node>
          </node>
        </node>
        <node concept="7CXmI" id="1HwAKocp2pc" role="lGtFl">
          <node concept="7OXhh" id="1HwAKocp2pd" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
        <node concept="3xLA65" id="1HwAKocz6Fo" role="lGtFl">
          <property role="TrG5h" value="typeErrorsModel" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="1HwAKocov$b" role="1SKRRt">
      <node concept="26h6n_" id="1HwAKocovAI" role="1qenE9">
        <property role="TrG5h" value="Invalid5_RulesAndRoles" />
        <node concept="Xjd7E" id="1HwAKocovAJ" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovAL" resolve="ana" />
          <ref role="Xjd7C" node="1HwAKocovAN" resolve="Clerk" />
        </node>
        <node concept="Xjd7E" id="1HwAKocovAK" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovAM" resolve="luis" />
          <ref role="Xjd7C" node="1HwAKocovAO" resolve="Manager" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovAL" role="Xjd74">
          <property role="TrG5h" value="ana" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovAM" role="Xjd74">
          <property role="TrG5h" value="luis" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovAN" role="Xjd77">
          <property role="TrG5h" value="Clerk" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovAO" role="Xjd77">
          <property role="TrG5h" value="Manager" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovAP" role="Xjd77">
          <property role="TrG5h" value="Auditor" />
        </node>
        <node concept="26h6mF" id="1HwAKocovAQ" role="26h6nH">
          <property role="TrG5h" value="Purchase" />
          <property role="26h6nz" value="Approval can be skipped; Auditor has no user" />
          <node concept="26h6nT" id="1HwAKocovAR" role="26h6nL">
            <property role="TrG5h" value="Begin" />
          </node>
          <node concept="26h6nR" id="1HwAKocovAS" role="26h6nL">
            <property role="TrG5h" value="Request" />
            <ref role="Xjd7X" node="1HwAKocovAN" resolve="Clerk" />
          </node>
          <node concept="26h6nQ" id="1HwAKocovAT" role="26h6nL">
            <property role="TrG5h" value="Approve" />
            <ref role="Xjd7X" node="1HwAKocovAO" resolve="Manager" />
          </node>
          <node concept="26h6nR" id="1HwAKocovAU" role="26h6nL">
            <property role="TrG5h" value="Pay" />
            <ref role="Xjd7X" node="1HwAKocovAP" resolve="Auditor" />
            <node concept="7CXmI" id="1HwAKocovCe" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocovCf" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovCg" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [static] Role 'Auditor' is responsible for 'Pay' but no user is assigned to it" />
                </node>
              </node>
            </node>
          </node>
          <node concept="26h6nS" id="1HwAKocovAV" role="26h6nL">
            <property role="TrG5h" value="Done" />
          </node>
          <node concept="Xjd7y" id="1HwAKocovAW" role="Xjd7T">
            <property role="TrG5h" value="amount" />
            <property role="Xjd7w" value="2s0vYoqjaRX/number" />
            <property role="Xjd7x" value="500" />
          </node>
          <node concept="Xjd7P" id="1HwAKocovAX" role="Xjd76">
            <property role="TrG5h" value="R1" />
            <ref role="Xjd7N" node="1HwAKocovAS" resolve="Request" />
            <ref role="Xjd7K" node="1HwAKocovAU" resolve="Pay" />
          </node>
          <node concept="Xjd7P" id="1HwAKocovAY" role="Xjd76">
            <property role="TrG5h" value="R2" />
            <ref role="Xjd7N" node="1HwAKocovAT" resolve="Approve" />
            <ref role="Xjd7K" node="1HwAKocovAU" resolve="Pay" />
            <node concept="7CXmI" id="1HwAKocovCh" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocovCi" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovCj" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [reasoner] Rule 'R2' violated: 'Pay' can be reached without passing through 'Approve'" />
                </node>
              </node>
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovAZ" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovB0" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovAR" resolve="Begin" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovB1" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovAS" resolve="Request" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovB2" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovB3" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovAS" resolve="Request" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovB4" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovAT" resolve="Approve" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovB5" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovB6" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovAT" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovB7" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovAU" resolve="Pay" />
            </node>
            <node concept="Xjd7I" id="1HwAKocovB8" role="Xjd7O">
              <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
              <property role="Xjd7G" value="100" />
              <ref role="Xjd7H" node="1HwAKocovAW" resolve="amount" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovB9" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovBa" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovAT" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovBb" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovAV" resolve="Done" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovBc" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovBd" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovAU" resolve="Pay" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovBe" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovAV" resolve="Done" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovBf" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovBg" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovAS" resolve="Request" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovBh" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovAU" resolve="Pay" />
            </node>
          </node>
        </node>
        <node concept="7CXmI" id="1HwAKocp2pe" role="lGtFl">
          <node concept="7OXhh" id="1HwAKocp2pf" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="1HwAKocov$c" role="1SKRRt">
      <node concept="26h6n_" id="1HwAKocovBi" role="1qenE9">
        <property role="TrG5h" value="Invalid6_Structure" />
        <node concept="Xjd7E" id="1HwAKocovBj" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovBk" resolve="ana" />
          <ref role="Xjd7C" node="1HwAKocovBl" resolve="Clerk" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovBk" role="Xjd74">
          <property role="TrG5h" value="ana" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovBl" role="Xjd77">
          <property role="TrG5h" value="Clerk" />
        </node>
        <node concept="26h6mF" id="1HwAKocovBm" role="26h6nH">
          <property role="TrG5h" value="Shipping" />
          <property role="26h6nz" value="Two starts, duplicate name, edge out of the end" />
          <node concept="26h6nT" id="1HwAKocovBn" role="26h6nL">
            <property role="TrG5h" value="Begin" />
          </node>
          <node concept="26h6nT" id="1HwAKocovBo" role="26h6nL">
            <property role="TrG5h" value="Begin2" />
          </node>
          <node concept="26h6nR" id="1HwAKocovBp" role="26h6nL">
            <property role="TrG5h" value="Pack" />
            <ref role="Xjd7X" node="1HwAKocovBl" resolve="Clerk" />
          </node>
          <node concept="26h6nR" id="1HwAKocovBq" role="26h6nL">
            <property role="TrG5h" value="Ship" />
            <ref role="Xjd7X" node="1HwAKocovBl" resolve="Clerk" />
          </node>
          <node concept="26h6nR" id="1HwAKocovBr" role="26h6nL">
            <property role="TrG5h" value="Ship" />
            <ref role="Xjd7X" node="1HwAKocovBl" resolve="Clerk" />
            <node concept="7CXmI" id="1HwAKocovCn" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocovCo" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovCp" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [static] Duplicate activity name 'Ship' in process 'Shipping'" />
                </node>
              </node>
              <node concept="1TM$A" id="1HwAKocovCq" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovCr" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [reasoner] Unreachable activity: no path from the start event to 'Ship'" />
                </node>
              </node>
            </node>
          </node>
          <node concept="26h6nS" id="1HwAKocovBs" role="26h6nL">
            <property role="TrG5h" value="Done" />
            <node concept="7CXmI" id="1HwAKocovCs" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocovCt" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovCu" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [reasoner] Infinite loop: cycle {Done, Ship, Pack} has no exit transition" />
                </node>
              </node>
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovBt" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovBu" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovBn" resolve="Begin" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovBv" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovBp" resolve="Pack" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovBw" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovBx" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovBo" resolve="Begin2" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovBy" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovBp" resolve="Pack" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovBz" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovB$" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovBp" resolve="Pack" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovB_" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovBq" resolve="Ship" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovBA" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovBB" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovBq" resolve="Ship" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovBC" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovBs" resolve="Done" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovBD" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovBE" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovBs" resolve="Done" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovBF" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovBp" resolve="Pack" />
            </node>
            <node concept="7CXmI" id="1HwAKocovCv" role="lGtFl">
              <node concept="1TM$A" id="1HwAKocovCw" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovCx" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [static] Invalid transition: end event 'Done' cannot have outgoing transitions" />
                </node>
              </node>
            </node>
          </node>
          <node concept="7CXmI" id="1HwAKocovCk" role="lGtFl">
            <node concept="1TM$A" id="1HwAKocovCl" role="7EUXB">
              <node concept="1DMPye" id="1HwAKocovCm" role="1DMPz9">
                <property role="1DMPyf" value="Error: [static] Process 'Shipping' must have exactly one start event (found 2)" />
              </node>
            </node>
          </node>
        </node>
        <node concept="7CXmI" id="1HwAKocp2pg" role="lGtFl">
          <node concept="7OXhh" id="1HwAKocp2ph" role="7EUXB">
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="1HwAKocoFR5" role="1SL9yI">
      <property role="TrG5h" value="simulatorDetectsDeadlock" />
      <node concept="3cqZAl" id="1HwAKocoFR7" role="3clF45" />
      <node concept="3clFbS" id="1HwAKocoFR8" role="3clF47">
        <node concept="3vwNmj" id="1HwAKocoFR9" role="3cqZAp">
          <node concept="2OqwBi" id="1HwAKocoJfE" role="3vwVQn">
            <node concept="2OqwBi" id="1HwAKocoJeG" role="2Oq$k0">
              <node concept="2YIFZM" id="1HwAKocoJbQ" role="2Oq$k0">
                <ref role="1Pybhc" to="wxln:2s0vYoqt2Q1" resolve="FlowAnalyzer" />
                <ref role="37wK5l" to="wxln:2s0vYoqt3k6" resolve="simulate" />
                <node concept="3xONca" id="1HwAKocoK9l" role="37wK5m">
                  <ref role="3xOPvv" node="1HwAKocovDB" resolve="deadlockProc" />
                </node>
              </node>
              <node concept="liA8E" id="1HwAKocoJeH" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
              </node>
            </node>
            <node concept="liA8E" id="1HwAKocoJfF" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
              <node concept="Xl_RD" id="1HwAKocoJfG" role="37wK5m">
                <property role="Xl_RC" value="DEADLOCK at 'Pay'" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="1HwAKocoFRa" role="1SL9yI">
      <property role="TrG5h" value="simulatorDetectsInfiniteLoop" />
      <node concept="3cqZAl" id="1HwAKocoFRc" role="3clF45" />
      <node concept="3clFbS" id="1HwAKocoFRd" role="3clF47">
        <node concept="3vwNmj" id="1HwAKocoFRe" role="3cqZAp">
          <node concept="2OqwBi" id="1HwAKocoJEG" role="3vwVQn">
            <node concept="2OqwBi" id="1HwAKocoJDI" role="2Oq$k0">
              <node concept="2YIFZM" id="1HwAKocoJAS" role="2Oq$k0">
                <ref role="1Pybhc" to="wxln:2s0vYoqt2Q1" resolve="FlowAnalyzer" />
                <ref role="37wK5l" to="wxln:2s0vYoqt3k6" resolve="simulate" />
                <node concept="3xONca" id="1HwAKocoK9m" role="37wK5m">
                  <ref role="3xOPvv" node="1HwAKocovDC" resolve="loopProc" />
                </node>
              </node>
              <node concept="liA8E" id="1HwAKocoJDJ" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
              </node>
            </node>
            <node concept="liA8E" id="1HwAKocoJEH" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
              <node concept="Xl_RD" id="1HwAKocoJEI" role="37wK5m">
                <property role="Xl_RC" value="INFINITE LOOP" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="1HwAKocz6Fp" role="1SL9yI">
      <property role="TrG5h" value="jsonNamesUnnamedElements" />
      <node concept="3cqZAl" id="1HwAKocz6Fr" role="3clF45" />
      <node concept="3clFbS" id="1HwAKocz6Fs" role="3clF47">
        <node concept="3vwNmj" id="1HwAKocz6Ft" role="3cqZAp">
          <node concept="2OqwBi" id="1HwAKocz6Gk" role="3vwVQn">
            <node concept="2YIFZM" id="1HwAKocz6FR" role="2Oq$k0">
              <ref role="1Pybhc" to="wxln:2s0vYoqt2Q1" resolve="FlowAnalyzer" />
              <ref role="37wK5l" to="wxln:2s0vYoqt3qX" resolve="toJson" />
              <node concept="3xONca" id="1HwAKocz7EA" role="37wK5m">
                <ref role="3xOPvv" node="1HwAKocz6Fo" resolve="typeErrorsModel" />
              </node>
            </node>
            <node concept="liA8E" id="1HwAKocz6Gl" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
              <node concept="Xl_RD" id="1HwAKocz6Gm" role="37wK5m">
                <property role="Xl_RC" value="\&quot;element\&quot;: \&quot;Approve -&gt; Pay\&quot;" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3vwNmj" id="1HwAKocz6Fu" role="3cqZAp">
          <node concept="2OqwBi" id="1HwAKocz7b1" role="3vwVQn">
            <node concept="2YIFZM" id="1HwAKocz7a$" role="2Oq$k0">
              <ref role="1Pybhc" to="wxln:2s0vYoqt2Q1" resolve="FlowAnalyzer" />
              <ref role="37wK5l" to="wxln:2s0vYoqt3qX" resolve="toJson" />
              <node concept="3xONca" id="1HwAKocz7EB" role="37wK5m">
                <ref role="3xOPvv" node="1HwAKocz6Fo" resolve="typeErrorsModel" />
              </node>
            </node>
            <node concept="liA8E" id="1HwAKocz7b2" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
              <node concept="Xl_RD" id="1HwAKocz7b3" role="37wK5m">
                <property role="Xl_RC" value="\&quot;element\&quot;: \&quot;condition on approved\&quot;" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="1HwAKocovCy">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="ReasonerInferences" />
    <node concept="1qefOq" id="1HwAKocovDv" role="1SKRRt">
      <node concept="26h6n_" id="1HwAKocovCz" role="1qenE9">
        <property role="TrG5h" value="Valid1_PurchaseFlow" />
        <node concept="Xjd7E" id="1HwAKocovC$" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovCA" resolve="ana" />
          <ref role="Xjd7C" node="1HwAKocovCC" resolve="Clerk" />
          <node concept="2rqxmr" id="1HwAKocz7EI" role="lGtFl">
            <ref role="1BTHP0" node="1HwAKocovCA" resolve="ana" />
            <node concept="3KTrbX" id="1HwAKocz7EJ" role="3KTr4d">
              <ref role="3AHY9a" node="1HwAKocovCA" resolve="ana" />
            </node>
            <node concept="3KTrbX" id="1HwAKocz7EK" role="3KTr4d">
              <ref role="3AHY9a" node="1HwAKocovCB" resolve="luis" />
            </node>
          </node>
        </node>
        <node concept="Xjd7E" id="1HwAKocovC_" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovCB" resolve="luis" />
          <ref role="Xjd7C" node="1HwAKocovCD" resolve="Manager" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovCA" role="Xjd74">
          <property role="TrG5h" value="ana" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovCB" role="Xjd74">
          <property role="TrG5h" value="luis" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovCC" role="Xjd77">
          <property role="TrG5h" value="Clerk" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovCD" role="Xjd77">
          <property role="TrG5h" value="Manager" />
        </node>
        <node concept="26h6mF" id="1HwAKocovCE" role="26h6nH">
          <property role="TrG5h" value="Purchase" />
          <property role="26h6nz" value="Approval of purchase orders" />
          <node concept="26h6nT" id="1HwAKocovCF" role="26h6nL">
            <property role="TrG5h" value="Begin" />
          </node>
          <node concept="26h6nR" id="1HwAKocovCG" role="26h6nL">
            <property role="TrG5h" value="Request" />
            <ref role="Xjd7X" node="1HwAKocovCC" resolve="Clerk" />
            <node concept="2rqxmr" id="1HwAKocz7EC" role="lGtFl">
              <node concept="3KTrbX" id="1HwAKocz7ED" role="3KTr4d">
                <ref role="3AHY9a" node="1HwAKocovCC" resolve="Clerk" />
              </node>
              <node concept="3KTrbX" id="1HwAKocz7EE" role="3KTr4d">
                <ref role="3AHY9a" node="1HwAKocovCD" resolve="Manager" />
              </node>
            </node>
          </node>
          <node concept="26h6nQ" id="1HwAKocovCH" role="26h6nL">
            <property role="TrG5h" value="Approve" />
            <ref role="Xjd7X" node="1HwAKocovCD" resolve="Manager" />
            <node concept="2rqxmr" id="1HwAKocz7EF" role="lGtFl">
              <node concept="3KTrbX" id="1HwAKocz7EG" role="3KTr4d">
                <ref role="3AHY9a" node="1HwAKocovCC" resolve="Clerk" />
              </node>
              <node concept="3KTrbX" id="1HwAKocz7EH" role="3KTr4d">
                <ref role="3AHY9a" node="1HwAKocovCD" resolve="Manager" />
              </node>
            </node>
          </node>
          <node concept="26h6nR" id="1HwAKocovCI" role="26h6nL">
            <property role="TrG5h" value="Pay" />
            <ref role="Xjd7X" node="1HwAKocovCC" resolve="Clerk" />
          </node>
          <node concept="26h6nS" id="1HwAKocovCJ" role="26h6nL">
            <property role="TrG5h" value="Done" />
          </node>
          <node concept="Xjd7y" id="1HwAKocovCK" role="Xjd7T">
            <property role="TrG5h" value="amount" />
            <property role="Xjd7w" value="2s0vYoqjaRX/number" />
            <property role="Xjd7x" value="500" />
          </node>
          <node concept="Xjd7P" id="1HwAKocovCL" role="Xjd76">
            <property role="TrG5h" value="R1" />
            <ref role="Xjd7N" node="1HwAKocovCG" resolve="Request" />
            <ref role="Xjd7K" node="1HwAKocovCI" resolve="Pay" />
          </node>
          <node concept="Xjd7D" id="1HwAKocovCM" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovCN" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovCF" resolve="Begin" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovCO" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovCG" resolve="Request" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovCP" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovCQ" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovCG" resolve="Request" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovCR" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovCH" resolve="Approve" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovCS" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovCT" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovCH" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovCU" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovCI" resolve="Pay" />
            </node>
            <node concept="Xjd7I" id="1HwAKocovCV" role="Xjd7O">
              <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
              <property role="Xjd7G" value="100" />
              <ref role="Xjd7H" node="1HwAKocovCK" resolve="amount" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovCW" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovCX" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovCH" resolve="Approve" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovCY" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovCJ" resolve="Done" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovCZ" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovD0" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovCI" resolve="Pay" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovD1" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovCJ" resolve="Done" />
            </node>
          </node>
          <node concept="3xLA65" id="1HwAKocovDy" role="lGtFl">
            <property role="TrG5h" value="purchase" />
          </node>
        </node>
        <node concept="3xLA65" id="1HwAKocovDx" role="lGtFl">
          <property role="TrG5h" value="pm1" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="1HwAKocovDw" role="1SKRRt">
      <node concept="26h6n_" id="1HwAKocovD2" role="1qenE9">
        <property role="TrG5h" value="Valid2_LeaveRequest" />
        <node concept="Xjd7E" id="1HwAKocovD3" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovD5" resolve="carla" />
          <ref role="Xjd7C" node="1HwAKocovD7" resolve="Employee" />
        </node>
        <node concept="Xjd7E" id="1HwAKocovD4" role="Xjd72">
          <ref role="Xjd7F" node="1HwAKocovD6" resolve="diego" />
          <ref role="Xjd7C" node="1HwAKocovD8" resolve="Boss" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovD5" role="Xjd74">
          <property role="TrG5h" value="carla" />
        </node>
        <node concept="Xjd8v" id="1HwAKocovD6" role="Xjd74">
          <property role="TrG5h" value="diego" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovD7" role="Xjd77">
          <property role="TrG5h" value="Employee" />
        </node>
        <node concept="Xjd8h" id="1HwAKocovD8" role="Xjd77">
          <property role="TrG5h" value="Boss" />
        </node>
        <node concept="26h6mF" id="1HwAKocovD9" role="26h6nH">
          <property role="TrG5h" value="Leave" />
          <property role="26h6nz" value="Vacation request with revision loop" />
          <node concept="26h6nT" id="1HwAKocovDa" role="26h6nL">
            <property role="TrG5h" value="Begin" />
          </node>
          <node concept="26h6nR" id="1HwAKocovDb" role="26h6nL">
            <property role="TrG5h" value="Submit" />
            <ref role="Xjd7X" node="1HwAKocovD7" resolve="Employee" />
          </node>
          <node concept="26h6nQ" id="1HwAKocovDc" role="26h6nL">
            <property role="TrG5h" value="Review" />
            <ref role="Xjd7X" node="1HwAKocovD8" resolve="Boss" />
          </node>
          <node concept="26h6nR" id="1HwAKocovDd" role="26h6nL">
            <property role="TrG5h" value="Revise" />
            <ref role="Xjd7X" node="1HwAKocovD7" resolve="Employee" />
            <node concept="7CXmI" id="1HwAKocovD$" role="lGtFl">
              <node concept="29bkU" id="1HwAKocovD_" role="7EUXB">
                <node concept="1DMPye" id="1HwAKocovDA" role="1DMPz9">
                  <property role="1DMPyf" value="Warning: [reasoner] Cycle detected {Revise, Review, Submit} (it has an exit, so it may terminate)" />
                </node>
              </node>
            </node>
          </node>
          <node concept="26h6nS" id="1HwAKocovDe" role="26h6nL">
            <property role="TrG5h" value="Approved" />
          </node>
          <node concept="Xjd7P" id="1HwAKocovDf" role="Xjd76">
            <property role="TrG5h" value="R1" />
            <ref role="Xjd7N" node="1HwAKocovDb" resolve="Submit" />
            <ref role="Xjd7K" node="1HwAKocovDe" resolve="Approved" />
          </node>
          <node concept="Xjd7D" id="1HwAKocovDg" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovDh" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovDa" resolve="Begin" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovDi" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovDb" resolve="Submit" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovDj" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovDk" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovDb" resolve="Submit" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovDl" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovDc" resolve="Review" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovDm" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovDn" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovDc" resolve="Review" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovDo" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovDe" resolve="Approved" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovDp" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovDq" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovDc" resolve="Review" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovDr" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovDd" resolve="Revise" />
            </node>
          </node>
          <node concept="Xjd7D" id="1HwAKocovDs" role="Xjd7S">
            <node concept="Xjgf7" id="1HwAKocovDt" role="Xjgfb">
              <ref role="Xjgf4" node="1HwAKocovDd" resolve="Revise" />
            </node>
            <node concept="Xjgf7" id="1HwAKocovDu" role="Xjgf8">
              <ref role="Xjgf4" node="1HwAKocovDb" resolve="Submit" />
            </node>
          </node>
          <node concept="3xLA65" id="1HwAKocovDz" role="lGtFl">
            <property role="TrG5h" value="leave" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="1HwAKocoFQH" role="1SL9yI">
      <property role="TrG5h" value="reachableActivitiesAreInferred" />
      <node concept="3cqZAl" id="1HwAKocoFQJ" role="3clF45" />
      <node concept="3clFbS" id="1HwAKocoFQK" role="3clF47">
        <node concept="3vwNmj" id="1HwAKocoFQL" role="3cqZAp">
          <node concept="2OqwBi" id="1HwAKocoH4T" role="3vwVQn">
            <node concept="2YIFZM" id="1HwAKocoFRB" role="2Oq$k0">
              <ref role="1Pybhc" to="wxln:2s0vYoqt2Q1" resolve="FlowAnalyzer" />
              <ref role="37wK5l" to="wxln:2s0vYoqt3qX" resolve="toJson" />
              <node concept="3xONca" id="1HwAKocoK9n" role="37wK5m">
                <ref role="3xOPvv" node="1HwAKocovDx" resolve="pm1" />
              </node>
            </node>
            <node concept="liA8E" id="1HwAKocoH4U" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
              <node concept="Xl_RD" id="1HwAKocoH4V" role="37wK5m">
                <property role="Xl_RC" value="\&quot;reachable\&quot;: [\&quot;Begin\&quot;, \&quot;Request\&quot;, \&quot;Approve\&quot;, \&quot;Pay\&quot;, \&quot;Done\&quot;]" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="1HwAKocoFQM" role="1SL9yI">
      <property role="TrG5h" value="validProcessHasNoFindings" />
      <node concept="3cqZAl" id="1HwAKocoFQO" role="3clF45" />
      <node concept="3clFbS" id="1HwAKocoFQP" role="3clF47">
        <node concept="3vlDli" id="1HwAKocoFQQ" role="3cqZAp">
          <node concept="3cmrfG" id="1HwAKocoFQR" role="3tpDZB">
            <property role="3cmrfH" value="0" />
          </node>
          <node concept="2OqwBi" id="1HwAKocoHqB" role="3tpDZA">
            <node concept="2YIFZM" id="1HwAKocoHqe" role="2Oq$k0">
              <ref role="1Pybhc" to="wxln:2s0vYoqt2Q1" resolve="FlowAnalyzer" />
              <ref role="37wK5l" to="wxln:2s0vYoqt3iR" resolve="checkAll" />
              <node concept="3xONca" id="1HwAKocoK9o" role="37wK5m">
                <ref role="3xOPvv" node="1HwAKocovDy" resolve="purchase" />
              </node>
            </node>
            <node concept="liA8E" id="1HwAKocoHqC" role="2OqNvi">
              <ref role="37wK5l" to="wxln:2s0vYoqt2QW" resolve="size" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="1HwAKocovDD" role="1SL9yI">
      <property role="TrG5h" value="simulationFollowsEnabledTransitions" />
      <node concept="3cqZAl" id="1HwAKocovDF" role="3clF45" />
      <node concept="3clFbS" id="1HwAKocovDG" role="3clF47">
        <node concept="3vlDli" id="1HwAKocovDH" role="3cqZAp">
          <node concept="Xl_RD" id="1HwAKocovDI" role="3tpDZB">
            <property role="Xl_RC" value="[step 0: StartEvent Begin, step 1: Task Request, step 2: Decision Approve, step 3: Task Pay, step 4: EndEvent Done, FINISHED in end event 'Done']" />
          </node>
          <node concept="2OqwBi" id="1HwAKocoFzn" role="3tpDZA">
            <node concept="2YIFZM" id="1HwAKocozfu" role="2Oq$k0">
              <ref role="1Pybhc" to="wxln:2s0vYoqt2Q1" resolve="FlowAnalyzer" />
              <ref role="37wK5l" to="wxln:2s0vYoqt3k6" resolve="simulate" />
              <node concept="3xONca" id="1HwAKocoFIb" role="37wK5m">
                <ref role="3xOPvv" node="1HwAKocovDy" resolve="purchase" />
              </node>
            </node>
            <node concept="liA8E" id="1HwAKocoFzo" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="1HwAKocoFQS" role="1SL9yI">
      <property role="TrG5h" value="tarjanFindsCycleWithExit" />
      <node concept="3cqZAl" id="1HwAKocoFQU" role="3clF45" />
      <node concept="3clFbS" id="1HwAKocoFQV" role="3clF47">
        <node concept="3vlDli" id="1HwAKocoFQW" role="3cqZAp">
          <node concept="3cmrfG" id="1HwAKocoFQX" role="3tpDZB">
            <property role="3cmrfH" value="1" />
          </node>
          <node concept="2OqwBi" id="1HwAKocoHLx" role="3tpDZA">
            <node concept="2YIFZM" id="1HwAKocoHL8" role="2Oq$k0">
              <ref role="1Pybhc" to="wxln:2s0vYoqt2Q1" resolve="FlowAnalyzer" />
              <ref role="37wK5l" to="wxln:2s0vYoqt3dQ" resolve="reason" />
              <node concept="3xONca" id="1HwAKocoK9p" role="37wK5m">
                <ref role="3xOPvv" node="1HwAKocovDz" resolve="leave" />
              </node>
            </node>
            <node concept="liA8E" id="1HwAKocoHLy" role="2OqNvi">
              <ref role="37wK5l" to="wxln:2s0vYoqt2QW" resolve="size" />
            </node>
          </node>
        </node>
        <node concept="3vlDli" id="1HwAKocoFQY" role="3cqZAp">
          <node concept="Xl_RD" id="1HwAKocoFQZ" role="3tpDZB">
            <property role="Xl_RC" value="Cycle detected {Revise, Review, Submit} (it has an exit, so it may terminate)" />
          </node>
          <node concept="2OqwBi" id="1HwAKocoI9H" role="3tpDZA">
            <node concept="2YIFZM" id="1HwAKocoI9k" role="2Oq$k0">
              <ref role="1Pybhc" to="wxln:2s0vYoqt2Q1" resolve="FlowAnalyzer" />
              <ref role="37wK5l" to="wxln:2s0vYoqt3dQ" resolve="reason" />
              <node concept="3xONca" id="1HwAKocoK9q" role="37wK5m">
                <ref role="3xOPvv" node="1HwAKocovDz" resolve="leave" />
              </node>
            </node>
            <node concept="liA8E" id="1HwAKocoI9I" role="2OqNvi">
              <ref role="37wK5l" to="wxln:2s0vYoqt2Rb" resolve="message" />
              <node concept="3cmrfG" id="1HwAKocoI9J" role="37wK5m">
                <property role="3cmrfH" value="0" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="1HwAKocoFR0" role="1SL9yI">
      <property role="TrG5h" value="loopWithExitStillFinishes" />
      <node concept="3cqZAl" id="1HwAKocoFR2" role="3clF45" />
      <node concept="3clFbS" id="1HwAKocoFR3" role="3clF47">
        <node concept="3vwNmj" id="1HwAKocoFR4" role="3cqZAp">
          <node concept="2OqwBi" id="1HwAKocoIB3" role="3vwVQn">
            <node concept="2OqwBi" id="1HwAKocoIA5" role="2Oq$k0">
              <node concept="2YIFZM" id="1HwAKocoIzf" role="2Oq$k0">
                <ref role="1Pybhc" to="wxln:2s0vYoqt2Q1" resolve="FlowAnalyzer" />
                <ref role="37wK5l" to="wxln:2s0vYoqt3k6" resolve="simulate" />
                <node concept="3xONca" id="1HwAKocoK9r" role="37wK5m">
                  <ref role="3xOPvv" node="1HwAKocovDz" resolve="leave" />
                </node>
              </node>
              <node concept="liA8E" id="1HwAKocoIA6" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
              </node>
            </node>
            <node concept="liA8E" id="1HwAKocoIB4" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
              <node concept="Xl_RD" id="1HwAKocoIB5" role="37wK5m">
                <property role="Xl_RC" value="FINISHED in end event 'Approved'" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

