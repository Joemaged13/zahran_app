import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170.w,
      margin: EdgeInsets.only(right: 12.w, bottom: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xffE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
                child: Image.network(
                  "https://img.freepik.com/free-photo/front-view-modern-laptop-black-with-copyspace_23-2148421854.jpg",
                  height: 140.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(4.r)),
                  child: Text("NEW", style: TextStyle(color: Colors.white, fontSize: 10.sp, fontWeight: FontWeight.bold)),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: CircleAvatar(
                  radius: 14.r,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.favorite_border, size: 16.sp, color: Colors.grey),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(8.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Brand Name", style: TextStyle(fontSize: 10.sp, color: Colors.grey)),
                SizedBox(height: 2.h),
                Text(
                  "Product Title Goes Here - High Quality Item",
                  style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 14.sp),
                    SizedBox(width: 4.w),
                    Text("4.5", style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold)),
                    SizedBox(width: 4.w),
                    Text("(120)", style: TextStyle(fontSize: 11.sp, color: Colors.grey)),
                  ],
                ),
                SizedBox(height: 8.h),
                Text("250.00 EGP", style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: const Color(0xff004182))),
                SizedBox(height: 8.h),
                SizedBox(
                  width: double.infinity,
                  height: 32.h,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff252568),
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_shopping_cart, size: 14.sp, color: Colors.white),
                        SizedBox(width: 4.w),
                        Text("Add to cart", style: TextStyle(color: Colors.white, fontSize: 11.sp)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
