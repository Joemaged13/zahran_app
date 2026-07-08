import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:go_router/go_router.dart';

import '../../../core/strings/app_assets.dart';
import '../../../core/theme/font_manager.dart';
import '../main/custom_password_text_field/custom_text_field.dart';
import '../main/social_button/social button.dart';
import 'controller/login_cubit.dart';

class LoginView extends StatelessWidget {
  const LoginView({
    super.key,
    required this.phoneController,
    required this.passwordController,
    required this.countryCode,
  });

  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final String countryCode;

  String get _phoneInternational {
    final phone = phoneController.text.trim().replaceAll(' ', '');

    if (phone.startsWith('+')) {
      return phone;
    }

    final normalizedPhone = phone.startsWith('0') ? phone.substring(1) : phone;
    return '$countryCode$normalizedPhone';
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          context.go('/bottomNavBar');
        }

        if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is LoginLoading;

        return Column(
          children: [
            SizedBox(height: 10.h),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                " Password",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeightManager.medium,
                ),
              ),
            ),
            SizedBox(height: 10.h),
            CustomTextFormField(
              hintText: "enter your password",
              controller: passwordController,
              isPassword: true,
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {},
                  child: const Text(
                    "forget your password ?",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            SizedBox(
              width: double.infinity,
              height: 40.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff252568),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                onPressed: isLoading
                    ? null
                    : () {
                        context.read<LoginCubit>().login(
                              phone: _phoneInternational,
                              password: passwordController.text.trim(),
                            );
                      },
                child: isLoading
                    ? SizedBox(
                        width: 20.w,
                        height: 20.w,
                        child: const CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {},
                  child: const Text(
                    "continue as a guest",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Color(0xff252568),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                const Expanded(
                  child: Divider(
                    color: Colors.black,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Text(
                    "OR",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 13.sp,
                    ),
                  ),
                ),
                const Expanded(
                  child: Divider(
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            SocialButton(
              image: AppAssets.google,
              onTap: () {},
              text: 'Login with google',
            ),
            SizedBox(height: 10.h),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 11.sp,
                ),
                children: const [
                  TextSpan(
                    text: "By continuing, you agree to our ",
                  ),
                  TextSpan(
                    text: "Terms of Use",
                    style: TextStyle(
                      color: Color(0xff252568),
                    ),
                  ),
                  TextSpan(
                    text: " and ",
                  ),
                  TextSpan(
                    text: "Privacy Policy",
                    style: TextStyle(
                      color: Color(0xff252568),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
