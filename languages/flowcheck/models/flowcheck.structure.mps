<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:996d7ffb-72e6-400d-bbfb-3df6e61a1d75(flowcheck.structure)">
  <persistence version="9" />
  <languages>
    <devkit ref="78434eb8-b0e5-444b-850d-e7c4ad2da9ab(jetbrains.mps.devkit.aspect.structure)" />
  </languages>
  <imports>
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" implicit="true" />
  </imports>
  <registry>
    <language id="c72da2b9-7cce-4447-8389-f407dc1158b7" name="jetbrains.mps.lang.structure">
      <concept id="3348158742936976480" name="jetbrains.mps.lang.structure.structure.EnumerationMemberDeclaration" flags="ng" index="25R33">
        <property id="1421157252384165432" name="memberId" index="3tVfz5" />
        <property id="672037151186491528" name="presentation" index="1L1pqM" />
      </concept>
      <concept id="3348158742936976479" name="jetbrains.mps.lang.structure.structure.EnumerationDeclaration" flags="ng" index="25R3W">
        <child id="3348158742936976577" name="members" index="25R1y" />
      </concept>
      <concept id="1082978164218" name="jetbrains.mps.lang.structure.structure.DataTypeDeclaration" flags="ng" index="AxPO6">
        <property id="7791109065626895363" name="datatypeId" index="3F6X1D" />
      </concept>
      <concept id="1169125787135" name="jetbrains.mps.lang.structure.structure.AbstractConceptDeclaration" flags="ig" index="PkWjJ">
        <property id="6714410169261853888" name="conceptId" index="EcuMT" />
        <property id="4628067390765956802" name="abstract" index="R5$K7" />
        <property id="5092175715804935370" name="conceptAlias" index="34LRSv" />
        <child id="1071489727083" name="linkDeclaration" index="1TKVEi" />
        <child id="1071489727084" name="propertyDeclaration" index="1TKVEl" />
      </concept>
      <concept id="1169125989551" name="jetbrains.mps.lang.structure.structure.InterfaceConceptDeclaration" flags="ig" index="PlHQZ" />
      <concept id="1169127622168" name="jetbrains.mps.lang.structure.structure.InterfaceConceptReference" flags="ig" index="PrWs8">
        <reference id="1169127628841" name="intfc" index="PrY4T" />
      </concept>
      <concept id="1071489090640" name="jetbrains.mps.lang.structure.structure.ConceptDeclaration" flags="ig" index="1TIwiD">
        <property id="1096454100552" name="rootable" index="19KtqR" />
        <reference id="1071489389519" name="extends" index="1TJDcQ" />
        <child id="1169129564478" name="implements" index="PzmwI" />
      </concept>
      <concept id="1071489288299" name="jetbrains.mps.lang.structure.structure.PropertyDeclaration" flags="ig" index="1TJgyi">
        <property id="241647608299431129" name="propertyId" index="IQ2nx" />
        <reference id="1082985295845" name="dataType" index="AX2Wp" />
      </concept>
      <concept id="1071489288298" name="jetbrains.mps.lang.structure.structure.LinkDeclaration" flags="ig" index="1TJgyj">
        <property id="1071599776563" name="role" index="20kJfa" />
        <property id="1071599893252" name="sourceCardinality" index="20lbJX" />
        <property id="1071599937831" name="metaClass" index="20lmBu" />
        <property id="241647608299431140" name="linkId" index="IQ2ns" />
        <reference id="1071599976176" name="target" index="20lvS9" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="1TIwiD" id="7J5FS7XwsCE">
    <property role="EcuMT" value="8918727609915918890" />
    <property role="TrG5h" value="Process" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="7J5FS7XwsDy" role="1TKVEl">
      <property role="IQ2nx" value="8918727609915918946" />
      <property role="TrG5h" value="description" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
    <node concept="1TJgyj" id="7J5FS7XwsDK" role="1TKVEi">
      <property role="IQ2ns" value="8918727609915918960" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="activities" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="7J5FS7XwsDI" resolve="Activity" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjaSu" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628062" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="transitions" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="2s0vYoqjaSf" resolve="Transition" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjaSv" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628063" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="dataObjects" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="2s0vYoqjaS4" resolve="DataObject" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjaSw" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628064" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="rules" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="2s0vYoqjaSj" resolve="Rule" />
    </node>
    <node concept="PrWs8" id="2s0vYoqjaRO" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsD$">
    <property role="EcuMT" value="8918727609915918948" />
    <property role="TrG5h" value="ProcessModel" />
    <property role="19KtqR" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="7J5FS7XwsDG" role="1TKVEi">
      <property role="IQ2ns" value="8918727609915918956" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="processes" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="7J5FS7XwsCE" resolve="Process" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjaSx" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628065" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="roles" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="2s0vYoqjaRR" resolve="Role" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjaSy" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628066" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="users" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="2s0vYoqjaRT" resolve="User" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjaS$" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628068" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="assignments" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="2s0vYoqjaSc" resolve="Assignment" />
    </node>
    <node concept="PrWs8" id="2s0vYoqjaRN" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsDI">
    <property role="EcuMT" value="8918727609915918958" />
    <property role="TrG5h" value="Activity" />
    <property role="R5$K7" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="7J5FS7XwsDN" role="1TKVEl">
      <property role="IQ2nx" value="8918727609915918963" />
      <property role="TrG5h" value="description" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
    <node concept="PrWs8" id="2s0vYoqjaRP" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsDQ">
    <property role="EcuMT" value="8918727609915918966" />
    <property role="TrG5h" value="Task" />
    <property role="34LRSv" value="task" />
    <ref role="1TJDcQ" node="7J5FS7XwsDI" resolve="Activity" />
    <node concept="PrWs8" id="2s0vYoqjaSs" role="PzmwI">
      <ref role="PrY4T" node="2s0vYoqjaSq" resolve="IHasResponsible" />
    </node>
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsDR">
    <property role="EcuMT" value="8918727609915918967" />
    <property role="TrG5h" value="Decision" />
    <property role="34LRSv" value="decision" />
    <ref role="1TJDcQ" node="7J5FS7XwsDI" resolve="Activity" />
    <node concept="PrWs8" id="2s0vYoqjaSt" role="PzmwI">
      <ref role="PrY4T" node="2s0vYoqjaSq" resolve="IHasResponsible" />
    </node>
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsDS">
    <property role="EcuMT" value="8918727609915918968" />
    <property role="TrG5h" value="StartEvent" />
    <property role="34LRSv" value="start" />
    <ref role="1TJDcQ" node="7J5FS7XwsDI" resolve="Activity" />
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsDT">
    <property role="EcuMT" value="8918727609915918969" />
    <property role="TrG5h" value="EndEvent" />
    <property role="34LRSv" value="end" />
    <ref role="1TJDcQ" node="7J5FS7XwsDI" resolve="Activity" />
  </node>
  <node concept="1TIwiD" id="2s0vYoqjaRR">
    <property role="EcuMT" value="2810386793739628023" />
    <property role="TrG5h" value="Role" />
    <property role="34LRSv" value="role" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="2s0vYoqjaRS" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="2s0vYoqjaRT">
    <property role="EcuMT" value="2810386793739628025" />
    <property role="TrG5h" value="User" />
    <property role="34LRSv" value="user" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="2s0vYoqjaRU" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="25R3W" id="2s0vYoqjaRV">
    <property role="3F6X1D" value="2810386793739628027" />
    <property role="TrG5h" value="DataType" />
    <node concept="25R33" id="2s0vYoqjaRW" role="25R1y">
      <property role="3tVfz5" value="2810386793739628028" />
      <property role="TrG5h" value="boolean" />
      <property role="1L1pqM" value="boolean" />
    </node>
    <node concept="25R33" id="2s0vYoqjaRX" role="25R1y">
      <property role="3tVfz5" value="2810386793739628029" />
      <property role="TrG5h" value="number" />
      <property role="1L1pqM" value="number" />
    </node>
    <node concept="25R33" id="2s0vYoqjaRY" role="25R1y">
      <property role="3tVfz5" value="2810386793739628030" />
      <property role="TrG5h" value="text" />
      <property role="1L1pqM" value="text" />
    </node>
  </node>
  <node concept="25R3W" id="2s0vYoqjaRZ">
    <property role="3F6X1D" value="2810386793739628031" />
    <property role="TrG5h" value="ComparisonOperator" />
    <node concept="25R33" id="2s0vYoqjaS0" role="25R1y">
      <property role="3tVfz5" value="2810386793739628032" />
      <property role="TrG5h" value="eq" />
      <property role="1L1pqM" value="==" />
    </node>
    <node concept="25R33" id="2s0vYoqjaS1" role="25R1y">
      <property role="3tVfz5" value="2810386793739628033" />
      <property role="TrG5h" value="neq" />
      <property role="1L1pqM" value="!=" />
    </node>
    <node concept="25R33" id="2s0vYoqjaS2" role="25R1y">
      <property role="3tVfz5" value="2810386793739628034" />
      <property role="TrG5h" value="lt" />
      <property role="1L1pqM" value="&lt;" />
    </node>
    <node concept="25R33" id="2s0vYoqjaS3" role="25R1y">
      <property role="3tVfz5" value="2810386793739628035" />
      <property role="TrG5h" value="gt" />
      <property role="1L1pqM" value="&gt;" />
    </node>
  </node>
  <node concept="1TIwiD" id="2s0vYoqjaS4">
    <property role="EcuMT" value="2810386793739628036" />
    <property role="TrG5h" value="DataObject" />
    <property role="34LRSv" value="data" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="2s0vYoqjaS5" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
    <node concept="1TJgyi" id="2s0vYoqjaS6" role="1TKVEl">
      <property role="IQ2nx" value="2810386793739628038" />
      <property role="TrG5h" value="type" />
      <ref role="AX2Wp" node="2s0vYoqjaRV" resolve="DataType" />
    </node>
    <node concept="1TJgyi" id="2s0vYoqjaS7" role="1TKVEl">
      <property role="IQ2nx" value="2810386793739628039" />
      <property role="TrG5h" value="initialValue" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
  </node>
  <node concept="1TIwiD" id="2s0vYoqjaS8">
    <property role="EcuMT" value="2810386793739628040" />
    <property role="TrG5h" value="Condition" />
    <property role="34LRSv" value="when" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="2s0vYoqjaS9" role="1TKVEl">
      <property role="IQ2nx" value="2810386793739628041" />
      <property role="TrG5h" value="operator" />
      <ref role="AX2Wp" node="2s0vYoqjaRZ" resolve="ComparisonOperator" />
    </node>
    <node concept="1TJgyi" id="2s0vYoqjaSa" role="1TKVEl">
      <property role="IQ2nx" value="2810386793739628042" />
      <property role="TrG5h" value="value" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjaSb" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628043" />
      <property role="20kJfa" value="variable" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="2s0vYoqjaS4" resolve="DataObject" />
    </node>
  </node>
  <node concept="1TIwiD" id="2s0vYoqjaSc">
    <property role="EcuMT" value="2810386793739628044" />
    <property role="TrG5h" value="Assignment" />
    <property role="34LRSv" value="assign" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="2s0vYoqjaSd" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628045" />
      <property role="20kJfa" value="user" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="2s0vYoqjaRT" resolve="User" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjaSe" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628046" />
      <property role="20kJfa" value="role" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="2s0vYoqjaRR" resolve="Role" />
    </node>
  </node>
  <node concept="1TIwiD" id="2s0vYoqjaSf">
    <property role="EcuMT" value="2810386793739628047" />
    <property role="TrG5h" value="Transition" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="2s0vYoqjaSi" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628050" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="condition" />
      <ref role="20lvS9" node="2s0vYoqjaS8" resolve="Condition" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjnKH" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739680813" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="source" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="2s0vYoqjnKx" resolve="ActivityRef" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjnKI" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739680814" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="2s0vYoqjnKx" resolve="ActivityRef" />
    </node>
  </node>
  <node concept="1TIwiD" id="2s0vYoqjaSj">
    <property role="EcuMT" value="2810386793739628051" />
    <property role="TrG5h" value="Rule" />
    <property role="34LRSv" value="rule" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="2s0vYoqjaSk" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjaSl" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628053" />
      <property role="20kJfa" value="before" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="7J5FS7XwsDI" resolve="Activity" />
    </node>
    <node concept="1TJgyj" id="2s0vYoqjaSm" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628054" />
      <property role="20kJfa" value="after" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="7J5FS7XwsDI" resolve="Activity" />
    </node>
  </node>
  <node concept="PlHQZ" id="2s0vYoqjaSq">
    <property role="EcuMT" value="2810386793739628058" />
    <property role="TrG5h" value="IHasResponsible" />
    <node concept="1TJgyj" id="2s0vYoqjaSr" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739628059" />
      <property role="20kJfa" value="responsible" />
      <ref role="20lvS9" node="2s0vYoqjaRR" resolve="Role" />
    </node>
  </node>
  <node concept="1TIwiD" id="2s0vYoqjnKx">
    <property role="EcuMT" value="2810386793739680801" />
    <property role="TrG5h" value="ActivityRef" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="2s0vYoqjnKy" role="1TKVEi">
      <property role="IQ2ns" value="2810386793739680802" />
      <property role="20kJfa" value="activity" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="7J5FS7XwsDI" resolve="Activity" />
    </node>
  </node>
</model>

