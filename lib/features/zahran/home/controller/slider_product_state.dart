part of 'slider_product_cubit.dart';

sealed class SliderProductState {}

final class SliderProductInitial extends SliderProductState {}

final class SliderProductLoading extends SliderProductState {}

final class SliderProductSuccess extends SliderProductState {
  SliderProductSuccess(this.sliders);

  final List<String> sliders;
}

final class SliderProductFailure extends SliderProductState {
  SliderProductFailure(this.message);

  final String message;
}
