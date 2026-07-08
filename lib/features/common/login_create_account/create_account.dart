import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:zahran_app/features/common/main/social_button/social%20button.dart';

import '../../../core/strings/app_assets.dart';

class CreateAccount extends StatelessWidget {
  const CreateAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox( height: 10.h,) ,
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            InkWell(
              onTap: () {},
              child: Text(
                "forget your password ?",
                style: TextStyle(
                  fontWeight: FontWeight(600),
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
            onPressed: () {
              context.go('/bottomNavBar');
            },
            child: Text(
              "Create an account",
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
              child: Text(
                "continue as a guest",
                style: TextStyle(
                  fontWeight: FontWeight(600),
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
            Expanded(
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
            Expanded(
              child: Divider(
                color: Colors.black,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h,) ,
        SocialButton(image: AppAssets.google, onTap: (){}, text: 'Create account with google', ) ,
        SizedBox(height: 20.h ,) ,
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 11.sp,
            ),
            children: const [
              TextSpan(
                text:
                "By continuing, you agree to our ",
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
  }
}
