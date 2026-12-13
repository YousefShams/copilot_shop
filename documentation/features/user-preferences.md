# User Preferences

## Purpose

Profile and Settings store small user preferences locally through
`UserPreferencesRepository`. Profile includes a name, email address, and date of
birth. Settings includes dark mode, a notification preference, and a preferred
measurement unit. The notification value is only saved locally; the app does
not request OS permissions or schedule notifications.

## Entry Points

- Profile tab: `lib/modules/profile/presentation/view/profile_page.dart`
- Settings tab: `lib/modules/settings/presentation/view/settings_page.dart`

## ViewModel

```dart
class ProfileViewModel {
  Future<void> setName(String name);
  Future<void> setEmail(String email);
  Future<void> setDateOfBirth(DateTime? dateOfBirth);
}

class SettingsViewModel {
  Future<void> setDarkMode(bool enabled);
  Future<void> setNotificationsEnabled(bool enabled);
  Future<void> setMeasurementUnit(MeasurementUnit unit);
}
```

- `setName()` — Saves a trimmed, non-empty profile name. This is called when the user submits the name field.
- `setEmail()` — Saves the profile email, or clears it when the field is blank. This is called when the user submits the email field.
- `setDateOfBirth()` — Saves or clears the date-only profile value. This is called after the date picker selection or when the user taps **Clear date**.
- `setDarkMode()` — Saves the theme preference. This is called when the dark mode switch changes.
- `setNotificationsEnabled()` — Saves the local notification preference. This is called when the notification switch changes.
- `setMeasurementUnit()` — Saves Metric or Imperial. This is called when the unit dropdown changes.

### State

- Profile state carries the saved name, email, and date of birth through initial, loading, loaded, and error states.
- Settings state carries the dark mode flag, notification flag, and measurement unit through initial, loading, loaded, and error states.
- A malformed stored date is surfaced through the Profile error state instead of being silently replaced with an empty value.

## How it connects to the UI

Each page creates its ViewModel with use cases backed by the shared
`UserPreferencesRepository`. The Profile page delegates its name and email
fields to text form components and its date selection to a date picker
component. Settings binds switches and the unit dropdown to ViewModel state.
Both pages show storage failures through the shared error snackbar.
The AI action definitions expose get/set calls for email, date of birth,
notifications, and measurement unit through the same use cases.

## User flow

1. User opens Profile → the ViewModel watches saved values → fields show local data.
2. User submits a name or email → the matching save use case writes SharedPreferences → the repository stream updates the field state.
3. User chooses or clears a date → the date is stored as `yyyy-MM-dd` → the Profile date state updates.
4. User changes a setting → its save use case writes SharedPreferences → the switch or dropdown reflects the stored value.
5. User asks the AI to read or update a preference → the function definition routes to `AiActionHandlerImpl` → the matching use case reads or saves the repository value.

## Important Files

- `lib/core/storage/app_preferences.dart` — owns SharedPreferences keys and primitive reads/writes.
- `lib/core/domain/repositories/user_preferences_repository.dart` — defines preference reads, watches, and writes.
- `lib/core/data/repositories/user_preferences_repository_impl.dart` — publishes updates after successful local writes.
- `lib/modules/profile/domain/usecases/` — owns Profile read/watch/write operations.
- `lib/modules/settings/domain/usecases/` — owns Settings watch/write operations.
- `lib/shared/ai/ai_functions_definitions_list.dart` and `lib/core/action_handler/ai_action_handler_impl.dart` — define and dispatch AI preference actions.
- `lib/shared/constants/app_strings.dart` — contains the new visible strings in the app's existing string catalog.

## Dependencies

- SharedPreferences is the local source of truth; no network API or cache fallback is involved.
- `MeasurementUnit` is a small domain enum; its persisted value is the enum name, with Metric as the default for missing or unknown values.
- Date of birth is persisted as a date-only ISO value, with no time or timezone semantics.

## Common Changes

- Add a preference key and primitive read/write methods in `AppPreferences`, then expose it through `UserPreferencesRepository` and its implementation.
- Add focused use cases for the feature, wire them into the page-created ViewModel, then expose state and callbacks through the page.
- Add visible copy to `AppStrings`; this project does not currently use generated localization resources.
- If notification delivery is added, connect the saved preference to a real notification capability and permission flow.

## Testing

- Recommended: test that each preference writes and emits its saved value, that blank email clears the saved email, and that a malformed stored date surfaces an error.
- Recommended: verify AI get/set actions read back the value they saved; malformed dates and unknown unit names should return argument errors.
- Recommended manual check: change each setting and profile field, leave the tab, return, and confirm the value persists.
- Tests were not added or run for this change.
