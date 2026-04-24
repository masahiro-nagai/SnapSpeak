# AGENTS.md

## Project

SnapSpeak is a Flutter PoC app for learning English from everyday photos.

The app lets users:
1. choose a photo,
2. generate natural English expressions from the photo,
3. listen to the expression,
4. practice speaking or typing it,
5. save expression cards for later review.

## Language

All user-facing Japanese explanations should be written in natural Japanese.
Code comments may be English or Japanese, but keep them concise.

## Development Priorities

1. Keep the app runnable at every step.
2. Prefer simple Flutter architecture for the PoC.
3. Do not over-engineer state management.
4. Keep external API calls behind service classes.
5. Always provide mock fallback data.
6. Never hard-code API keys or secrets.
7. Prefer clear, beginner-friendly UI over complex design.

## Architecture

Use this rough structure:

lib/
  models/
  services/
  screens/
  widgets/
  utils/

Services:
- GeminiService
- MockGeminiService
- TtsService
- SpeechEvaluationService
- LocalStorageService

## MVP Scope

Implement:
- photo selection
- optional context input
- expression card generation
- expression detail
- text-based speaking practice fallback
- simple scoring
- history
- favorite toggle

Do not implement yet:
- real-time shadowing
- spaced repetition
- gamification
- vector search
- full Supabase integration
- Vertex AI Vector Search
- advanced analytics

## API Policy

- Use `.env` for API keys.
- Provide `.env.example`.
- If no API key exists, automatically use mock mode.
- Do not print secrets in logs.
- API errors should show friendly messages, not stack traces.

## UI Policy

- One screen, one purpose.
- English expression should be visually prominent.
- Japanese explanation should support learning without overwhelming the user.
- Use large buttons and cards.
- Keep the color palette calm and simple.

## Done Criteria

Before finishing a task:
- Run `flutter analyze` when possible.
- Confirm the app can start.
- Summarize changed files.
- Summarize how to test manually.
