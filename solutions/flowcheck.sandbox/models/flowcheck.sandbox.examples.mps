<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:5c8d6a5c-65ad-4bb1-87dc-0753f4662be9(flowcheck.sandbox.examples)">
  <persistence version="9" />
  <languages>
    <use id="acaeb276-1045-471f-8dfc-11c39bbe7ec6" name="flowcheck" version="0" />
  </languages>
  <imports />
  <registry>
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
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="26h6n_" id="2s0vYoqpNc1">
    <property role="TrG5h" value="PurchaseFlow" />
    <node concept="Xjd7E" id="2s0vYoqpNce" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqpNcc" resolve="ana" />
      <ref role="Xjd7C" node="2s0vYoqpNca" resolve="Clerk" />
    </node>
    <node concept="Xjd7E" id="2s0vYoqpNcf" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqpNcd" resolve="luis" />
      <ref role="Xjd7C" node="2s0vYoqpNcb" resolve="Manager" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqpNcc" role="Xjd74">
      <property role="TrG5h" value="ana" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqpNcd" role="Xjd74">
      <property role="TrG5h" value="luis" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqpNca" role="Xjd77">
      <property role="TrG5h" value="Clerk" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqpNcb" role="Xjd77">
      <property role="TrG5h" value="Manager" />
    </node>
    <node concept="26h6mF" id="2s0vYoqpNc2" role="26h6nH">
      <property role="TrG5h" value="Purchase" />
      <property role="26h6nz" value="Approval of purchase orders" />
      <node concept="26h6nT" id="2s0vYoqpNc6" role="26h6nL">
        <property role="TrG5h" value="Begin" />
      </node>
      <node concept="26h6nR" id="2s0vYoqpNch" role="26h6nL">
        <property role="TrG5h" value="Request" />
        <ref role="Xjd7X" node="2s0vYoqpNca" resolve="Clerk" />
      </node>
      <node concept="26h6nQ" id="2s0vYoqpNck" role="26h6nL">
        <property role="TrG5h" value="Approve" />
        <ref role="Xjd7X" node="2s0vYoqpNcb" resolve="Manager" />
      </node>
      <node concept="26h6nR" id="2s0vYoqpNcn" role="26h6nL">
        <property role="TrG5h" value="Pay" />
        <ref role="Xjd7X" node="2s0vYoqpNca" resolve="Clerk" />
      </node>
      <node concept="26h6nS" id="2s0vYoqpNc8" role="26h6nL">
        <property role="TrG5h" value="Done" />
      </node>
      <node concept="Xjd7y" id="2s0vYoqpNcp" role="Xjd7T">
        <property role="TrG5h" value=" amount" />
        <property role="Xjd7w" value="2s0vYoqjaRX/number" />
        <property role="Xjd7x" value="500" />
      </node>
      <node concept="Xjd7P" id="2s0vYoqpNcs" role="Xjd76">
        <property role="TrG5h" value="R1" />
        <ref role="Xjd7N" node="2s0vYoqpNch" resolve="Request" />
        <ref role="Xjd7K" node="2s0vYoqpNcn" resolve="Pay" />
      </node>
      <node concept="Xjd7D" id="2s0vYoqqQqt" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqqQqu" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqpNc6" resolve="Begin" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqqQqv" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqpNch" resolve="Request" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqqQqx" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqqQqy" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqpNch" resolve="Request" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqqQqz" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqpNck" resolve="Approve" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqqQq$" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqqQq_" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqpNck" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqqQqA" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqpNcn" resolve="Pay" />
        </node>
        <node concept="Xjd7I" id="2s0vYoqqQqB" role="Xjd7O">
          <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
          <property role="Xjd7G" value="500" />
          <ref role="Xjd7H" node="2s0vYoqpNcp" resolve=" amount" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqqQqC" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqqQqD" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqpNck" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqqQqE" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqpNc8" resolve="Done" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqqQqF" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqqQqG" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqpNcn" resolve="Pay" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqqQqH" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqpNc8" resolve="Done" />
        </node>
      </node>
    </node>
  </node>
</model>

