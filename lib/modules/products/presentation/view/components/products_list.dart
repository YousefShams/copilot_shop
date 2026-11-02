import 'package:ai_operator_app/modules/products/presentation/view/components/product_card.dart';
import 'package:ai_operator_app/modules/products/presentation/viewmodel/products_state.dart';
import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:ai_operator_app/shared/theme/app_sizes.dart';
import 'package:ai_operator_app/shared/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class ProductsList extends StatelessWidget {
  const ProductsList({
    required this.state,
    required this.onProductSelected,
    super.key,
  });

  final ProductsState state;
  final ValueChanged<String> onProductSelected;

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

    return GridView.builder(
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
      itemCount: state.products.length,
      itemBuilder: (context, index) {
        final product = state.products[index];
        return ProductCard(
          product: product,
          onTap: () => onProductSelected(product.id),
        );
      },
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
