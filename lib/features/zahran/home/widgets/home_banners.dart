import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../controller/slider_product_cubit.dart';
import '../model/slider_product_model.dart';

class HomeBanners extends StatelessWidget {
  const HomeBanners({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SliderProductCubit()..getSliderImages(),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: BlocBuilder<SliderProductCubit, SliderProductState>(
          builder: (context, state) {
            if (state is SliderProductLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is SliderProductFailure) {
              return Center(
                child: Text(state.message),
              );
            }

            if (state is! SliderProductSuccess) {
              return const SizedBox();
            }

            final List<Brand> brands = state.brands;

            if (brands.isEmpty) {
              return const Center(
                child: Text('No Images'),
              );
            }

            return Column(
              children: [
                _buildImage(
                  brands[0].image ?? '',
                  150.h,
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Expanded(
                      child: _buildImage(
                        brands.length > 1
                            ? brands[1].image ?? ''
                            : '',
                        120.h,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: _buildImage(
                        brands.length > 2
                            ? brands[2].image ?? ''
                            : '',
                        120.h,
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildImage(String imageUrl, double height) {
    if (imageUrl.isEmpty) {
      return Container(
        height: height,
        color: Colors.grey.shade300,
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        imageUrl,
        width: double.infinity,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) {
          return Container(
            height: height,
            color: Colors.grey.shade300,
            alignment: Alignment.center,
            child: const Icon(Icons.broken_image),
          );
        },
      ),
    );
  }
}