# Tasks: AI-Powered Voice Scheduling for Google Calendar (Flutter)

**Input**: Design documents from `/specs/001-ai-ai/`
**Prerequisites**: plan.md, research.md, data-model.md, contracts/

## Phase 3.1: Setup
- [x] T001 Run `flutter create voichedule` to generate the project structure.
- [x] T002 Add dependencies to `pubspec.yaml`: `google_sign_in`, `speech_to_text`, `google_generative_ai`, `googleapis`, `flutter_bloc`, `equatable`.
- [x] T003 [P] Configure iOS project settings for Google Sign-In and microphone access in `ios/Runner/Info.plist`.
- [x] T004 [P] Configure Android project settings for Google Sign-In in `android/app/build.gradle` and `android/app/src/main/AndroidManifest.xml`.
- [x] T005 [P] Set up analysis options in `analysis_options.yaml` for strict linting.

## Phase 3.2: Tests First (TDD) ⚠️ MUST COMPLETE BEFORE 3.3
**CRITICAL: These tests MUST be written and MUST FAIL before ANY implementation**
- [x] T006 [P] Create a widget test `schedule_screen_test.dart` in `test/ui/` that verifies a `ScheduleScreen` widget exists with a microphone button. The test should fail as the screen doesn't exist yet.
- [x] T007 [P] Create a BLoC test `schedule_bloc_test.dart` in `test/blocs/` to test the contract of the `ScheduleBloc`. It should test that a `ProcessVoiceCommand` event triggers a state change. The test will fail as the BLoC doesn't exist.
- [x] T008 [P] Create an integration test `full_schedule_flow_test.dart` in `integration_test/` that simulates the full user flow from tapping the mic button to seeing a confirmation, mocking all external service calls.

## Phase 3.3: Core Implementation (ONLY after tests are failing)
- [x] T009 [P] Implement the `User.dart`, `VoiceCommand.dart`, and `CalendarEntry.dart` data classes in `lib/models/` based on `data-model.md`.
- [x] T010 [P] Implement `GoogleAuthService.dart` in `lib/services/` to wrap the `google_sign_in` package.
- [x] T011 [P] Implement `SpeechRecognitionService.dart` in `lib/services/` to wrap the `speech_to_text` package.
- [x] T012 Implement `GeminiParsingService.dart` in `lib/services/` to call the Gemini API via the `google_generative_ai` package.
- [x] T013 Implement `CalendarService.dart` in `lib/services/` to interact with the Google Calendar API via the `googleapis` package.
- [x] T014 Implement the `ScheduleEvent` and `ScheduleState` classes in `lib/blocs/schedule_bloc.dart`.
- [x] T015 Implement the `ScheduleBloc` in `lib/blocs/schedule_bloc.dart`. It will orchestrate the services to process voice commands.

## Phase 3.4: Integration
- [ ] T016 Implement the `ScheduleScreen.dart` widget in `lib/ui/screens/`. It will contain the UI elements and interact with the `ScheduleBloc`.
- [ ] T017 Implement the `main.dart` file to provide the `ScheduleBloc` and set up the home screen.
- [ ] T018 Connect the `ScheduleScreen` to the `ScheduleBloc`, so that tapping the microphone button adds a `ProcessVoiceCommand` event to the BLoC.

## Phase 3.5: Polish
- [ ] T019 [P] Add unit tests for `GeminiParsingService.dart` in `test/services/`.
- [ ] T020 [P] Add unit tests for `CalendarService.dart` in `test/services/`.
- [ ] T021 [P] Add detailed logging to all services and the `ScheduleBloc`.
- [ ] T022 Manually run through the scenarios in `quickstart.md` on both an iOS Simulator and Android Emulator to confirm end-to-end functionality.

## Dependencies
- Setup (T001-T005) must be done first.
- Tests (T006-T008) must be completed before Core Implementation (T009-T015).
- T009 (Models) must be completed before T012, T013, T015.
- T010, T011, T012, T013 must be completed before T015.
- Core Implementation (T009-T015) must be completed before Integration (T016-T018).

## Parallel Example
```
# The following setup and test tasks can be run in parallel:
Task: "T003 [P] Configure iOS project settings..."
Task: "T004 [P] Configure Android project settings..."
Task: "T006 [P] Create a widget test schedule_screen_test.dart..."
Task: "T007 [P] Create a BLoC test schedule_bloc_test.dart..."
```