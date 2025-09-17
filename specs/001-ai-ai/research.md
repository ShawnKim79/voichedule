# Phase 0: Research & Decisions (Flutter)

## 1. Google Authentication
- **Decision**: Use the `google_sign_in` Flutter package.
- **Rationale**: It is the official Google-supported package for handling authentication. It provides a simple, cross-platform API for the OAuth 2.0 flow required for Google Calendar access.
- **Alternatives considered**: Manual implementation of OAuth 2.0. Rejected due to high complexity and security risks.

## 2. Speech-to-Text (STT)
- **Decision**: Utilize the `speech_to_text` Flutter package.
- **Rationale**: This package provides a simple interface to the native speech recognition services on both iOS and Android, fulfilling the requirement to use platform-native capabilities without writing platform-specific code.
- **Alternatives considered**: Third-party cloud-based STT services. Rejected to minimize dependencies and stick to native capabilities.

## 3. AI Integration for NLP
- **Decision**: Use the `google_generative_ai` package for Dart.
- **Rationale**: This is the official Google package for accessing the Gemini API from a Dart/Flutter application. It aligns with the user's explicit requirement to use Gemini.
- **Alternatives considered**: Other NLP models. Rejected as it contradicts the user's requirement.

## 4. Google Calendar API Integration
- **Decision**: Use the `googleapis` package, specifically `googleapis.calendar.v3`.
- **Rationale**: This is an auto-generated Dart client library for all Google APIs. Using it is the standard and most robust way to interact with the Google Calendar API from Flutter, ensuring type safety and proper API usage.
- **Alternatives considered**: Manual HTTP requests. Rejected due to the complexity of managing authentication, request building, and response parsing.