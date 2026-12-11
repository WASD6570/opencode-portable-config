# Review brief examples

These are fictional, repository-neutral examples adapted from the backup's patterns. Paths,
revisions, tickets, counts, commands, and results below are illustrative, never evidence for a
current PR. Replace them with actual repository facts. Both examples omit empty optional sections.

## 1. Policy check with a post-review correction

````text
**TL;DR:** Reject requests that fail the existing policy before persistence. One active deliberate
behavior change. The caller-visible error contract is the main compatibility boundary.
**Review map first, diff second.**

## Review map

### Structure after the change

`updated` = behavior changed; `new` = added type.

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
    RequestHandler --> RequestPolicy : evaluates before save
```

### One hop out

Orange = changed boundary; dashed = unchanged context.

```mermaid
flowchart LR
    subgraph changed ["Changed boundary"]
        handler["RequestHandler"] --> policy["RequestPolicy"]
    end
    caller["SubmissionController"]:::ctx --> handler
    policy --> settings["Existing policy settings"]:::ctx
    handler --> store["RequestRepository"]:::ctx
    classDef ctx fill:none,stroke-dasharray:4 3
    style changed fill:#ffaa0040,stroke:#ffaa00
```

**Contracts this change relies on**

- `SubmissionController`: policy rejection uses the existing error response, not a transport
  failure (`src/RequestHandler.php:31` → `src/SubmissionController.php:42`). Covered by
  `rejects_ineligible_submission`; real-environment behavior not observed.
- `Existing policy settings`: eligibility is evaluated against the same loaded policy version
  (`src/RequestPolicy.php:18` → `src/PolicySettings.php:24`). Covered by `uses_loaded_policy`.
- `RequestRepository`: `save()` is the only write on this path and must not run after rejection
  (`src/RequestHandler.php:35` → `src/RequestRepository.php:20`). Covered by
  `rejection_does_not_persist`.

### Flows

- **New flows:** none.
- **Updated flows:** submit a request, below.
- **Pure moves, safe to skim:** none.

**Before** (`base-a:src/RequestHandler.php:24`): every submission reached `save()`.
**After** (`fix-b:src/RequestHandler.php:28`): policy runs first; rejection returns the existing
error shape without writing. Orange = changed steps.

```mermaid
sequenceDiagram
    participant C as SubmissionController
    participant H as RequestHandler
    participant P as RequestPolicy
    participant S as RequestRepository
    C->>H: submit
    rect rgba(255, 170, 0, 0.25)
        H->>P: evaluate
        P-->>H: allow or reject
    end
    alt allowed
        H->>S: save
        S-->>H: saved
        H-->>C: success
    else rejected
        rect rgba(255, 170, 0, 0.25)
            H-->>C: existing rejection error
        end
    end
```

Tests: `rejects_ineligible_submission`, `rejection_does_not_persist`, `uses_loaded_policy`.
`rejection_does_not_persist` was seen failing with the policy guard removed; the other tests were
not checked red without the fix. These observations are automated-test evidence, not a prod smoke.

### File map

| Area | File | Change |
| --- | --- | --- |
| Handler | `src/RequestHandler.php:28` | Evaluate policy before persistence |
| Policy | `src/RequestPolicy.php:12` | Encapsulate the existing policy conditions |
| Tests | `tests/SubmissionTest.php:18` | Allowed, rejected, and no-write cases |

## Behavior changes (deliberate)

1. Ineligible submissions return the existing rejection error before persistence. Affects callers
   that previously saved ineligible requests. Production-volume context is unavailable.
   Inferred from code and automated tests, not observed in production.

~~2. Rejection returns a new transport error.~~ **Withdrawn.** Review identified that callers
expect the existing rejection shape, which is now preserved.

## Review fixes (reviewer, 2026-10-08; caller contract and targeted test)

- Preserve the existing error response (`src/RequestHandler.php:31` →
  `src/SubmissionController.php:42`). `rejects_ineligible_submission` asserts that shape at `fix-b`.

## Validation

- Review-fix revision `fix-b`: `php artisan test --compact tests/SubmissionTest.php` — 3 passed,
  0 failed. `rejection_does_not_persist` failed when the guard was removed.
- Original revision `original-c`: same command — 2 passed; that result did not prove the caller
  error contract added during review.
- Mermaid syntax parsed locally. GitHub light/dark render check unavailable; legibility unverified.
````

## 2. Small non-runtime configuration change

One combined map is sufficient; no fictional runtime flow is added.

````text
**TL;DR:** Add the project's existing formatter to the pre-commit configuration. Zero deliberate
runtime behavior changes. Developer commits now invoke formatting checks.
**Review map first, diff second.**

## Review map

### Structure and one-hop context

Orange = updated configuration; dashed = unchanged direct consumers/dependencies.

```mermaid
flowchart LR
    hook["Existing pre-commit runner"]:::ctx --> config["Updated hook configuration"]
    config --> formatter["Existing formatter command"]:::ctx
    classDef ctx fill:none,stroke-dasharray:4 3
    style config fill:#ffaa0040,stroke:#ffaa00
```

**Contracts this change relies on**

- `Existing pre-commit runner`: reads hook entries from this configuration
  (`.hooks.yaml:12` → `scripts/pre-commit:8`); direct hook execution confirms discovery.
- `Existing formatter command`: nonzero exit means formatting needs attention
  (`.hooks.yaml:14` → `package.json:17`); the hook stops on a deliberately unformatted fixture.

### Flows

- **New flows:** not applicable to application runtime.
- **Updated flows:** not applicable to application runtime; developer tooling dependency above.
- **Pure moves, safe to skim:** none.

### File map

| Area | File | Change |
| --- | --- | --- |
| Developer tooling | `.hooks.yaml:12` | Invoke the existing formatter check |

## Behavior changes (deliberate)

None for application runtime. Observable side effect: developer commits run the existing format
check and stop if it fails.

## Validation

- `./scripts/pre-commit` at `tooling-a`: exit 0 on a formatted fixture, exit 1 on an unformatted
  fixture; the fixture was restored afterward.
- Mermaid preview rendered in light and dark mode; labels readable without zoom.
````
