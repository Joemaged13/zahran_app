import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class PropertiesOfProfile extends StatelessWidget {
  final IconData icon ;
  final void Function()? onTap;
  final String text ;
  const PropertiesOfProfile({super.key, required this.icon, this.onTap, required this.text});

  @override
  Widget build(BuildContext context) {
    return  InkWell(

      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 30.sp),
          SizedBox(width: 10.sp),
          Text(text),
        ],
      ),
    );
  }
}
