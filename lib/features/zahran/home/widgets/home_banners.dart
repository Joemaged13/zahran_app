import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../controller/slider_product_cubit.dart';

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
              return SizedBox(
                width: double.infinity,
                height: 282.h,
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }

            final images =
                state is SliderProductSuccess ? state.sliders : <String>[];

            return Column(
              children: [
                _BannerImage(
                  imageUrl: images.isNotEmpty ? images[0] : '',
                  height: 150.h,
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Expanded(
                      child: _BannerImage(
                        imageUrl: images.length > 1 ? images[1] : '',
                        height: 120.h,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: _BannerImage(
                        imageUrl: images.length > 2 ? images[2] : '',
                        height: 120.h,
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
}

class _BannerImage extends StatelessWidget {
  const _BannerImage({
    required this.imageUrl,
    required this.height,
  });

  final String imageUrl;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) {
      return _BannerPlaceholder(height: height);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: Image.network(
        imageUrl,
        width: double.infinity,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _BannerPlaceholder(height: height);
        },
      ),
    );
  }
}

class _BannerPlaceholder extends StatelessWidget {
  const _BannerPlaceholder({
    required this.height,
  });

  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: ColoredBox(
        color: Colors.white,
        child: SizedBox(
          width: double.infinity,
          height: height,
        ),
      ),
    );
  }
}
