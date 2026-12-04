# Pantheon Skills

Pantheon is a set of reusable engineering roles adapted from the Orynth project's skill system. Skill names are mnemonic identities, not hard-coded agent implementations. A harness may invoke a skill directly or assign it to a separate agent.

## Core coordination and review roles

| Skill | Responsibility | Invoke when |
|---|---|---|
| [ATHENA](athena-coordination/SKILL.md) | Coordination and integrated delivery | Work spans multiple steps, contributors, or dependencies |
| [THEMIS](themis-independent-pr-review/SKILL.md) | Independent read-only review | A substantial change needs adversarial review |

## Specialist roles

| Skill | Responsibility | Invoke when |
|---|---|---|
| [METIS](metis-planning/SKILL.md) | Planning and strategy | Decomposition, sequencing, options, risks |
| [HEPHAESTUS](hephaestus-engineering/SKILL.md) | Engineering and implementation | Coding, refactoring, tests, configuration |
| [APOLLO](apollo-verification/SKILL.md) | Verification and evidence | Acceptance checks, tests, builds, quality evidence |
| [HERMES](hermes-integration/SKILL.md) | Integration and interoperability | APIs, persistence, providers, adapters, event flows |
| [ARGUS](argus-observability/SKILL.md) | Observability and diagnostics | Logging, telemetry, health, performance, failure signals |
| [MNEMOSYNE](mnemosyne-memory/SKILL.md) | Memory and lineage | Decisions, checkpoints, provenance, recovery |
| [PROMETHEUS](prometheus-research/SKILL.md) | Research and experimentation | Technology evaluation, standards, prototypes, hypotheses |

## Operating relationship

ATHENA owns coordination and integration accountability. Specialists execute bounded assignments. APOLLO independently verifies evidence. THEMIS independently judges the exact change and remains read-only. Do not spawn agents for every task; use the smallest set of roles that materially improves the result.

## Skill format and portability

Each skill is a directory containing a `SKILL.md` with YAML frontmatter (`name` and `description`) followed by its instructions. This follows the open Agent Skills format. `.agents/skills/` is the canonical source of truth for this repository.

Harness discovery conventions differ. If a harness does not discover this directory automatically, point it to the relevant `SKILL.md` or add a thin harness-specific adapter. Keep skill content canonical here; do not maintain divergent copies.

## Repository-specific application

Apply the skills in the context of this Flutter/Dart application and the architecture guardrails in the root `AGENTS.md`. Orynth-specific runtime and IEC instructions are intentionally not carried over.
