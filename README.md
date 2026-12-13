# ai_operator_app

A Flutter example app that lets you operate it by chatting with an AI.

Built on [flutter_app_copilot](https://github.com/YousefShams/flutter_ai_operator), this app shows how an assistant can read and change app state, search data and navigate between screens from plain-language requests such as "turn on dark mode", "change my name to Maya" or "find me a coffee mug".

## Features

- **Agent chat screen** with a conversation history, plus a floating button on the main screen for sending a quick message without leaving the page.
- **Voice input** through the device speech recognizer (`speech_to_text`) for dictating messages.
- **Profile and settings actions:** read or update the profile name, email and date of birth, dark mode, the notification preference and the measurement unit (metric or imperial). Values are stored locally with `shared_preferences`.
- **Products catalog actions:** page through, search and open details for a hardcoded 30-item demo catalog.
- **Navigation actions:** the model can move between the Home, Profile, Settings and Products tabs and open product detail pages. The router state is passed to the model as live context with every request.
- **Provider-agnostic AI layer:** the package supports Gemini, OpenAI and Claude behind one `AIService` interface. This app is currently wired to Gemini.

## Tech stack

| Area | Choice |
| --- | --- |
| Framework | Flutter (Dart `^3.10.9`) |
| AI integration | [`flutter_app_copilot`](https://github.com/YousefShams/flutter_ai_operator) |
| State management | `flutter_bloc` (Cubits) |
| Navigation | `go_router` (bottom navigation via `StatefulShellRoute`) |
| Networking and errors | `dio`, `either_dart` |
| Local storage | `shared_preferences` |
| Voice input | `speech_to_text`, `permission_handler` |
| Markdown rendering | `flutter_markdown_plus` |

## How it works

1. `AppInitializer.initializeAI()` builds one `AIService` with `AIServiceFactory.create`, passing the provider, an API key, the list of function definitions and an action handler.
2. `AIFunctionsDefinitionsList` (in `lib/shared/ai/`) declares the functions the model may call, such as `getProfileName`, `setDarkMode`, `searchProducts` and the generic navigation tools.
3. `AiActionHandlerImpl` maps each model function call to a use case, which reads or writes through the app's repositories.
4. `AgentViewmodel` keeps the chat history and sends the conversation through `SendAiRequestUsecase`; the model's final reply is shown in the chat.

To expose a new capability, add an `AIFunctionName`, its definition in `shared/ai`, a use case, and a branch in the action handler.

## Project structure

```text
lib/
  main.dart                  App entry point
  core/                      Initialization, action handler, navigation,
                             storage, network and speech services
  modules/                   One folder per feature, each split into
    agent/                   domain / data / presentation
    home/  main/  products/  profile/  settings/
  shared/                    Theme, constants, reusable widgets, AI function list
test/                        Unit tests (action handler, preferences, agent viewmodel)
documentation/               Feature and integration guides
```

## Getting started

This app depends on the `flutter_app_copilot` package through a local path (`../flutter_ai_operator`), so clone both repositories side by side:

```sh
git clone https://github.com/YousefShams/flutter_ai_operator.git
git clone https://github.com/YousefShams/ai_operator_app.git
cd ai_operator_app
flutter pub get
```

The API key is read at build time from the `AI_API_KEY` compile-time variable. Because the app is wired to Gemini, use a Gemini API key:

```sh
flutter run --dart-define=AI_API_KEY=your_api_key
```

To use another provider, change the `provider` argument in `AppInitializer.initializeAI()` (in `lib/core/initializer/app_initializer.dart`) to `AIProvider.openAI` or `AIProvider.claude` and supply a key for that provider.

Run the tests with:

```sh
flutter test
```

## Usage

Open the agent from the Home screen or use the floating button, then try requests such as:

- "Turn dark mode on."
- "Set my name to Maya and my email to maya@example.com."
- "Switch the measurement unit to imperial."
- "Find products related to kitchen and open the first one."
- "Take me to the settings tab."

## Documentation

- [Extracting and publishing the AI package](documentation/ai-package-guide.md)
- [Integrating Gemma on device in Flutter](documentation/flutter-edge-ai-gemma.md)
- Feature notes: [AI providers](documentation/features/ai-providers.md), [main navigation](documentation/features/main-navigation.md), [products](documentation/features/products.md), [user preferences](documentation/features/user-preferences.md)
