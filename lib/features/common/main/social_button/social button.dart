import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class SocialButton extends StatelessWidget {
  final String image;
  final void Function() onTap;
  final String text;

  const SocialButton({super.key, required this.image, required this.onTap, required this.text});


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return InkWell(
      borderRadius: BorderRadius.circular(8.r),
      onTap: onTap,
      child: Container(
        height: 48.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: const Color(0xffD9D9D9),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text),
            SizedBox(width: 10,) ,
            Image.asset(
              image,
              width: 24.w,
              height: 24.h,
            ),
          ],
        ),
      ),
    );
  }
}