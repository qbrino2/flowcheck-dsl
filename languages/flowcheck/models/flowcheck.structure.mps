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
      <concept id="1169125787135" name="jetbrains.mps.lang.structure.structure.AbstractConceptDeclaration" flags="ig" index="PkWjJ">
        <property id="6714410169261853888" name="conceptId" index="EcuMT" />
        <child id="1071489727083" name="linkDeclaration" index="1TKVEi" />
        <child id="1071489727084" name="propertyDeclaration" index="1TKVEl" />
      </concept>
      <concept id="1071489090640" name="jetbrains.mps.lang.structure.structure.ConceptDeclaration" flags="ig" index="1TIwiD">
        <reference id="1071489389519" name="extends" index="1TJDcQ" />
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
    <node concept="1TJgyi" id="7J5FS7XwsDx" role="1TKVEl">
      <property role="IQ2nx" value="8918727609915918945" />
      <property role="TrG5h" value="name" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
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
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsD$">
    <property role="EcuMT" value="8918727609915918948" />
    <property role="TrG5h" value="ProcessModel" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="7J5FS7XwsDG" role="1TKVEi">
      <property role="IQ2ns" value="8918727609915918956" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20kJfa" value="processes" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="7J5FS7XwsCE" resolve="Process" />
    </node>
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsDI">
    <property role="EcuMT" value="8918727609915918958" />
    <property role="TrG5h" value="Activity" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="7J5FS7XwsDM" role="1TKVEl">
      <property role="IQ2nx" value="8918727609915918962" />
      <property role="TrG5h" value="name" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
    <node concept="1TJgyi" id="7J5FS7XwsDN" role="1TKVEl">
      <property role="IQ2nx" value="8918727609915918963" />
      <property role="TrG5h" value="description" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsDQ">
    <property role="EcuMT" value="8918727609915918966" />
    <property role="TrG5h" value="Task" />
    <ref role="1TJDcQ" node="7J5FS7XwsDI" resolve="Activity" />
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsDR">
    <property role="EcuMT" value="8918727609915918967" />
    <property role="TrG5h" value="Decision" />
    <ref role="1TJDcQ" node="7J5FS7XwsDI" resolve="Activity" />
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsDS">
    <property role="EcuMT" value="8918727609915918968" />
    <property role="TrG5h" value="StartEvent" />
    <ref role="1TJDcQ" node="7J5FS7XwsDI" resolve="Activity" />
  </node>
  <node concept="1TIwiD" id="7J5FS7XwsDT">
    <property role="EcuMT" value="8918727609915918969" />
    <property role="TrG5h" value="EndEvent" />
    <ref role="1TJDcQ" node="7J5FS7XwsDI" resolve="Activity" />
  </node>
</model>

