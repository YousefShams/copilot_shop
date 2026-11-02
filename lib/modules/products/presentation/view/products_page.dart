import 'package:ai_operator_app/core/initializer/app_initializer.dart';
import 'package:ai_operator_app/core/navigation/app_routes.dart';
import 'package:ai_operator_app/modules/products/domain/usecases/get_all_products_usecase.dart';
import 'package:ai_operator_app/modules/products/domain/usecases/search_products_usecase.dart';
import 'package:ai_operator_app/modules/products/presentation/view/components/products_catalog_header.dart';
import 'package:ai_operator_app/modules/products/presentation/view/components/products_list.dart';
import 'package:ai_operator_app/modules/products/presentation/view/components/products_search_field.dart';
import 'package:ai_operator_app/modules/products/presentation/viewmodel/products_state.dart';
import 'package:ai_operator_app/modules/products/presentation/viewmodel/products_viewmodel.dart';
import 'package:ai_operator_app/shared/components/app_snackbar.dart';
import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:ai_operator_app/shared/theme/app_sizes.dart';
import 'package:ai_operator_app/shared/theme/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = AppInitializer.productsRepository;
    return BlocProvider(
      create: (_) => ProductsViewModel(
        getAllProducts: GetAllProductsUseCase(repository),
        searchProducts: SearchProductsUseCase(repository),
      ),
      child: BlocConsumer<ProductsViewModel, ProductsState>(
        listener: (context, state) {
          final failure = state.failure;
          if (failure != null) {
            AppSnackBar.showError(context, failure.toString());
          }
        },
        builder: (context, state) {
          final viewModel = context.read<ProductsViewModel>();
          return Scaffold(
            appBar: AppBar(title: const Text(AppStrings.productsTitle)),
            body: SafeArea(
              top: false,
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSizes.maxContentWidth,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.defaultHorizontalPadding,
                          AppSpacing.defaultVerticalPadding,
                          AppSpacing.defaultHorizontalPadding,
                          AppSpacing.lg,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const ProductsCatalogHeader(),
                            const SizedBox(height: AppSpacing.lg),
                            ProductsSearchField(
                              query: state.query,
                              onChanged: viewModel.searchProducts,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            if (!state.isLoading || state.products.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.xs,
                                ),
                                child: Text(
                                  AppStrings.productsCatalogCount(
                                    state.products.length,
                                  ),
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (state.isLoading && state.products.isNotEmpty)
                        const LinearProgressIndicator(),
                      Expanded(
                        child: ProductsList(
                          state: state,
                          onProductSelected: (productId) => context.push(
                            AppRoutes.productDetails.replaceFirst(
                              AppRoutes.productDetailsParameter,
                              Uri.encodeComponent(productId),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
