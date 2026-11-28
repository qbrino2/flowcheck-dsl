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
