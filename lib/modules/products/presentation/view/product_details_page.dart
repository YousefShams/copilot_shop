import 'package:ai_operator_app/core/initializer/app_initializer.dart';
import 'package:ai_operator_app/modules/products/domain/usecases/get_product_details_usecase.dart';
import 'package:ai_operator_app/modules/products/presentation/view/components/product_details_content.dart';
import 'package:ai_operator_app/modules/products/presentation/viewmodel/product_details_state.dart';
import 'package:ai_operator_app/modules/products/presentation/viewmodel/product_details_viewmodel.dart';
import 'package:ai_operator_app/shared/components/app_snackbar.dart';
import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:ai_operator_app/shared/theme/app_sizes.dart';
import 'package:ai_operator_app/shared/theme/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({required this.productId, super.key});

  final String productId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductDetailsViewModel(
        getProductDetails: GetProductDetailsUseCase(
          AppInitializer.productsRepository,
        ),
        productId: productId,
      ),
      child: BlocConsumer<ProductDetailsViewModel, ProductDetailsState>(
        listener: (context, state) {
          final failure = state.failure;
          if (failure != null) {
            AppSnackBar.showError(context, failure.toString());
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: const Text(AppStrings.productDetailsTitle)),
            body: switch (state) {
              ProductDetailsState(isLoading: true) => const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: AppSpacing.lg),
                    Text(AppStrings.productsLoading),
                  ],
                ),
              ),
              ProductDetailsState(product: final product?) =>
                ProductDetailsContent(product: product),
              _ => Center(
                child: Padding(
                  padding: const EdgeInsets.all(
                    AppSpacing.defaultHorizontalPadding,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: AppSizes.iconXl,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const Text(
                        AppStrings.productsLoadFailure,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            },
          );
        },
      ),
    );
  }
}
