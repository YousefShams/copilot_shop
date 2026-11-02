# Main Navigation

## Purpose

The app uses a bottom navigation bar for Home, Profile, Settings, and Products.
Those pages live in a `StatefulShellRoute.indexedStack`, so each tab keeps its
widget tree while the user switches tabs. The Agent screen is a full-screen
route outside the shell.

## Entry Points

- Router: `lib/core/navigation/app_router.dart`
- Shell UI and tab selection: `lib/modules/main/presentation/view/main_page.dart`
- Route paths: `lib/core/navigation/app_routes.dart`
- Product list and detail routes: `lib/modules/products/presentation/view/`

## Flow

1. `MaterialApp.router` in `lib/main.dart` uses `appRouter`.
2. `appRouter` declares four shell branches in this order: `/home`, `/profile`, `/settings`, and `/products`.
3. `MainPage` renders the four matching destinations. A tap calls `goBranch(index, initialLocation: index == currentIndex)`, so tapping the active tab returns to its root page.
4. `/products/:productId` is a top-level route outside the shell. Selecting a product pushes a separate details page and hides the bottom navigation bar; Back returns to the Products tab.
5. `/agent` is also outside the shell. `HomePage` pushes it with `context.push`, which covers the shell and hides the nav bar.
6. AI navigation (`GoRouterNavigationAction` from the `flutter_app_copilot` package, registered in `AppInitializer`) uses the same `appRouter`, so `go('/profile')` selects the Profile tab. Its four tools are added in `AIFunctionsDefinitionsList` with `navigationFunctionDefinitions`. Product tools can read or search catalog data, and `pushScreen` can open a product detail route with `pathParameters`.

## Important Files

- `lib/core/navigation/app_router.dart` — owns route and shell branch declarations.
- `lib/core/navigation/app_routes.dart` — owns path strings.
- `lib/modules/main/presentation/view/main_page.dart` — owns the navigation bar and branch switching.
- `lib/modules/products/presentation/view/products_page.dart` — owns catalog search and product selection.
- `lib/modules/products/presentation/view/product_details_page.dart` — owns the product detail entry point.
- `lib/shared/ai/ai_functions_definitions_list.dart` — owns the routes the AI may open.

## Dependencies

- Navigation bar height uses `AppSizes.bottomNavHeight`.
- Tab labels use `AppStrings`.
- AI navigation choices use `AIFunctionsDefinitionsList`.
- The product detail page loads data through the product repository and use case; route state carries only the product ID.

## Common Changes

- **Add a tab:** add a `StatefulShellBranch` in `app_router.dart`, add a `NavigationDestination` in the same position in `main_page.dart`, add the path to `AppRoutes`, and add it to `_routePaths` in `AIFunctionsDefinitionsList` so the AI can open it. Then update the navigation tests.
- **Add a full-screen detail route:** declare it beside the shell route, push it from the tab page, and add it to `_routePaths` if the AI should open it.
- **Make a screen full screen (no nav bar):** declare its `GoRoute` at the top level, outside the `StatefulShellRoute`.
- **Keep branch order and destination order in sync:** branch order is Home, Profile, Settings, Products.

## Edge Cases

- **Never push or replace onto a tab:** a tab lives in the shell, and the shell's page key is derived from the route object. Pushing a tab route on top of a page that was itself pushed (for example, the agent opened from Home) puts the shell's key on the stack twice and throws `!keyReservation.contains(key)`. `GoRouterNavigationAction` handles this: it reads the router configuration and sends any location inside the `StatefulShellRoute` through `go`, so no tab list has to be kept in sync. `go` and `replace` were also checked; `go` is safe, and `replace` from the agent is safe because the agent leaves the stack. Keep this in mind for any new push call.
- **Profile name stays in sync:** `WatchProfileNameUseCase` exposes `UserPreferencesRepository.watchProfileName()`. `ProfileViewModel` subscribes for the life of the tab.
- **Dark mode stays in sync:** `WatchDarkModeUseCase` exposes `UserPreferencesRepository.watchDarkModeEnabled()`. `SettingsViewModel` subscribes the same way. `SetDarkModeUseCase` still updates `appThemeMode` when the value is saved.
- **Agent back behavior:** the agent route sits on the root navigator, so Back returns to the tab that was open.
- **AI `go('/agent')`:** replaces the whole stack, so the agent page has no back button. This predates the shell.
- **Product details:** IDs come from the route path, and a missing or unknown ID produces a visible product failure. Details appear above the shell, so the tab bar stays hidden until Back returns to the tab. The AI can push a detail route with `pushScreen` plus the matching `pathParameters` map.

## Testing

- Handler tests: `test/core/action_handler/navigation_actions_test.dart` checks that the navigation tools are registered, that every route the model may open exists in `appRouter`, and that bad arguments come back as a `NavigationFailure`. Navigation behavior itself (including pushing a tab while the agent is open) is tested in the package, in `test/go_router_navigation_action_test.dart`.
- Run with `flutter test test/core`.
- Manual check:
  - Switch tabs and confirm each tab keeps its state.
  - Open Agent from Home and confirm there is no nav bar.
  - Press Back from Agent and confirm you return to Home.
  - Ask the agent to open Profile and confirm the Profile tab is selected.
  - Open a product, return to the Products tab, and confirm the list remains available.

## Notes

- The "Go to home" buttons on Profile and Settings were removed because the nav bar replaces them.
- `AppRoutes` is the single source of route path strings, and the AI route list reads from it.
