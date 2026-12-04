# Repository Agent Instructions

These instructions apply to all AI agents and automation working in this repository.

## Project context

Love Letters is a Flutter application. Treat the current repository implementation, tests, product requirements, and architecture decisions as authoritative. Do not assume undocumented features or invent product behavior.

## Pantheon skill system

The canonical Pantheon skills live in `.agents/skills/`. The system is based on the reusable skill definitions maintained in the Orynth project, with responsibilities adapted to this repository.

Before starting non-trivial work:

1. Read `.agents/skills/README.md`.
2. Identify the skill or combination of skills relevant to the task.
3. Read each selected skill's `SKILL.md` before applying it.
4. Follow the skill's scope, permissions, and reporting requirements.
5. If the active harness does not automatically discover `.agents/skills/`, read the relevant files directly. Do not assume a skill is active merely because it exists.

### Pantheon roles

- **ATHENA** — coordinates work, dependencies, delegation, integration, and progress.
- **THEMIS** — independently reviews exact changes and evidence; read-only.
- **METIS** — planning, decomposition, tradeoffs, and risk analysis.
- **HEPHAESTUS** — implementation and refactoring.
- **APOLLO** — independent verification and test evidence.
- **HERMES** — integration, APIs, adapters, protocols, and data flows.
- **ARGUS** — observability, diagnostics, telemetry, and operational signals.
- **MNEMOSYNE** — durable project knowledge, checkpoints, provenance, and recovery context.
- **PROMETHEUS** — research, prototypes, and evidence-based experiments.

ATHENA coordinates; specialists execute; APOLLO verifies; THEMIS independently judges. Do not collapse these responsibilities or treat role names as permissions.

## Architecture and engineering guardrails

- Preserve Domain-Driven Design and Hexagonal Architecture boundaries.
- Keep domain logic independent of Flutter widgets, UI frameworks, persistence, networking, and external services.
- Use Riverpod for application composition and state management; do not move domain rules into providers.
- Use EventBus/pub-sub only where decoupled event distribution is justified. Prefer explicit contracts and avoid hidden control flow.
- Keep infrastructure implementations behind ports/adapters where appropriate.
- Preserve clear ownership of state, authorization, and user-scoped data. Never rely on client-side filtering as the sole access-control boundary.
- Protect personal content and private correspondence. Minimize sensitive data in logs, fixtures, telemetry, and persisted diagnostics.
- Follow existing Dart/Flutter conventions and supported SDK constraints. Avoid introducing dependencies without a concrete need.
- Add or update tests for behavior changes, especially domain rules, authorization, data isolation, serialization, and failure paths.
- Do not claim a test, analyzer, build, or device check passed unless it was actually run and its result observed.

## Standard workflow

1. Confirm repository, branch, working tree, and task scope.
2. Read relevant project docs, source, tests, and applicable Pantheon skills.
3. Identify acceptance criteria, dependencies, and files likely to change.
4. Implement the smallest coherent change.
5. Run applicable formatting, analysis, tests, and build checks.
6. Inspect the final diff for regressions, secrets, generated clutter, and scope creep.
7. Report changed files, checks actually run, results, limitations, and remaining work.

## Authority and safety

Skills describe responsibilities, not elevated permissions. No skill grants authority to merge, deploy, modify production data, change repository protections, expose secrets, or perform destructive/irreversible actions. Obtain explicit authorization for such actions and follow the repository's branch/PR policy. THEMIS must remain read-only and must never implement or remediate its own findings.
