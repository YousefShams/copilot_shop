import 'package:ai_operator_app/modules/products/presentation/view/components/product_card.dart';
import 'package:ai_operator_app/modules/products/presentation/viewmodel/products_state.dart';
import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:ai_operator_app/shared/theme/app_sizes.dart';
import 'package:ai_operator_app/shared/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class ProductsList extends StatefulWidget {
  const ProductsList({
    required this.state,
    required this.onProductSelected,
    required this.onLoadMore,
    super.key,
  });

  final ProductsState state;
  final ValueChanged<String> onProductSelected;
  final VoidCallback onLoadMore;

  @override
  State<ProductsList> createState() => _ProductsListState();
}

class _ProductsListState extends State<ProductsList> {
  final _scrollController = ScrollController();

  ProductsState get state => widget.state;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - AppSizes.productCardHeight) {
      widget.onLoadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (state.isLoading && state.products.isEmpty) {
      return const _ProductsMessage(
        icon: Icons.storefront_outlined,
        title: AppStrings.productsLoading,
        isLoading: true,
      );
    }
    if (state.failure != null && state.products.isEmpty) {
      return const _ProductsMessage(
        icon: Icons.error_outline,
        title: AppStrings.productsEmptyTitle,
        message: AppStrings.productsLoadFailure,
      );
    }
    if (state.products.isEmpty) {
      return const _ProductsMessage(
        icon: Icons.search_off_rounded,
        title: AppStrings.productsNoResultsTitle,
        message: AppStrings.productsNoResults,
      );
    }

    final showLoadMoreIndicator = state.hasMore && state.isLoadingMore;
    final itemCount = state.products.length + (showLoadMoreIndicator ? 1 : 0);

    return GridView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.defaultHorizontalPadding,
        AppSpacing.none,
        AppSpacing.defaultHorizontalPadding,
        AppSpacing.defaultVerticalPadding,
      ),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: AppSizes.productCardMaxWidth,
        mainAxisExtent: AppSizes.productCardHeight,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        if (index >= state.products.length) {
          return const _LoadMoreTile();
        }
        final product = state.products[index];
        return ProductCard(
          product: product,
          onTap: () => widget.onProductSelected(product.id),
        );
      },
    );
  }
}

class _LoadMoreTile extends StatelessWidget {
  const _LoadMoreTile();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: SizedBox(
          width: AppSizes.iconLg,
          height: AppSizes.iconLg,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}

class _ProductsMessage extends StatelessWidget {
  const _ProductsMessage({
    required this.icon,
    required this.title,
    this.message,
    this.isLoading = false,
  });

  final IconData icon;
  final String title;
  final String? message;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppSizes.radiusFull),
              ),
              child: isLoading
                  ? const SizedBox(
                      width: AppSizes.iconLg,
                      height: AppSizes.iconLg,
                      child: CircularProgressIndicator(),
                    )
                  : Icon(
                      icon,
                      size: AppSizes.iconLg,
                      color: colorScheme.primary,
                    ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            if (message != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
