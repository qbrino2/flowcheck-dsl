# FlowCheck — notas para el guion del video

(Formato de HANDOFF.md §9.6. Añadir un bloque por cada tarea terminada.)

## Constraints: scopes de roles y usuarios (HANDOFF §7.2)
- Qué es / teoría: reglas sensibles al contexto (gramática dependiente del contexto). Un nombre
  de rol/usuario solo es válido dentro del `ProcessModel` que lo declara.
- Dónde en MPS: `flowcheck` → `constraints` → `Assignment_Constraints` (links `user` y `role`),
  `Task_Constraints` y `Decision_Constraints` (link `responsible`). Cuerpo de cada scope:
  `return ListScope.forNamedElements(contextNode.ancestor<concept = ProcessModel>.roles);`
  (`.users` para `Assignment.user`).
- Por qué un root por concepto: en MPS las restricciones de referencia no se heredan a
  los subconceptos, así que no basta con ponerla en la interfaz `IHasResponsible`.
- Qué mostrar: en `Valid1_PurchaseFlow`, cursor en `task Request by |Clerk` → Ctrl+Space:
  solo aparecen `Clerk` y `Manager` (no los roles de los otros 8 ejemplos del mismo modelo).
- Frase clave: "Con 7 scopes, cada referencia del DSL se resuelve según su contexto:
  actividades y datos dentro del proceso, roles y usuarios dentro del modelo."
- Screenshot: docs/media/scope-roles.png

## Tests con jetbrains.mps.lang.test (HANDOFF §7.4)
- Qué es / teoría: pruebas de la semántica estática y del razonador. Cada error detectado es
  una aserción ejecutable; las inferencias (alcanzabilidad, Tarjan, simulación) se comprueban
  con métodos JUnit.
- Dónde en MPS: solución `flowcheck.tests` (faceta *tests*) → modelo `flowcheck.tests@tests`:
  - `DetectsErrors` (NodesTestCase): copias de los 9 ejemplos del sandbox. 19 anotaciones
    `has error` / `has warning` con el mensaje exacto en los nodos culpables (Audit, Pay, approved,
    la condición, R2, Shipping…). El mensaje esperado incluye el prefijo de severidad
    (`Error: [reasoner] …`), porque el runtime de test compara el texto exacto.
    Además, cada uno de los 9 ProcessModel lleva `check … for error messages`: falla si aparece
    un error NO anotado (así los 3 válidos quedan verificados como limpios). Verificado con una
    prueba de control: al quitar la anotación de `Audit`, el test se puso rojo.
    Métodos: `simulatorDetectsDeadlock` (traza contiene
    `DEADLOCK at 'Pay'`) y `simulatorDetectsInfiniteLoop` (`INFINITE LOOP`).
  - `ReasonerInferences` (NodesTestCase): Valid1 (etiquetas `pm1`, `purchase`) y Valid2 (`leave`).
    Métodos: `reachableActivitiesAreInferred` (JSON `reachable` = las 5 actividades),
    `validProcessHasNoFindings` (checkAll = 0), `simulationFollowsEnabledTransitions` (traza exacta
    Begin→Request→Approve→Pay→Done), `tarjanFindsCycleWithExit` (1 hallazgo: ciclo con salida),
    `loopWithExitStillFinishes`.
- Qué mostrar: abrir `DetectsErrors` (se ven los `<check … has error … with message …>`),
  clic derecho en el modelo `flowcheck.tests@tests` → Run tests → barra verde
  (40 tests: 17 has error + 3 has warning + 9 check-for-errors + 3 scopes + 8 métodos del razonador).
- Scopes (`ScopesTest`): en la copia de Valid1, `task Request`/`decision Approve` solo ven
  {Clerk, Manager} y `assign ana` solo ve {ana, luis}, aunque Valid2 (mismo test) tiene otros
  roles/usuarios → prueba la regla sensible al contexto de §7.2.
- `jsonNamesUnnamedElements`: el JSON de Invalid4 nombra la transición muerta `Approve -> Pay`
  y la condición `condition on approved` (antes salía `"?"`).
- Frase clave: "Los tests convierten cada regla del razonador en una especificación ejecutable:
  si alguien rompe una regla, la barra se pone roja."
- Screenshot: docs/media/tests-green.png
