# FlowCheck — DSL con razonador para procesos de negocio (JetBrains MPS)

Proyecto final de **Compiladores** — Universidad El Bosque.
Equipo: Santiago Montaño Guerra, Brian Noé Sánchez Osorio, Alejandro Sastoque Pardo.

FlowCheck es un lenguaje de dominio específico para modelar procesos de negocio
(actividades, decisiones, transiciones con condiciones, roles, usuarios, datos y reglas
de precedencia). Un razonador verifica la consistencia del modelo mientras se edita y
genera un informe JSON.

## Qué hace
- **Semántica estática:** un único evento de inicio, nombres únicos, tipos de datos
  (`boolean`, `number`, `text`) en valores y condiciones, roles con usuario asignado.
- **Razonador (grafos, O(V+E)):** actividades inalcanzables, deadlocks, terminación
  (alcanzabilidad inversa), ciclos con Tarjan (con o sin salida), reglas `A before B`,
  transiciones muertas.
- **Simulador (semántica operacional):** traza paso a paso hasta `FINISHED`, `DEADLOCK`
  o `INFINITE LOOP`.
- **Generador:** TextGen produce `<Modelo>.json` con conjuntos inferidos, hallazgos y traza.
- **Editor:** sintaxis textual + **tabla** de transiciones (`jetbrains.mps.lang.editor.table`).

## Cómo abrirlo
1. Instalar **JetBrains MPS 2026.2**.
2. *Open* → seleccionar esta carpeta (`FlowCheck`) → *Trust Project*.
3. **Build → Rebuild Project**.

## Dónde está cada cosa
| Parte | Ubicación |
|---|---|
| Lenguaje (structure, editor, constraints, typesystem, textGen) | `languages/flowcheck/` |
| Código del razonador (copia legible) | `docs/reasoner/FlowAnalyzer.java` |
| Ejemplos: 3 válidos y 6 inválidos | `solutions/flowcheck.sandbox/` → modelo `flowcheck.sandbox.examples` |
| Tests (`jetbrains.mps.lang.test`, 36 tests) | `solutions/flowcheck.tests/` → modelo `flowcheck.tests@tests` |
| Verificador de modelos (solo lectura) | `docs/tools/inspect_mps.py` |

## Probarlo
- **Ejemplos:** abrir `Valid1_PurchaseFlow` (sin errores) y `Invalid1…6` (cada uno muestra un
  tipo de error). Clic derecho en el modelo → *Preview Generated Text* para ver el JSON.
- **Tests:** clic derecho en el modelo `flowcheck.tests@tests` → *Run tests* (36 en verde).
