import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onShowMore;

  const SectionHeader({
    super.key,
    required this.title,
    required this.onShowMore,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xff1E1E1E),
            ),
          ),
          InkWell(
            onTap: onShowMore,
            child: Row(
              children: [
                Text(
                  "Show More",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xff004182),
                  ),
                ),
                Icon(Icons.chevron_right, size: 16.sp, color: const Color(0xff004182)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
