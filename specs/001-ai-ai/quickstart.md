# Quickstart & Validation

This guide provides the steps to validate that the AI-Powered Voice Scheduling feature is working correctly, based on the primary user stories.

## Prerequisites
- The Voichedule application is installed on a mobile device or emulator/simulator.
- The user is logged into the application with a valid Google account.
- The application has been granted microphone and Google Calendar access permissions.

## Validation Scenarios

### Scenario 1: Create a Standard Event
1.  **Action**: Tap the microphone icon in the app to activate voice capture.
2.  **Speak**: "내일 오후 3시에 팀 회의 잡아줘" (Schedule a team meeting for tomorrow at 3 PM).
3.  **Observe**: The application displays a confirmation message like "Event '팀 회의' created for tomorrow at 3:00 PM".
4.  **Verify**: Open the Google Calendar app for the authenticated user. Confirm that a new event named "팀 회의" exists on the following day at 3:00 PM.

### Scenario 2: Create a Task
1.  **Action**: Tap the microphone icon in the app.
2.  **Speak**: "다음 주 월요일에 '프로젝트 보고서 제출' 할일 추가해줘" (Add a task 'Submit project report' for next Monday).
3.  **Observe**: The app displays a confirmation message like "Task '프로젝트 보고서 제출' created for next Monday".
4.  **Verify**: Open Google Calendar and navigate to the "Tasks" list. Confirm that a new task named "프로젝트 보고서 제출" exists and is due on the upcoming Monday.

### Scenario 3: Handle Ambiguous Input
1.  **Action**: Tap the microphone icon in the app.
2.  **Speak**: "회의 잡아줘" (Schedule a meeting).
3.  **Observe**: The application should respond with a clarifying question, such as "What time is the meeting?" or display an error message indicating more information is needed.
4.  **Verify**: The system correctly identifies the missing information (date/time) and prompts the user for it instead of failing silently or creating an incorrect entry.