# Main Navigation

## Purpose

The app uses a bottom navigation bar for Home, Profile, Settings, and Products.
Those pages live in a `StatefulShellRoute.indexedStack`, so each tab keeps its
widget tree while the user switches tabs. The Agent screen is a full-screen
route outside the shell.

## Entry Points

- Router: `lib/core/navigation/app_router.dart`
- Shell UI and tab selection: `lib/modules/main/presentation/view/main_page.dart`
- Route paths and tab order: `lib/core/navigation/app_routes.dart`
- Product list and detail routes: `lib/modules/products/presentation/view/`

## Flow

1. `MaterialApp.router` in `lib/main.dart` uses `appRouter`.
2. `appRouter` declares four shell branches in this order: `/home`, `/profile`, `/settings`, and `/products`.
3. `MainPage` renders the four matching destinations. A tap calls `goBranch(index, initialLocation: index == currentIndex)`, so tapping the active tab returns to its root page.
4. `/products/:productId` is a top-level route outside the shell. Selecting a product pushes a separate details page and hides the bottom navigation bar; Back returns to the Products tab.
5. `/agent` is also outside the shell, so opening Agent hides the bottom navigation bar.
6. AI navigation uses the same router. Product tools can read or search catalog data, and `navigatePush` can open a product detail route with `pathParameters`.

## Important Files

- `lib/core/navigation/app_router.dart` — owns route and shell branch declarations.
- `lib/core/navigation/app_routes.dart` — owns path strings and the ordered tab path list.
- `lib/modules/main/presentation/view/main_page.dart` — owns the navigation bar and branch switching.
- `lib/modules/products/presentation/view/products_page.dart` — owns catalog search and product selection.
- `lib/modules/products/presentation/view/product_details_page.dart` — owns the product detail entry point.
- `lib/core/domain/usecases/navigate_usecase.dart` — routes tab paths through `go` and non-tab paths through the requested stack operation.

## Dependencies

- Navigation bar height uses `AppSizes.bottomNavHeight`.
- Tab labels use `AppStrings`.
- AI navigation choices use `AIFunctionsDefinitionsList`.
- The product detail page loads data through the product repository and use case; route state carries only the product ID.

## Common Changes

- **Add a tab:** add a `StatefulShellBranch`, add a `NavigationDestination` at the same index, add the path to `AppRoutes.tabs` in branch order, and include it in the AI route choices.
- **Add a full-screen detail route:** declare it beside the shell route and push it from the tab page. Keep dynamic detail routes out of `AppRoutes.tabs` so `NavigateUseCase` treats them as normal stack routes.
- **Make a screen full-screen:** declare its `GoRoute` outside the shell.
- **Keep branch and destination order in sync:** branch order is Home, Profile, Settings, Products.

## Edge Cases

- Never push or replace onto a tab root. A tab uses the shell's page key; pushing the root can duplicate that key and crash the Navigator. `NavigateUseCase` sends tab paths through `go`.
- Product detail IDs come from the route path, and a missing or unknown ID produces a visible product failure. Details appear above the shell, so the tab bar stays hidden until Back returns to the tab.
- AI can navigate to the Products tab, query details by ID, and push a product detail route with `navigatePush` plus the matching `pathParameters` map.

## Testing

- Recommended: check each tab switch and that switching away and back preserves its page state.
- Recommended: open a product, return to the Products tab, and confirm the list remains available.
- Recommended: open Agent, then return to the previously selected tab.
- Tests were not added or run for this change.
