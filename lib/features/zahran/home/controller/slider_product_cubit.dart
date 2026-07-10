import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

import '../model/slider_product_model.dart';

part 'slider_product_state.dart';

class SliderProductCubit extends Cubit<SliderProductState> {
  SliderProductCubit({Dio? dio})
      : _dio = dio ??
      Dio(
        BaseOptions(
          baseUrl: 'https://api.zahran.vocus-dev2.com/api',
          headers: {
            'Accept': 'application/json',
          },
        ),
      ),
        super(SliderProductInitial());

  final Dio _dio;

  final Logger _logger = Logger();

  Future<void> getSliderImages() async {
    emit(SliderProductLoading());

    try {
      final response = await _dio.get('/products');

      _logger.i(response.data);

      final responseData = response.data;

      if (responseData is! Map<String, dynamic>) {
        emit(
          SliderProductFailure(
            'Invalid response format',
          ),
        );
        return;
      }

      final productsModel = ProductsModel.fromJson(responseData);

      /// Get unique brands that have an image.
      final List<Brand> brands = [];

      for (final product in productsModel.data?.data ?? []) {
        final brand = product.brand;

        if (brand == null) continue;

        if (brand.image == null || brand.image!.isEmpty) continue;

        /// Prevent duplicate brands.
        final alreadyExists = brands.any(
              (b) => b.slug == brand.slug,
        );

        if (!alreadyExists) {
          brands.add(brand);
        }

        /// We only need the first 3 brands.
        if (brands.length == 3) {
          break;
        }
      }

      _logger.i('Brands Found: ${brands.length}');

      for (final brand in brands) {
        _logger.i('Brand: ${brand.name}');
        _logger.i('Image: ${brand.image}');
      }

      emit(
        SliderProductSuccess(brands),
      );
    } on DioException catch (e) {
      _logger.e(e);

      emit(
        SliderProductFailure(
          e.response?.data?['message']?.toString() ??
              e.message ??
              'Failed to load slider images',
        ),
      );
    } catch (e, stackTrace) {
      _logger.e(
        e,
        error: e,
        stackTrace: stackTrace,
      );

      emit(
        SliderProductFailure(
          'Something went wrong',
        ),
      );
    }
  }
}