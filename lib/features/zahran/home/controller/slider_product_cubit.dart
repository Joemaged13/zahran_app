import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

  Future<void> getSliderImages() async {
    emit(SliderProductLoading());

    try {
      final response = await _dio.get('/products');
      final responseData = response.data;

      if (responseData is! Map<String, dynamic>) {
        emit(SliderProductFailure('Invalid products response'));
        return;
      }

      final data = responseData['data'];
      final productsJson = data is Map<String, dynamic> && data['data'] is List
          ? data['data'] as List<dynamic>
          : const <dynamic>[];

      final sliders = productsJson
          .whereType<Map<String, dynamic>>()
          .map(ProductModel.fromJson)
          .map((product) => product.mainImage)
          .whereType<String>()
          .where((image) => image.isNotEmpty)
          .take(3)
          .toList();

      emit(SliderProductSuccess(sliders));
    } on DioException catch (error) {
      final data = error.response?.data;
      final message = data is Map<String, dynamic>
          ? data['message']?.toString()
          : error.message;

      emit(
        SliderProductFailure(
          message ?? 'Failed to load slider images',
        ),
      );
    } catch (_) {
      emit(SliderProductFailure('Something went wrong'));
    }
  }
}
