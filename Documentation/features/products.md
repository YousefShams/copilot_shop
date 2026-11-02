# Products

## Purpose

Products presents a 30-item local catalog with icon-based product images, text
search, and a details page. The catalog is hardcoded for this demo and is not
persisted or fetched from a network.

## Entry Points

- Products tab: `lib/modules/products/presentation/view/products_page.dart`
- Product detail route: `/products/:productId`
- AI tools: `getProductsPage`, `searchProducts`, `getProductDetails`, and the generic navigation actions.

## ViewModel

```dart
class ProductsViewModel {
  ProductsState state;
  Future<void> loadProducts();
  Future<void> searchProducts(String query);
}

class ProductDetailsViewModel {
  ProductDetailsState state;
  Future<void> loadProduct(String productId);
}
```

- `loadProducts()` — Loads the first page (10 items) of the catalog. Called when the Products page is created and when the search field is cleared.
- `searchProducts()` — Resets to page 0 and loads the first page of matches for the query. Called as the user types in the search field.
- `loadMore()` — Appends the next page when the user scrolls near the end of the grid.
- `loadProduct()` — Loads one product by ID and publishes a not-found failure when there is no match. This is called when the details route is created.

### State

- `ProductsState` owns the loaded product list, total match count, current page index, search query, initial/more loading flags, and optional failure for the list page.
- `ProductDetailsState` owns the selected product, loading flag, and optional failure for the details page.
- ViewModels use a request ID for list searches so an older result cannot replace a newer query result.

## How it connects to the UI

The Products page creates its ViewModel with list and search use cases. Its
catalog header, result count, and search field sit above a responsive grid of
icon-led product cards. The search field sends text changes to the ViewModel,
and the grid renders the current results from state. Selecting a card pushes
the top-level details route with its product ID, covering the main shell and
bottom bar. The details page creates a separate ViewModel and presents the
product icon, name, price, and description or a loading/error state. The AI can
also push this route with `pushScreen` and a `pathParameters` value for
`productId`. Back returns to the Products tab.

## User flow

1. User opens Products → `loadProducts()` reads the first 10 catalog items → icon cards appear; scrolling loads more pages of 10.
2. User types in Search → `searchProducts()` resets pagination and loads the first page of matches.
3. User selects a card or asks the AI to open a product → `pushScreen` passes the product ID as a path parameter → the app pushes `/products/:productId` → details appear.
4. If a product ID is unknown → the repository returns `ProductNotFoundFailure` → the page shows an error state and snackbar.

## Important Files

- `lib/modules/products/domain/models/product.dart` — immutable product data and icon key.
- `lib/modules/products/data/datasources/hardcoded_products_data_source.dart` — source of truth for demo products.
- `lib/modules/products/domain/repositories/products_repository.dart` — list, search, and detail contract.
- `lib/modules/products/data/repositories/products_repository_impl.dart` — filters the source and resolves IDs.
- `lib/modules/products/domain/usecases/` — focused product list, search, and detail actions.
- `lib/modules/products/presentation/view/` — pages, responsive product cards,
  catalog header, and product details UI.
- `lib/shared/ai/ai_functions_definitions_list.dart` and `lib/core/action_handler/ai_action_handler_impl.dart` — register and dispatch product AI actions.

## Dependencies

- No network endpoint, local database, cache, or offline fallback is used. The hardcoded source is the full catalog source of truth.
- `ProductIcon` is domain catalog metadata; `product_icon_data.dart` maps it to Material icons for display.
- Product prices are fixed demo values in USD.
- `/products` is the Products tab. `/products/:productId` is a top-level pushed route outside the shell, not a tab root.

## Common Changes

- To add a demo product, add an immutable `Product` to `HardcodedProductsDataSource` and choose a `ProductIcon` handled by the presentation mapping.
- To change matching behavior, edit `ProductsRepositoryImpl.searchProducts`; an empty query returns the full catalog.
- To add an AI product operation, update `AIFunctionName`, `AIFunctionsDefinitionsList`, `AiActionHandlerImpl`, and the actions passed by `AppInitializer`.
- To open a detail page with AI, use `pushScreen` with `location: AppRoutes.productDetails` and `pathParameters: {'productId': id}`.
- If the catalog moves to a backend, keep the `ProductsRepository` contract and replace the hardcoded data source behind it.

## Testing

- Recommended: verify all catalog products load, search matches name and description case-insensitively, blank search returns all products, and unknown IDs produce a failure.
- Recommended manual check: open Products, search, open a result, and return to the list.
- Tests were not added or run for this change.

## Edge Cases

- Search with only whitespace is treated as a request for all products.
- An empty search result is valid data and is shown as an empty state.
- A missing product ID is an explicit failure rather than a placeholder product.
