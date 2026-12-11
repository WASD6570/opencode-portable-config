# Review brief template

Fit this skeleton into the repository's PR template. Fill placeholders and remove optional
sections that add no information. Default to concise Spanish with natural English technical terms;
keep identifiers unchanged. The primary diagram must remain visible. Supporting evidence may be
collapsed. Diagram choice and size follow `SKILL.md`.

## Body skeleton

````text
## Resumen
<Problema, alcance y riesgo material en pocas frases. N cambios de comportamiento deliberados.>

Issue: <URL completa y alcance; solo si existe>
<Stack: parent/base y rama de destino, solo si aplica.>

## Diagrama
<Antes → después, brevemente. Leyenda de cambios y contexto.>

<Mermaid visible: estructura, contexto y flujo combinados cuando sea suficiente.>
<No colocar este diagrama dentro de details. No repetirlo en otra sección.>

<details>
<summary>Contratos y referencias</summary>

- <Contexto>: <contrato, evidencia o incertidumbre> (`archivo:línea` → `contexto:línea`).
- <Archivos y tests relevantes, sin un inventario exhaustivo del repositorio.>
- Flujos nuevos: <lista/ninguno>; actualizados: <lista/ninguno>; movimientos puros: <lista/ninguno>.
- <Equivalencia de movimientos, inferencias no observadas o validación pendiente, si aplica.>

</details>

## Cambios
1. <Qué cambia, cuándo y para quién. Conservar términos como retry, timeout o guard si son más claros.>
2. <Otro cambio deliberado; no repetir el resumen ni inventar cambios para llenar el formato.>

<Si hay cero cambios deliberados, decirlo y describir los efectos observables.>
<Decisión, limitación o riesgo importante: mantenerlo visible y mencionarlo una sola vez.>

## Validación
- `<revision>`: <tests ejecutados, resultado y counts; checks de lint/type/format observados.>
- <Smoke real: entorno, fecha, caso y resultado; solo si se ejecutó.>
- <Incertidumbre material: p. ej., A/B pequeño sin evidencia de mejora; no convertirlo en garantía.>

<details>
<summary>Comandos ejecutados</summary>

<Comandos exactos realmente ejecutados y resultados que no se hayan resumido arriba.>
<Tests vistos en red antes del fix, o indicar que no se comprobó.>
<Verificación Mermaid realizada y checks de sintaxis/render no disponibles.>
<Historial de validación por revisión, solo cuando aporta información.>

<Si hay correcciones tras review: autor/fecha/evidencia reales, claims retirados o acotados y estado de tests.>

</details>
````

## Long flow body section or authorized comment

Use this only for supplementary detail, not as the default visible description. Write the actual
body in Spanish unless another language was explicitly requested; the patterns below illustrate
diagram mechanics, not required wording or length. Never hide the primary diagram in this section.

````text
## Updated flow A: <trigger>

<Only for a revision: Revised after <reviewer's> review. <prior error and correction evidence>.>

**Before** (`<base revision/path:line>`): <one or two sentences>.
**After** (`<head revision/path:line>`): <one or two sentences>. Highlighted steps changed.

<fenced sequenceDiagram or flowchart>

Tests: `<test name>` (<assertion>; <seen red without fix, or not checked>).
Evidence: <automated test, real-env observation, or Inferred from code, not observed>.
````

## Structure pattern

`new` = added; `updated` = signature/behavior changed; `moved` = verified unchanged move.

```mermaid
classDiagram
    direction LR
    class RequestHandler {
        <<updated>>
        handle()
    }
    class RequestPolicy {
        <<new>>
        evaluate() Decision
    }
    class Decision {
        <<new>>
        Allow
        Reject
    }
    RequestHandler --> RequestPolicy : evaluates
    RequestPolicy --> Decision : returns
```

## One-hop pattern

Orange = changed boundary; dashed = unchanged one-hop context.

```mermaid
flowchart LR
    subgraph changed ["Changed boundary"]
        route["RequestHandler"]
        policy["RequestPolicy"]
        route --> policy
    end
    caller["Existing caller"]:::ctx --> route
    policy --> config["Existing policy configuration"]:::ctx
    route --> store["Existing repository"]:::ctx
    classDef ctx fill:none,stroke-dasharray:4 3
    style changed fill:#ffaa0040,stroke:#ffaa00
```

Follow with contracts for `caller`, `config`, and `store`, citing both sides of each boundary.

## Updated flow pattern

Before: `<base revision/path:line>` submitted every request to the repository.
After: `<head revision/path:line>` evaluates policy before saving. Orange = changed steps.

```mermaid
sequenceDiagram
    participant C as Caller
    participant H as RequestHandler
    participant P as RequestPolicy
    participant S as Repository
    C->>H: submit request
    rect rgba(255, 170, 0, 0.25)
        H->>P: evaluate request
        P-->>H: allow or reject
    end
    alt allowed
        H->>S: save request
        S-->>H: saved
        H-->>C: success
    else rejected
        rect rgba(255, 170, 0, 0.25)
            H-->>C: policy rejection
        end
    end
```

For before/after flowcharts, use separate subgraphs and highlight only the changed steps. These
patterns are syntax examples; their paths, contracts, and test evidence must come from the PR.
