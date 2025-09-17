# Data Model

This document outlines the key data entities for the AI-Powered Voice Scheduling feature, based on the feature specification.

## 1. User
- **Description**: Represents the individual using the application.
- **Fields**:
  - `google_id`: (String) The unique identifier provided by Google Sign-In.
  - `email`: (String) The user's primary Google email address.
  - `oauth_token`: (String, Securely Stored) The OAuth 2.0 token required to make API calls on the user's behalf.
- **Relationships**: A user has many Calendar Entries.

## 2. VoiceCommand
- **Description**: Represents the raw voice input from the user, captured for processing.
- **Fields**:
  - `id`: (UUID) Unique identifier for the command.
  - `user_id`: (String) Foreign key linking to the User.
  - `raw_text`: (String) The transcribed text from the device's STT service.
  - `timestamp`: (DateTime) When the command was recorded.
- **State**: `[unprocessed, processing, processed, failed]`

## 3. CalendarEntry
- **Description**: The structured data extracted from a `VoiceCommand` by the Gemini API, ready to be sent to the Google Calendar API.
- **Fields**:
  - `id`: (UUID) Unique identifier for the entry.
  - `command_id`: (UUID) Foreign key linking to the `VoiceCommand`.
  - `type`: (Enum) The type of entry to create. Values: `EVENT`, `TASK`.
  - `title`: (String) The title of the event or task (e.g., "Team Meeting").
  - `start_time`: (DateTime) The scheduled start date and time.
  - `end_time`: (DateTime, Optional) The scheduled end date and time. For tasks, this may be null.
- **Validation**:
  - `title` must not be empty.
  - `start_time` must be a valid future or present datetime.
  - `type` must be either `EVENT` or `TASK`.
