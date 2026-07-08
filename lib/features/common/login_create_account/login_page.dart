import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../core/strings/app_assets.dart';
import '../../../core/theme/font_manager.dart';
import '../main/social_button/social button.dart';
import 'controller/login_cubit.dart';
import 'create_account.dart';
import 'login_view.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String selectedButton = "Create Account";
  String countryCode = "+20";
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 2.h,
            ),
            child: Column(
              children: [
                Image.asset(
                  AppAssets.splashimage,
                  width: 200.w,
                  height: 150.h,
                  fit: BoxFit.contain,
                ),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Welcome! Let's get started",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                Container(
                  height: 50.h,
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: const Color(0xffF5F5F5),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: const Color(0xffDADADA),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(4.r),
                          onTap: () {
                            setState(() {
                              selectedButton = "Login";
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: selectedButton == "Login"
                                  ? const Color(0xff252568)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Center(
                              child: Text(
                                "Login",
                                style: TextStyle(
                                  color: selectedButton == "Login"
                                      ? Colors.white
                                      : Colors.black54,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(4.r),
                          onTap: () {
                            setState(() {
                              selectedButton = "Create Account";
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: selectedButton == "Create Account"
                                  ? const Color(0xff252568)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Center(
                              child: Text(
                                "Create account",
                                style: TextStyle(
                                  color: selectedButton == "Create Account"
                                      ? Colors.white
                                      : Colors.black54,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.h),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    " Phone number",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeightManager.medium,
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Container(
                        height: 48.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.black,
                          ),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: CountryCodePicker(
                          onChanged: (country) {
                            setState(() {
                              countryCode = country.dialCode ?? "+20";
                            });
                          },
                          initialSelection: 'EG',
                          favorite: const ['+20', 'EG'],
                          showCountryOnly: false,
                          showOnlyCountryWhenClosed: false,
                          alignLeft: false,
                        ),
                      ),
                    ),
                    SizedBox(width: 5.w),
                    Expanded(
                      flex: 4,
                      child: TextFormField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Icons.phone,
                            color: Colors.grey,
                          ),
                          hintText: "Enter Your Phone Number",
                          hintStyle: TextStyle(
                            color: const Color(0xff888E94),
                            fontSize: 14.sp,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: const BorderSide(
                              color: Color(0xffD9D9D9),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: const BorderSide(
                              color: Color(0xffD9D9D9),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: const BorderSide(
                              color: Color(0xff252568),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    selectedButton == "Login"
                        ? LoginView(
                            phoneController: phoneController,
                            passwordController: passwordController,
                            countryCode: countryCode,
                          )
                        : const CreateAccount(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
