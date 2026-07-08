import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

import '../model/login_model.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://api.zahran.vocus-dev2.com/api',
              headers: {'Accept': 'application/json'},
            ),
          ),
      super(LoginInitial());

  final Dio _dio;

  Future<void> login({required String phone, required String password}) async {
    emit(LoginLoading());

    try {
      final response = await _dio.post(
        '/auth/login',
        data: FormData.fromMap({'phone': phone, 'password': password}),
      );

      final responseData = response.data;
      final isSuccess =
          responseData is Map<String, dynamic> &&
          responseData['success'] == true &&
          responseData['data'] is Map<String, dynamic>;

      if (isSuccess) {
        emit(
          LoginSuccess(
            customer: CustomerLoginData.fromJson(
              responseData['data'] as Map<String, dynamic>,
            ),
            message: responseData['message']?.toString(),
          ),
        );
        return;
      }

      emit(
        LoginFailure(
          responseData is Map<String, dynamic>
              ? responseData['message']?.toString() ?? 'Login failed'
              : 'Login failed',
        ),
      );
    } on DioException catch (error) {
      final data = error.response?.data;
      emit(
        LoginFailure(
          data is Map<String, dynamic>
              ? data['message']?.toString() ?? error.message ?? 'Login failed'
              : error.message ?? 'Login failed',
        ),
      );
    } catch (_) {
      emit(LoginFailure('Something went wrong. Please try again.'));
    }
  }
}
