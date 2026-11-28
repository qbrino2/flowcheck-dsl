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
    <property role="TrG5h" value="Valid1_PurchaseFlow" />
    <node concept="Xjd7E" id="2s0vYoqw005" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw003" resolve="ana" />
      <ref role="Xjd7C" node="2s0vYoqw001" resolve="Clerk" />
    </node>
    <node concept="Xjd7E" id="2s0vYoqw006" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw004" resolve="luis" />
      <ref role="Xjd7C" node="2s0vYoqw002" resolve="Manager" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw003" role="Xjd74">
      <property role="TrG5h" value="ana" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw004" role="Xjd74">
      <property role="TrG5h" value="luis" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw001" role="Xjd77">
      <property role="TrG5h" value="Clerk" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw002" role="Xjd77">
      <property role="TrG5h" value="Manager" />
    </node>
    <node concept="26h6mF" id="2s0vYoqw007" role="26h6nH">
      <property role="TrG5h" value="Purchase" />
      <property role="26h6nz" value="Approval of purchase orders" />
      <node concept="26h6nT" id="2s0vYoqw008" role="26h6nL">
        <property role="TrG5h" value="Begin" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw009" role="26h6nL">
        <property role="TrG5h" value="Request" />
        <ref role="Xjd7X" node="2s0vYoqw001" resolve="Clerk" />
      </node>
      <node concept="26h6nQ" id="2s0vYoqw00a" role="26h6nL">
        <property role="TrG5h" value="Approve" />
        <ref role="Xjd7X" node="2s0vYoqw002" resolve="Manager" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw00b" role="26h6nL">
        <property role="TrG5h" value="Pay" />
        <ref role="Xjd7X" node="2s0vYoqw001" resolve="Clerk" />
      </node>
      <node concept="26h6nS" id="2s0vYoqw00c" role="26h6nL">
        <property role="TrG5h" value="Done" />
      </node>
      <node concept="Xjd7y" id="2s0vYoqw00d" role="Xjd7T">
        <property role="TrG5h" value="amount" />
        <property role="Xjd7w" value="2s0vYoqjaRX/number" />
        <property role="Xjd7x" value="500" />
      </node>
      <node concept="Xjd7P" id="2s0vYoqw00e" role="Xjd76">
        <property role="TrG5h" value="R1" />
        <ref role="Xjd7N" node="2s0vYoqw009" resolve="Request" />
        <ref role="Xjd7K" node="2s0vYoqw00b" resolve="Pay" />
      </node>
      <node concept="Xjd7D" id="2s0vYoqw00f" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw00g" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw008" resolve="Begin" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw00h" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw009" resolve="Request" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw00i" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw00j" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw009" resolve="Request" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw00k" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw00a" resolve="Approve" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw00l" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw00m" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw00a" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw00n" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw00b" resolve="Pay" />
        </node>
        <node concept="Xjd7I" id="2s0vYoqw00o" role="Xjd7O">
          <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
          <property role="Xjd7G" value="100" />
          <ref role="Xjd7H" node="2s0vYoqw00d" resolve="amount" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw00p" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw00q" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw00a" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw00r" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw00c" resolve="Done" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw00s" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw00t" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw00b" resolve="Pay" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw00u" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw00c" resolve="Done" />
        </node>
      </node>
    </node>
  </node>
  <node concept="26h6n_" id="2s0vYoqw00v">
    <property role="TrG5h" value="Valid2_LeaveRequest" />
    <node concept="Xjd7E" id="2s0vYoqw00A" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw00y" resolve="carla" />
      <ref role="Xjd7C" node="2s0vYoqw00w" resolve="Employee" />
    </node>
    <node concept="Xjd7E" id="2s0vYoqw00B" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw00z" resolve="diego" />
      <ref role="Xjd7C" node="2s0vYoqw00x" resolve="Boss" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw00y" role="Xjd74">
      <property role="TrG5h" value="carla" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw00z" role="Xjd74">
      <property role="TrG5h" value="diego" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw00w" role="Xjd77">
      <property role="TrG5h" value="Employee" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw00x" role="Xjd77">
      <property role="TrG5h" value="Boss" />
    </node>
    <node concept="26h6mF" id="2s0vYoqw00C" role="26h6nH">
      <property role="TrG5h" value="Leave" />
      <property role="26h6nz" value="Vacation request with revision loop" />
      <node concept="26h6nT" id="2s0vYoqw00D" role="26h6nL">
        <property role="TrG5h" value="Begin" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw00E" role="26h6nL">
        <property role="TrG5h" value="Submit" />
        <ref role="Xjd7X" node="2s0vYoqw00w" resolve="Employee" />
      </node>
      <node concept="26h6nQ" id="2s0vYoqw00F" role="26h6nL">
        <property role="TrG5h" value="Review" />
        <ref role="Xjd7X" node="2s0vYoqw00x" resolve="Boss" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw00G" role="26h6nL">
        <property role="TrG5h" value="Revise" />
        <ref role="Xjd7X" node="2s0vYoqw00w" resolve="Employee" />
      </node>
      <node concept="26h6nS" id="2s0vYoqw00H" role="26h6nL">
        <property role="TrG5h" value="Approved" />
      </node>
      <node concept="Xjd7P" id="2s0vYoqw00I" role="Xjd76">
        <property role="TrG5h" value="R1" />
        <ref role="Xjd7N" node="2s0vYoqw00E" resolve="Submit" />
        <ref role="Xjd7K" node="2s0vYoqw00H" resolve="Approved" />
      </node>
      <node concept="Xjd7D" id="2s0vYoqw00J" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw00K" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw00D" resolve="Begin" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw00L" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw00E" resolve="Submit" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw00M" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw00N" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw00E" resolve="Submit" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw00O" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw00F" resolve="Review" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw00P" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw00Q" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw00F" resolve="Review" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw00R" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw00H" resolve="Approved" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw00S" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw00T" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw00F" resolve="Review" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw00U" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw00G" resolve="Revise" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw00V" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw00W" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw00G" resolve="Revise" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw00X" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw00E" resolve="Submit" />
        </node>
      </node>
    </node>
  </node>
  <node concept="26h6n_" id="2s0vYoqw00Y">
    <property role="TrG5h" value="Valid3_Onboarding" />
    <node concept="Xjd7E" id="2s0vYoqw011" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw00_" resolve="sofia" />
      <ref role="Xjd7C" node="2s0vYoqw00Z" resolve="ITAdmin" />
    </node>
    <node concept="Xjd7E" id="2s0vYoqw012" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw010" resolve="mateo" />
      <ref role="Xjd7C" node="2s0vYoqw00$" resolve="Mentor" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw00_" role="Xjd74">
      <property role="TrG5h" value="sofia" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw010" role="Xjd74">
      <property role="TrG5h" value="mateo" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw00Z" role="Xjd77">
      <property role="TrG5h" value="ITAdmin" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw00$" role="Xjd77">
      <property role="TrG5h" value="Mentor" />
    </node>
    <node concept="26h6mF" id="2s0vYoqw013" role="26h6nH">
      <property role="TrG5h" value="Onboarding" />
      <property role="26h6nz" value="New employee onboarding" />
      <node concept="26h6nT" id="2s0vYoqw014" role="26h6nL">
        <property role="TrG5h" value="Hire" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw015" role="26h6nL">
        <property role="TrG5h" value="CreateAccount" />
        <ref role="Xjd7X" node="2s0vYoqw00Z" resolve="ITAdmin" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw016" role="26h6nL">
        <property role="TrG5h" value="Training" />
        <ref role="Xjd7X" node="2s0vYoqw00$" resolve="Mentor" />
      </node>
      <node concept="26h6nS" id="2s0vYoqw017" role="26h6nL">
        <property role="TrG5h" value="Ready" />
      </node>
      <node concept="Xjd7y" id="2s0vYoqw018" role="Xjd7T">
        <property role="TrG5h" value="department" />
        <property role="Xjd7w" value="2s0vYoqjaRY/text" />
        <property role="Xjd7x" value="sales" />
      </node>
      <node concept="Xjd7P" id="2s0vYoqw019" role="Xjd76">
        <property role="TrG5h" value="R1" />
        <ref role="Xjd7N" node="2s0vYoqw015" resolve="CreateAccount" />
        <ref role="Xjd7K" node="2s0vYoqw016" resolve="Training" />
      </node>
      <node concept="Xjd7D" id="2s0vYoqw01a" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw01b" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw014" resolve="Hire" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw01c" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw015" resolve="CreateAccount" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw01d" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw01e" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw015" resolve="CreateAccount" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw01f" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw016" resolve="Training" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw01g" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw01h" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw016" resolve="Training" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw01i" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw017" resolve="Ready" />
        </node>
        <node concept="Xjd7I" id="2s0vYoqw01j" role="Xjd7O">
          <property role="Xjd7J" value="2s0vYoqjaS0/eq" />
          <property role="Xjd7G" value="sales" />
          <ref role="Xjd7H" node="2s0vYoqw018" resolve="department" />
        </node>
      </node>
    </node>
  </node>
  <node concept="26h6n_" id="2s0vYoqw01k">
    <property role="TrG5h" value="Invalid1_Unreachable" />
    <node concept="Xjd7E" id="2s0vYoqw01p" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw01n" resolve="ana" />
      <ref role="Xjd7C" node="2s0vYoqw01l" resolve="Clerk" />
    </node>
    <node concept="Xjd7E" id="2s0vYoqw01q" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw01o" resolve="luis" />
      <ref role="Xjd7C" node="2s0vYoqw01m" resolve="Manager" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw01n" role="Xjd74">
      <property role="TrG5h" value="ana" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw01o" role="Xjd74">
      <property role="TrG5h" value="luis" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw01l" role="Xjd77">
      <property role="TrG5h" value="Clerk" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw01m" role="Xjd77">
      <property role="TrG5h" value="Manager" />
    </node>
    <node concept="26h6mF" id="2s0vYoqw01r" role="26h6nH">
      <property role="TrG5h" value="Purchase" />
      <property role="26h6nz" value="Audit task never reached" />
      <node concept="26h6nT" id="2s0vYoqw01s" role="26h6nL">
        <property role="TrG5h" value="Begin" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw01t" role="26h6nL">
        <property role="TrG5h" value="Request" />
        <ref role="Xjd7X" node="2s0vYoqw01l" resolve="Clerk" />
      </node>
      <node concept="26h6nQ" id="2s0vYoqw01u" role="26h6nL">
        <property role="TrG5h" value="Approve" />
        <ref role="Xjd7X" node="2s0vYoqw01m" resolve="Manager" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw01v" role="26h6nL">
        <property role="TrG5h" value="Pay" />
        <ref role="Xjd7X" node="2s0vYoqw01l" resolve="Clerk" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw01w" role="26h6nL">
        <property role="TrG5h" value="Audit" />
        <ref role="Xjd7X" node="2s0vYoqw01l" resolve="Clerk" />
      </node>
      <node concept="26h6nS" id="2s0vYoqw01x" role="26h6nL">
        <property role="TrG5h" value="Done" />
      </node>
      <node concept="Xjd7y" id="2s0vYoqw01y" role="Xjd7T">
        <property role="TrG5h" value="amount" />
        <property role="Xjd7w" value="2s0vYoqjaRX/number" />
        <property role="Xjd7x" value="500" />
      </node>
      <node concept="Xjd7P" id="2s0vYoqw01z" role="Xjd76">
        <property role="TrG5h" value="R1" />
        <ref role="Xjd7N" node="2s0vYoqw01t" resolve="Request" />
        <ref role="Xjd7K" node="2s0vYoqw01v" resolve="Pay" />
      </node>
      <node concept="Xjd7D" id="2s0vYoqw01A" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw01B" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw01s" resolve="Begin" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw01C" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw01t" resolve="Request" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw01D" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw01E" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw01t" resolve="Request" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw01F" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw01u" resolve="Approve" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw01G" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw01H" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw01u" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw01I" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw01v" resolve="Pay" />
        </node>
        <node concept="Xjd7I" id="2s0vYoqw01J" role="Xjd7O">
          <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
          <property role="Xjd7G" value="100" />
          <ref role="Xjd7H" node="2s0vYoqw01y" resolve="amount" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw01K" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw01L" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw01u" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw01M" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw01x" resolve="Done" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw01N" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw01O" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw01v" resolve="Pay" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw01P" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw01x" resolve="Done" />
        </node>
      </node>
    </node>
  </node>
  <node concept="26h6n_" id="2s0vYoqw01Q">
    <property role="TrG5h" value="Invalid2_Deadlock" />
    <node concept="Xjd7E" id="2s0vYoqw01V" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw01T" resolve="ana" />
      <ref role="Xjd7C" node="2s0vYoqw01R" resolve="Clerk" />
    </node>
    <node concept="Xjd7E" id="2s0vYoqw01W" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw01U" resolve="luis" />
      <ref role="Xjd7C" node="2s0vYoqw01S" resolve="Manager" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw01T" role="Xjd74">
      <property role="TrG5h" value="ana" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw01U" role="Xjd74">
      <property role="TrG5h" value="luis" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw01R" role="Xjd77">
      <property role="TrG5h" value="Clerk" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw01S" role="Xjd77">
      <property role="TrG5h" value="Manager" />
    </node>
    <node concept="26h6mF" id="2s0vYoqw01X" role="26h6nH">
      <property role="TrG5h" value="Purchase" />
      <property role="26h6nz" value="Pay has no outgoing transition" />
      <node concept="26h6nT" id="2s0vYoqw01Y" role="26h6nL">
        <property role="TrG5h" value="Begin" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw01Z" role="26h6nL">
        <property role="TrG5h" value="Request" />
        <ref role="Xjd7X" node="2s0vYoqw01R" resolve="Clerk" />
      </node>
      <node concept="26h6nQ" id="2s0vYoqw01$" role="26h6nL">
        <property role="TrG5h" value="Approve" />
        <ref role="Xjd7X" node="2s0vYoqw01S" resolve="Manager" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw01_" role="26h6nL">
        <property role="TrG5h" value="Pay" />
        <ref role="Xjd7X" node="2s0vYoqw01R" resolve="Clerk" />
      </node>
      <node concept="26h6nS" id="2s0vYoqw020" role="26h6nL">
        <property role="TrG5h" value="Done" />
      </node>
      <node concept="Xjd7y" id="2s0vYoqw021" role="Xjd7T">
        <property role="TrG5h" value="amount" />
        <property role="Xjd7w" value="2s0vYoqjaRX/number" />
        <property role="Xjd7x" value="500" />
      </node>
      <node concept="Xjd7P" id="2s0vYoqw022" role="Xjd76">
        <property role="TrG5h" value="R1" />
        <ref role="Xjd7N" node="2s0vYoqw01Z" resolve="Request" />
        <ref role="Xjd7K" node="2s0vYoqw01_" resolve="Pay" />
      </node>
      <node concept="Xjd7D" id="2s0vYoqw023" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw024" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw01Y" resolve="Begin" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw025" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw01Z" resolve="Request" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw026" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw027" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw01Z" resolve="Request" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw028" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw01$" resolve="Approve" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw029" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw02a" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw01$" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw02b" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw01_" resolve="Pay" />
        </node>
        <node concept="Xjd7I" id="2s0vYoqw02c" role="Xjd7O">
          <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
          <property role="Xjd7G" value="100" />
          <ref role="Xjd7H" node="2s0vYoqw021" resolve="amount" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw02d" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw02e" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw01$" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw02f" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw020" resolve="Done" />
        </node>
      </node>
    </node>
  </node>
  <node concept="26h6n_" id="2s0vYoqw02g">
    <property role="TrG5h" value="Invalid3_InfiniteLoop" />
    <node concept="Xjd7E" id="2s0vYoqw02j" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw02i" resolve="pedro" />
      <ref role="Xjd7C" node="2s0vYoqw02h" resolve="Operator" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw02i" role="Xjd74">
      <property role="TrG5h" value="pedro" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw02h" role="Xjd77">
      <property role="TrG5h" value="Operator" />
    </node>
    <node concept="26h6mF" id="2s0vYoqw02k" role="26h6nH">
      <property role="TrG5h" value="Production" />
      <property role="26h6nz" value="Rework loop without exit" />
      <node concept="26h6nT" id="2s0vYoqw02l" role="26h6nL">
        <property role="TrG5h" value="Begin" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw02m" role="26h6nL">
        <property role="TrG5h" value="Produce" />
        <ref role="Xjd7X" node="2s0vYoqw02h" resolve="Operator" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw02n" role="26h6nL">
        <property role="TrG5h" value="Inspect" />
        <ref role="Xjd7X" node="2s0vYoqw02h" resolve="Operator" />
      </node>
      <node concept="26h6nS" id="2s0vYoqw02o" role="26h6nL">
        <property role="TrG5h" value="Done" />
      </node>
      <node concept="Xjd7D" id="2s0vYoqw02p" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw02q" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw02l" resolve="Begin" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw02r" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw02m" resolve="Produce" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw02s" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw02t" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw02m" resolve="Produce" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw02u" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw02n" resolve="Inspect" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw02v" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw02w" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw02n" resolve="Inspect" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw02x" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw02m" resolve="Produce" />
        </node>
      </node>
    </node>
  </node>
  <node concept="26h6n_" id="2s0vYoqw02y">
    <property role="TrG5h" value="Invalid4_TypeErrors" />
    <node concept="Xjd7E" id="2s0vYoqw02D" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw02B" resolve="ana" />
      <ref role="Xjd7C" node="2s0vYoqw02z" resolve="Clerk" />
    </node>
    <node concept="Xjd7E" id="2s0vYoqw02E" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw02C" resolve="luis" />
      <ref role="Xjd7C" node="2s0vYoqw02A" resolve="Manager" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw02B" role="Xjd74">
      <property role="TrG5h" value="ana" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw02C" role="Xjd74">
      <property role="TrG5h" value="luis" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw02z" role="Xjd77">
      <property role="TrG5h" value="Clerk" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw02A" role="Xjd77">
      <property role="TrG5h" value="Manager" />
    </node>
    <node concept="26h6mF" id="2s0vYoqw02F" role="26h6nH">
      <property role="TrG5h" value="Purchase" />
      <property role="26h6nz" value="Boolean data used as a number" />
      <node concept="26h6nT" id="2s0vYoqw02G" role="26h6nL">
        <property role="TrG5h" value="Begin" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw02H" role="26h6nL">
        <property role="TrG5h" value="Request" />
        <ref role="Xjd7X" node="2s0vYoqw02z" resolve="Clerk" />
      </node>
      <node concept="26h6nQ" id="2s0vYoqw02I" role="26h6nL">
        <property role="TrG5h" value="Approve" />
        <ref role="Xjd7X" node="2s0vYoqw02A" resolve="Manager" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw02J" role="26h6nL">
        <property role="TrG5h" value="Pay" />
        <ref role="Xjd7X" node="2s0vYoqw02z" resolve="Clerk" />
      </node>
      <node concept="26h6nS" id="2s0vYoqw02K" role="26h6nL">
        <property role="TrG5h" value="Done" />
      </node>
      <node concept="Xjd7y" id="2s0vYoqw02L" role="Xjd7T">
        <property role="TrG5h" value="approved" />
        <property role="Xjd7w" value="2s0vYoqjaRW/boolean" />
        <property role="Xjd7x" value="yes" />
      </node>
      <node concept="Xjd7D" id="2s0vYoqw02M" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw02N" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw02G" resolve="Begin" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw02O" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw02H" resolve="Request" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw02P" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw02Q" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw02H" resolve="Request" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw02R" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw02I" resolve="Approve" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw02S" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw02T" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw02I" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw02U" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw02J" resolve="Pay" />
        </node>
        <node concept="Xjd7I" id="2s0vYoqw02V" role="Xjd7O">
          <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
          <property role="Xjd7G" value="5" />
          <ref role="Xjd7H" node="2s0vYoqw02L" resolve="approved" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw02W" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw02X" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw02I" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw02Y" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw02K" resolve="Done" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw02Z" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw02$" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw02J" resolve="Pay" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw02_" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw02K" resolve="Done" />
        </node>
      </node>
    </node>
  </node>
  <node concept="26h6n_" id="2s0vYoqw030">
    <property role="TrG5h" value="Invalid5_RulesAndRoles" />
    <node concept="Xjd7E" id="2s0vYoqw036" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw034" resolve="ana" />
      <ref role="Xjd7C" node="2s0vYoqw031" resolve="Clerk" />
    </node>
    <node concept="Xjd7E" id="2s0vYoqw037" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw035" resolve="luis" />
      <ref role="Xjd7C" node="2s0vYoqw032" resolve="Manager" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw034" role="Xjd74">
      <property role="TrG5h" value="ana" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw035" role="Xjd74">
      <property role="TrG5h" value="luis" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw031" role="Xjd77">
      <property role="TrG5h" value="Clerk" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw032" role="Xjd77">
      <property role="TrG5h" value="Manager" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw033" role="Xjd77">
      <property role="TrG5h" value="Auditor" />
    </node>
    <node concept="26h6mF" id="2s0vYoqw038" role="26h6nH">
      <property role="TrG5h" value="Purchase" />
      <property role="26h6nz" value="Approval can be skipped; Auditor has no user" />
      <node concept="26h6nT" id="2s0vYoqw039" role="26h6nL">
        <property role="TrG5h" value="Begin" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw03a" role="26h6nL">
        <property role="TrG5h" value="Request" />
        <ref role="Xjd7X" node="2s0vYoqw031" resolve="Clerk" />
      </node>
      <node concept="26h6nQ" id="2s0vYoqw03b" role="26h6nL">
        <property role="TrG5h" value="Approve" />
        <ref role="Xjd7X" node="2s0vYoqw032" resolve="Manager" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw03c" role="26h6nL">
        <property role="TrG5h" value="Pay" />
        <ref role="Xjd7X" node="2s0vYoqw033" resolve="Auditor" />
      </node>
      <node concept="26h6nS" id="2s0vYoqw03d" role="26h6nL">
        <property role="TrG5h" value="Done" />
      </node>
      <node concept="Xjd7y" id="2s0vYoqw03e" role="Xjd7T">
        <property role="TrG5h" value="amount" />
        <property role="Xjd7w" value="2s0vYoqjaRX/number" />
        <property role="Xjd7x" value="500" />
      </node>
      <node concept="Xjd7P" id="2s0vYoqw03f" role="Xjd76">
        <property role="TrG5h" value="R1" />
        <ref role="Xjd7N" node="2s0vYoqw03a" resolve="Request" />
        <ref role="Xjd7K" node="2s0vYoqw03c" resolve="Pay" />
      </node>
      <node concept="Xjd7P" id="2s0vYoqw03g" role="Xjd76">
        <property role="TrG5h" value="R2" />
        <ref role="Xjd7N" node="2s0vYoqw03b" resolve="Approve" />
        <ref role="Xjd7K" node="2s0vYoqw03c" resolve="Pay" />
      </node>
      <node concept="Xjd7D" id="2s0vYoqw03h" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw03i" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw039" resolve="Begin" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw03j" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw03a" resolve="Request" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw03k" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw03l" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw03a" resolve="Request" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw03m" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw03b" resolve="Approve" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw03n" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw03o" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw03b" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw03p" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw03c" resolve="Pay" />
        </node>
        <node concept="Xjd7I" id="2s0vYoqw03q" role="Xjd7O">
          <property role="Xjd7J" value="2s0vYoqjaS3/gt" />
          <property role="Xjd7G" value="100" />
          <ref role="Xjd7H" node="2s0vYoqw03e" resolve="amount" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw03r" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw03s" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw03b" resolve="Approve" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw03t" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw03d" resolve="Done" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw03u" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw03v" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw03c" resolve="Pay" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw03w" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw03d" resolve="Done" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw03x" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw03y" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw03a" resolve="Request" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw03z" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw03c" resolve="Pay" />
        </node>
      </node>
    </node>
  </node>
  <node concept="26h6n_" id="2s0vYoqw03A">
    <property role="TrG5h" value="Invalid6_Structure" />
    <node concept="Xjd7E" id="2s0vYoqw03D" role="Xjd72">
      <ref role="Xjd7F" node="2s0vYoqw03C" resolve="ana" />
      <ref role="Xjd7C" node="2s0vYoqw03B" resolve="Clerk" />
    </node>
    <node concept="Xjd8v" id="2s0vYoqw03C" role="Xjd74">
      <property role="TrG5h" value="ana" />
    </node>
    <node concept="Xjd8h" id="2s0vYoqw03B" role="Xjd77">
      <property role="TrG5h" value="Clerk" />
    </node>
    <node concept="26h6mF" id="2s0vYoqw03E" role="26h6nH">
      <property role="TrG5h" value="Shipping" />
      <property role="26h6nz" value="Two starts, duplicate name, edge out of the end" />
      <node concept="26h6nT" id="2s0vYoqw03F" role="26h6nL">
        <property role="TrG5h" value="Begin" />
      </node>
      <node concept="26h6nT" id="2s0vYoqw03G" role="26h6nL">
        <property role="TrG5h" value="Begin2" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw03H" role="26h6nL">
        <property role="TrG5h" value="Pack" />
        <ref role="Xjd7X" node="2s0vYoqw03B" resolve="Clerk" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw03I" role="26h6nL">
        <property role="TrG5h" value="Ship" />
        <ref role="Xjd7X" node="2s0vYoqw03B" resolve="Clerk" />
      </node>
      <node concept="26h6nR" id="2s0vYoqw03J" role="26h6nL">
        <property role="TrG5h" value="Ship" />
        <ref role="Xjd7X" node="2s0vYoqw03B" resolve="Clerk" />
      </node>
      <node concept="26h6nS" id="2s0vYoqw03K" role="26h6nL">
        <property role="TrG5h" value="Done" />
      </node>
      <node concept="Xjd7D" id="2s0vYoqw03L" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw03M" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw03F" resolve="Begin" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw03N" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw03H" resolve="Pack" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw03O" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw03P" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw03G" resolve="Begin2" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw03Q" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw03H" resolve="Pack" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw03R" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw03S" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw03H" resolve="Pack" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw03T" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw03I" resolve="Ship" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw03U" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw03V" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw03I" resolve="Ship" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw03W" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw03K" resolve="Done" />
        </node>
      </node>
      <node concept="Xjd7D" id="2s0vYoqw03X" role="Xjd7S">
        <node concept="Xjgf7" id="2s0vYoqw03Y" role="Xjgfb">
          <ref role="Xjgf4" node="2s0vYoqw03K" resolve="Done" />
        </node>
        <node concept="Xjgf7" id="2s0vYoqw03Z" role="Xjgf8">
          <ref role="Xjgf4" node="2s0vYoqw03H" resolve="Pack" />
        </node>
      </node>
    </node>
  </node>
</model>
