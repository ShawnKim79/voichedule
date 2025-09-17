# Implementation Plan: AI-Powered Voice Scheduling for Google Calendar


**Branch**: `001-ai-ai` | **Date**: 2025-09-15 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `C:\source_code\voichedule\specs\001-ai-ai\spec.md`

## Execution Flow (/plan command scope)
```
1. Load feature spec from Input path
   → If not found: ERROR "No feature spec at {path}"
2. Fill Technical Context (scan for NEEDS CLARIFICATION)
   → Detect Project Type from context (web=frontend+backend, mobile=app+api)
   → Set Structure Decision based on project type
3. Evaluate Constitution Check section below
   → If violations exist: Document in Complexity Tracking
   → If no justification possible: ERROR "Simplify approach first"
   → Update Progress Tracking: Initial Constitution Check
4. Execute Phase 0 → research.md
   → If NEEDS CLARIFICATION remain: ERROR "Resolve unknowns"
5. Execute Phase 1 → contracts, data-model.md, quickstart.md, agent-specific template file (e.g., `CLAUDE.md` for Claude Code, `.github/copilot-instructions.md` for GitHub Copilot, or `GEMINI.md` for Gemini CLI).
6. Re-evaluate Constitution Check section
   → If new violations: Refactor design, return to Phase 1
   → Update Progress Tracking: Post-Design Constitution Check
7. Plan Phase 2 → Describe task generation approach (DO NOT create tasks.md)
8. STOP - Ready for /tasks command
```

**IMPORTANT**: The /plan command STOPS at step 7. Phases 2-4 are executed by other commands:
- Phase 2: /tasks command creates tasks.md
- Phase 3-4: Implementation execution (manual or via tools)

## Summary
This plan outlines the implementation of a cross-platform AI-powered voice scheduling application using Flutter. The application will capture user voice commands, use the Google Gemini API to parse the command, and create events or tasks in the user's Google Calendar. The user will authenticate using their Google account.

## Technical Context
**Language/Version**: Dart (with Flutter)
**Primary Dependencies**: `google_sign_in`, `speech_to_text`, `google_generative_ai`, `googleapis`, `flutter_bloc`.
**Storage**: N/A (data is stored directly in Google Calendar).
**Testing**: `flutter_test` (for unit and widget tests), `integration_test`.
**Target Platform**: Android, iOS
**Project Type**: Mobile
**Performance Goals**: Voice command processing should feel near-instantaneous (<2 seconds from speech end to confirmation).
**Constraints**: The application requires an active internet connection to communicate with Google services.
**Scale/Scope**: Single-user application, scope limited to creating events and tasks.

## Constitution Check
*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

**Simplicity**:
- Projects: 1 (Flutter App)
- Using framework directly? Yes
- Single data model? Yes
- Avoiding patterns? Yes, will use BLoC for state management which is a standard pattern.

**Architecture**:
- EVERY feature as library? Yes, core logic will be separated from UI.
- Libraries listed: `core_logic` (handles API interactions), `app` (UI and BLoC state management)
- CLI per library: N/A for mobile app
- Library docs: N/A

**Testing (NON-NEGOTIABLE)**:
- RED-GREEN-Refactor cycle enforced? Yes
- Git commits show tests before implementation? Yes
- Order: Contract→Integration→E2E→Unit strictly followed? Yes
- Real dependencies used? No, will use mocks for external APIs (Gemini, Calendar) in unit/widget tests.
- Integration tests for: new libraries, contract changes, shared schemas? Yes
- FORBIDDEN: Implementation before test, skipping RED phase. Yes

**Observability**:
- Structured logging included? Yes, using a standard logging package.
- Frontend logs → backend? N/A
- Error context sufficient? Yes

**Versioning**:
- Version number assigned? 1.0.0
- BUILD increments on every change? Yes
- Breaking changes handled? N/A for initial version.

## Project Structure

### Documentation (this feature)
```
specs/001-ai-ai/
├── plan.md              # This file (/plan command output)
├── research.md          # Phase 0 output (/plan command)
├── data-model.md        # Phase 1 output (/plan command)
├── quickstart.md        # Phase 1 output (/plan command)
├── contracts/           # Phase 1 output (/plan command)
│   └── api.yaml
└── tasks.md             # Phase 2 output (/tasks command - NOT created by /plan)
```

### Source Code (repository root)
```
# Standard Flutter Project Structure
lib/
├── main.dart
├── blocs/
├── models/
├── services/
└── ui/
    └── screens/

test/
├── blocs/
├── models/
└── services/

integration_test/
```

**Structure Decision**: Standard Flutter project structure.

## Phase 0: Outline & Research
Completed. See [research.md](./research.md) for details.

## Phase 1: Design & Contracts
Completed. See [data-model.md](./data-model.md), [contracts/api.yaml](./contracts/api.yaml), and [quickstart.md](./quickstart.md).

## Phase 2: Task Planning Approach
*This section describes what the /tasks command will do - DO NOT execute during /plan*

**Task Generation Strategy**:
- Load `/templates/tasks-template.md` as base
- Generate tasks from Phase 1 design docs (contracts, data model, quickstart)
- Each contract → contract test task [P]
- Each entity → model creation task [P] 
- Each user story → integration test task
- Implementation tasks to make tests pass

**Ordering Strategy**:
- TDD order: Tests before implementation 
- Dependency order: Models before services before UI
- Mark [P] for parallel execution (independent files)

**Estimated Output**: 25-30 numbered, ordered tasks in tasks.md

**IMPORTANT**: This phase is executed by the /tasks command, NOT by /plan

## Phase 3+: Future Implementation
*These phases are beyond the scope of the /plan command*

**Phase 3**: Task execution (/tasks command creates tasks.md)  
**Phase 4**: Implementation (execute tasks.md following constitutional principles)  
**Phase 5**: Validation (run tests, execute quickstart.md, performance validation)

## Complexity Tracking
*Fill ONLY if Constitution Check has violations that must be justified*

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| N/A       | N/A        | N/A                                 |


## Progress Tracking
*This checklist is updated during execution flow*

**Phase Status**:
- [x] Phase 0: Research complete (/plan command)
- [x] Phase 1: Design complete (/plan command)
- [x] Phase 2: Task planning complete (/plan command - describe approach only)
- [ ] Phase 3: Tasks generated (/tasks command)
- [ ] Phase 4: Implementation complete
- [ ] Phase 5: Validation passed

**Gate Status**:
- [x] Initial Constitution Check: PASS
- [x] Post-Design Constitution Check: PASS
- [x] All NEEDS CLARIFICATION resolved
- [ ] Complexity deviations documented

---
*Based on Constitution v2.1.1 - See `/memory/constitution.md`*