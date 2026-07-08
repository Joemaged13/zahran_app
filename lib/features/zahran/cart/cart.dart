import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:zahran_app/core/theme/font_manager.dart';
import 'package:zahran_app/features/zahran/cart/widgets/orders.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    List<Orders> orders = [
      Orders(
        title: "Lamar Full Cream Milk - 1 Liter",
        imageUrl:
        "https://images.unsplash.com/photo-1550583724-b2692b85b150?w=800",
        price: "50 LE",
      ),
      Orders(
        title: "Lamar Full Cream Milk - 1 Liter",
        imageUrl:
        "https://images.unsplash.com/photo-1550583724-b2692b85b150?w=800",
        price: "50 LE",
      ),
      Orders(
        title: "Lamar Full Cream Milk - 1 Liter",
        imageUrl:
        "https://images.unsplash.com/photo-1550583724-b2692b85b150?w=800",
        price: "50 LE",
      ),
      Orders(
        title: "Lamar Full Cream Milk - 1 Liter",
        imageUrl:
        "https://images.unsplash.com/photo-1550583724-b2692b85b150?w=800",
        price: "50 LE",
      ),
    ];

    return SafeArea(


      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text("Cart"),
          centerTitle: true,
        ),
        body: orders.isEmpty
            ? Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 100.h),

                Center(
                  child: Image.asset(
                    "assets/images/Group.png",
                  ),
                ),

                SizedBox(height: 20.h),

                Text(
                  "Oh! Your Cart is still empty",
                  style: TextStyle(
                    fontWeight: FontWeightManager.semiBold,
                    fontSize: 20.sp,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 12.h),

                Text(
                  "It looks like you haven't added any products yet.\nBrowse our store and discover what you need.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        )
            : ListView.builder(
          padding: EdgeInsets.all(16.w),
          itemCount: orders.length,
          itemBuilder: (context, index) {
            final order = orders[index];

            return Container(

              margin: EdgeInsets.only(bottom: 16.h),
              padding: EdgeInsets.all(12.sp),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 56.w,
                        height: 56.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6.r),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6.r),
                          child: Image.network(
                            order.imageUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      SizedBox(width: 12.w),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeightManager.semiBold,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              orders.elementAt(index).price,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),

                      CircleAvatar(
                        radius: 14.r,
                        backgroundColor: Colors.grey.shade100,
                        child: Icon(
                          Icons.close,
                          size: 16.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12.h),

                  Divider(color: Colors.grey.shade200),

                  SizedBox(height: 8.h),

                  Row(
                    children: [
                      Container(
                        height: 36.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6.r),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.remove),
                              iconSize: 16.sp,
                            ),
                            Text(
                              "2",
                              style: TextStyle(fontSize: 14.sp),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.add),
                              iconSize: 16.sp,
                            ),
                          ],
                        ),
                      ),

                      const Spacer(),

                      Text(
                        "Total: EGP 60.00",
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeightManager.semiBold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        )
      ),
    );
  }
}