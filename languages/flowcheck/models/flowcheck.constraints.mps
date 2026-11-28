<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:1cd19650-838e-4f01-a7b9-efba2e4b7d6b(flowcheck.constraints)">
  <persistence version="9" />
  <languages>
    <use id="5dae8159-ab99-46bb-a40d-0cee30ee7018" name="jetbrains.mps.lang.constraints.rules.kinds" version="0" />
    <use id="ea3159bf-f48e-4720-bde2-86dba75f0d34" name="jetbrains.mps.lang.context.defs" version="0" />
    <use id="e51810c5-7308-4642-bcb6-469e61b5dd18" name="jetbrains.mps.lang.constraints.msg.specification" version="0" />
    <use id="134c38d4-e3af-4d9e-b069-1c7df0a4005d" name="jetbrains.mps.lang.constraints.rules.skeleton" version="0" />
    <use id="b3551702-269c-4f05-ba61-58060cef4292" name="jetbrains.mps.lang.rulesAndMessages" version="0" />
    <use id="3f4bc5f5-c6c1-4a28-8b10-c83066ffa4a1" name="jetbrains.mps.lang.constraints" version="6" />
    <use id="13744753-c81f-424a-9c1b-cf8943bf4e86" name="jetbrains.mps.lang.sharedConcepts" version="0" />
    <use id="3ad5badc-1d9c-461c-b7b1-fa2fcd0a0ae7" name="jetbrains.mps.lang.context" version="0" />
    <use id="ad93155d-79b2-4759-b10c-55123e763903" name="jetbrains.mps.lang.messages" version="0" />
    <devkit ref="00000000-0000-4000-0000-5604ebd4f22c(jetbrains.mps.devkit.aspect.constraints)" />
  </languages>
  <imports>
    <import index="o8zo" ref="r:314576fc-3aee-4386-a0a5-a38348ac317d(jetbrains.mps.scope)" />
    <import index="z439" ref="r:996d7ffb-72e6-400d-bbfb-3df6e61a1d75(flowcheck.structure)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1137021947720" name="jetbrains.mps.baseLanguage.structure.ConceptFunction" flags="in" index="2VMwT0">
        <child id="1137022507850" name="body" index="2VODD2" />
      </concept>
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068581242878" name="jetbrains.mps.baseLanguage.structure.ReturnStatement" flags="nn" index="3cpWs6">
        <child id="1068581517676" name="expression" index="3cqZAk" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
    </language>
    <language id="3f4bc5f5-c6c1-4a28-8b10-c83066ffa4a1" name="jetbrains.mps.lang.constraints">
      <concept id="8966504967485224688" name="jetbrains.mps.lang.constraints.structure.ConstraintFunctionParameter_contextNode" flags="nn" index="2rP1CM" />
      <concept id="5564765827938091039" name="jetbrains.mps.lang.constraints.structure.ConstraintFunction_ReferentSearchScope_Scope" flags="ig" index="3dgokm" />
      <concept id="1213093968558" name="jetbrains.mps.lang.constraints.structure.ConceptConstraints" flags="ng" index="1M2fIO">
        <reference id="1213093996982" name="concept" index="1M2myG" />
        <child id="1213100494875" name="referent" index="1Mr941" />
      </concept>
      <concept id="1148687176410" name="jetbrains.mps.lang.constraints.structure.NodeReferentConstraint" flags="ng" index="1N5Pfh">
        <reference id="1148687202698" name="applicableLink" index="1N5Vy1" />
        <child id="1148687345559" name="searchScopeFactory" index="1N6uqs" />
      </concept>
    </language>
    <language id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel">
      <concept id="1177026924588" name="jetbrains.mps.lang.smodel.structure.RefConcept_Reference" flags="nn" index="chp4Y">
        <reference id="1177026940964" name="conceptDeclaration" index="cht4Q" />
      </concept>
      <concept id="1138411891628" name="jetbrains.mps.lang.smodel.structure.SNodeOperation" flags="nn" index="eCIE_">
        <child id="1144104376918" name="parameter" index="1xVPHs" />
      </concept>
      <concept id="1171407110247" name="jetbrains.mps.lang.smodel.structure.Node_GetAncestorOperation" flags="nn" index="2Xjw5R" />
      <concept id="1144101972840" name="jetbrains.mps.lang.smodel.structure.OperationParm_Concept" flags="ng" index="1xMEDy">
        <child id="1207343664468" name="conceptArgument" index="ri$Ld" />
      </concept>
      <concept id="1138056282393" name="jetbrains.mps.lang.smodel.structure.SLinkListAccess" flags="nn" index="3Tsc0h">
        <reference id="1138056546658" name="link" index="3TtcxE" />
      </concept>
    </language>
  </registry>
  <node concept="1M2fIO" id="2s0vYoqqQqI">
    <ref role="1M2myG" to="z439:2s0vYoqjnKx" resolve="ActivityRef" />
    <node concept="1N5Pfh" id="2s0vYoqqQqK" role="1Mr941">
      <ref role="1N5Vy1" to="z439:2s0vYoqjnKy" resolve="activity" />
      <node concept="3dgokm" id="2s0vYoqqQsG" role="1N6uqs">
        <node concept="3clFbS" id="2s0vYoqqQsH" role="2VODD2">
          <node concept="3cpWs6" id="2s0vYoqrUjY" role="3cqZAp">
            <node concept="2YIFZM" id="2s0vYoqrXzO" role="3cqZAk">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="2s0vYoqrYh1" role="37wK5m">
                <node concept="2OqwBi" id="2s0vYoqrXMP" role="2Oq$k0">
                  <node concept="2rP1CM" id="2s0vYoqrXAf" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="2s0vYoqrXVZ" role="2OqNvi">
                    <node concept="1xMEDy" id="2s0vYoqrXW1" role="1xVPHs">
                      <node concept="chp4Y" id="2s0vYoqrY3G" role="ri$Ld">
                        <ref role="cht4Q" to="z439:7J5FS7XwsCE" resolve="Process" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3Tsc0h" id="2s0vYoqrYt$" role="2OqNvi">
                  <ref role="3TtcxE" to="z439:7J5FS7XwsDK" resolve="activities" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="2s0vYoqsuZs">
    <ref role="1M2myG" to="z439:2s0vYoqjaSj" resolve="Rule" />
    <node concept="1N5Pfh" id="2s0vYoqsvcA" role="1Mr941">
      <ref role="1N5Vy1" to="z439:2s0vYoqjaSl" resolve="before" />
      <node concept="3dgokm" id="2s0vYoqsvPe" role="1N6uqs">
        <node concept="3clFbS" id="2s0vYoqsvPf" role="2VODD2">
          <node concept="3cpWs6" id="2s0vYoqsvPF" role="3cqZAp">
            <node concept="2YIFZM" id="2s0vYoqsvPG" role="3cqZAk">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="2s0vYoqsvPH" role="37wK5m">
                <node concept="2OqwBi" id="2s0vYoqsvPI" role="2Oq$k0">
                  <node concept="2rP1CM" id="2s0vYoqsvPJ" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="2s0vYoqsvPK" role="2OqNvi">
                    <node concept="1xMEDy" id="2s0vYoqsvPL" role="1xVPHs">
                      <node concept="chp4Y" id="2s0vYoqsvPM" role="ri$Ld">
                        <ref role="cht4Q" to="z439:7J5FS7XwsCE" resolve="Process" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3Tsc0h" id="2s0vYoqsvPN" role="2OqNvi">
                  <ref role="3TtcxE" to="z439:7J5FS7XwsDK" resolve="activities" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1N5Pfh" id="2s0vYoqsvyR" role="1Mr941">
      <ref role="1N5Vy1" to="z439:2s0vYoqjaSm" resolve="after" />
      <node concept="3dgokm" id="2s0vYoqsv_v" role="1N6uqs">
        <node concept="3clFbS" id="2s0vYoqsv_w" role="2VODD2">
          <node concept="3cpWs6" id="2s0vYoqsvAB" role="3cqZAp">
            <node concept="2YIFZM" id="2s0vYoqsvAC" role="3cqZAk">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="2s0vYoqsvAD" role="37wK5m">
                <node concept="2OqwBi" id="2s0vYoqsvAE" role="2Oq$k0">
                  <node concept="2rP1CM" id="2s0vYoqsvAF" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="2s0vYoqsvAG" role="2OqNvi">
                    <node concept="1xMEDy" id="2s0vYoqsvAH" role="1xVPHs">
                      <node concept="chp4Y" id="2s0vYoqsvAI" role="ri$Ld">
                        <ref role="cht4Q" to="z439:7J5FS7XwsCE" resolve="Process" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3Tsc0h" id="2s0vYoqsvAJ" role="2OqNvi">
                  <ref role="3TtcxE" to="z439:7J5FS7XwsDK" resolve="activities" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="2s0vYoqsw3G">
    <ref role="1M2myG" to="z439:2s0vYoqjaS8" resolve="Condition" />
    <node concept="1N5Pfh" id="2s0vYoqsw3H" role="1Mr941">
      <ref role="1N5Vy1" to="z439:2s0vYoqjaSb" resolve="variable" />
      <node concept="3dgokm" id="2s0vYoqsw5J" role="1N6uqs">
        <node concept="3clFbS" id="2s0vYoqsw5K" role="2VODD2">
          <node concept="3cpWs6" id="2s0vYoqsw92" role="3cqZAp">
            <node concept="2YIFZM" id="2s0vYoqsw93" role="3cqZAk">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="2s0vYoqsw94" role="37wK5m">
                <node concept="2OqwBi" id="2s0vYoqsw95" role="2Oq$k0">
                  <node concept="2rP1CM" id="2s0vYoqsw96" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="2s0vYoqsw97" role="2OqNvi">
                    <node concept="1xMEDy" id="2s0vYoqsw98" role="1xVPHs">
                      <node concept="chp4Y" id="2s0vYoqsw99" role="ri$Ld">
                        <ref role="cht4Q" to="z439:7J5FS7XwsCE" resolve="Process" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3Tsc0h" id="2s0vYoqsww_" role="2OqNvi">
                  <ref role="3TtcxE" to="z439:2s0vYoqjaSv" resolve="dataObjects" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="3KfjMcpVxIP">
    <ref role="1M2myG" to="z439:2s0vYoqjaSc" resolve="Assignment" />
    <node concept="1N5Pfh" id="3KfjMcpVxIQ" role="1Mr941">
      <ref role="1N5Vy1" to="z439:2s0vYoqjaSd" resolve="user" />
      <node concept="3dgokm" id="3KfjMcpVxIR" role="1N6uqs">
        <node concept="3clFbS" id="3KfjMcpVxIS" role="2VODD2">
          <node concept="3cpWs6" id="3KfjMcpVxIT" role="3cqZAp">
            <node concept="2YIFZM" id="3KfjMcpVxIU" role="3cqZAk">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="3KfjMcpVxIV" role="37wK5m">
                <node concept="2OqwBi" id="3KfjMcpVxIW" role="2Oq$k0">
                  <node concept="2rP1CM" id="3KfjMcpVxIX" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="3KfjMcpVxIY" role="2OqNvi">
                    <node concept="1xMEDy" id="3KfjMcpVxIZ" role="1xVPHs">
                      <node concept="chp4Y" id="3KfjMcpVxJ0" role="ri$Ld">
                        <ref role="cht4Q" to="z439:7J5FS7XwsD$" resolve="ProcessModel" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3Tsc0h" id="3KfjMcpVxJ1" role="2OqNvi">
                  <ref role="3TtcxE" to="z439:2s0vYoqjaSy" resolve="users" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1N5Pfh" id="3KfjMcpVxJ2" role="1Mr941">
      <ref role="1N5Vy1" to="z439:2s0vYoqjaSe" resolve="role" />
      <node concept="3dgokm" id="3KfjMcpVxJ3" role="1N6uqs">
        <node concept="3clFbS" id="3KfjMcpVxJ4" role="2VODD2">
          <node concept="3cpWs6" id="3KfjMcpVxJ5" role="3cqZAp">
            <node concept="2YIFZM" id="3KfjMcpVxJ6" role="3cqZAk">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="3KfjMcpVxJ7" role="37wK5m">
                <node concept="2OqwBi" id="3KfjMcpVxJ8" role="2Oq$k0">
                  <node concept="2rP1CM" id="3KfjMcpVxJ9" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="3KfjMcpVxJa" role="2OqNvi">
                    <node concept="1xMEDy" id="3KfjMcpVxJb" role="1xVPHs">
                      <node concept="chp4Y" id="3KfjMcpVxJc" role="ri$Ld">
                        <ref role="cht4Q" to="z439:7J5FS7XwsD$" resolve="ProcessModel" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3Tsc0h" id="3KfjMcpVxJd" role="2OqNvi">
                  <ref role="3TtcxE" to="z439:2s0vYoqjaSx" resolve="roles" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="3KfjMcpVxJg">
    <ref role="1M2myG" to="z439:7J5FS7XwsDQ" resolve="Task" />
    <node concept="1N5Pfh" id="3KfjMcpVxJh" role="1Mr941">
      <ref role="1N5Vy1" to="z439:2s0vYoqjaSr" resolve="responsible" />
      <node concept="3dgokm" id="3KfjMcpVxJi" role="1N6uqs">
        <node concept="3clFbS" id="3KfjMcpVxJj" role="2VODD2">
          <node concept="3cpWs6" id="3KfjMcpVxJk" role="3cqZAp">
            <node concept="2YIFZM" id="3KfjMcpVxJl" role="3cqZAk">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="3KfjMcpVxJm" role="37wK5m">
                <node concept="2OqwBi" id="3KfjMcpVxJn" role="2Oq$k0">
                  <node concept="2rP1CM" id="3KfjMcpVxJo" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="3KfjMcpVxJp" role="2OqNvi">
                    <node concept="1xMEDy" id="3KfjMcpVxJq" role="1xVPHs">
                      <node concept="chp4Y" id="3KfjMcpVxJr" role="ri$Ld">
                        <ref role="cht4Q" to="z439:7J5FS7XwsD$" resolve="ProcessModel" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3Tsc0h" id="3KfjMcpVxJs" role="2OqNvi">
                  <ref role="3TtcxE" to="z439:2s0vYoqjaSx" resolve="roles" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="3KfjMcpVxJF">
    <ref role="1M2myG" to="z439:7J5FS7XwsDR" resolve="Decision" />
    <node concept="1N5Pfh" id="3KfjMcpVxJG" role="1Mr941">
      <ref role="1N5Vy1" to="z439:2s0vYoqjaSr" resolve="responsible" />
      <node concept="3dgokm" id="3KfjMcpVxJH" role="1N6uqs">
        <node concept="3clFbS" id="3KfjMcpVxJI" role="2VODD2">
          <node concept="3cpWs6" id="3KfjMcpVxJJ" role="3cqZAp">
            <node concept="2YIFZM" id="3KfjMcpVxJK" role="3cqZAk">
              <ref role="37wK5l" to="o8zo:4IP40Bi3eAf" resolve="forNamedElements" />
              <ref role="1Pybhc" to="o8zo:4IP40Bi3e_R" resolve="ListScope" />
              <node concept="2OqwBi" id="3KfjMcpVxJL" role="37wK5m">
                <node concept="2OqwBi" id="3KfjMcpVxJM" role="2Oq$k0">
                  <node concept="2rP1CM" id="3KfjMcpVxJN" role="2Oq$k0" />
                  <node concept="2Xjw5R" id="3KfjMcpVxJO" role="2OqNvi">
                    <node concept="1xMEDy" id="3KfjMcpVxJP" role="1xVPHs">
                      <node concept="chp4Y" id="3KfjMcpVxJQ" role="ri$Ld">
                        <ref role="cht4Q" to="z439:7J5FS7XwsD$" resolve="ProcessModel" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3Tsc0h" id="3KfjMcpVxJR" role="2OqNvi">
                  <ref role="3TtcxE" to="z439:2s0vYoqjaSx" resolve="roles" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

