import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:zahran_app/features/zahran/home/widgets/circle_category_item.dart';
import 'package:zahran_app/features/zahran/home/widgets/home_banners.dart';
import 'package:zahran_app/features/zahran/home/widgets/product_card.dart';
import 'package:zahran_app/features/zahran/home/widgets/section_header.dart';
import 'package:zahran_app/features/zahran/home/widgets/square_category_item.dart';

import '../../../core/theme/font_manager.dart';

import '../../../core/strings/app_assets.dart';
import 'categoryItem.dart';
import 'controller/slider_product_cubit.dart';
import 'model/slider_product_model.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final List categories = [
      CategoryItem(title: "All Categories", icon: Icons.menu),
      CategoryItem(title: "All Products", hasArrow: true),
      CategoryItem(title: "Electronics", hasArrow: true),
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: SizedBox(
                    height: 30.h,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Image(
                            image: AssetImage(AppAssets.logo),
                            width: 50.w,
                            height: 36.h,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          flex: 3,
                          child: TextFormField(
                            decoration: InputDecoration(
                              suffixIcon: Icon(Icons.search, size: 20.sp),
                              hintText: "Search for what you want",
                              hintStyle: TextStyle(
                                color: const Color(0xff888E94),
                                fontSize: 13.sp,
                                fontWeight: FontWeightManager.regular,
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
                                  color: Color(0xff9FA4A9),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                                borderSide: const BorderSide(
                                  color: Color(0xff9FA4A9),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 30.h,
                  color: const Color(0xff252568),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    itemCount: categories.length,

                    itemBuilder: (context, index) {
                      final item = categories[index];

                      return Padding(
                        padding: EdgeInsets.only(right: 24.w),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (item.icon != null)
                              Icon(item.icon, color: Colors.white, size: 22.sp),

                            if (item.icon != null) SizedBox(width: 8.w),

                            Text(
                              item.title,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeightManager.medium,
                              ),
                            ),

                            if (item.hasArrow) ...[
                              SizedBox(width: 4.w),
                              Icon(
                                Icons.keyboard_arrow_down,
                                color: Colors.white,
                                size: 18.sp,
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                ),
                 HomeBanners(),
                SectionHeader(
                  title: 'Top Categories',
                  onShowMore: () {},
                ),

                BlocProvider(
                  create: (_) => SliderProductCubit()..getSliderImages(),
                  child: BlocBuilder<SliderProductCubit, SliderProductState>(
                    builder: (context, state) {
                      if (state is SliderProductLoading) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (state is SliderProductFailure) {
                        return Center(
                          child: Text(state.message),
                        );
                      }

                      if (state is! SliderProductSuccess) {
                        return const SizedBox();
                      }

                      final List<Brand> brands = state.brands;

                      if (brands.isEmpty) {
                        return const Center(
                          child: Text('No Categories'),
                        );
                      }

                      return SizedBox(
                        height: 100.h,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: brands.length,
                          itemBuilder: (context, index) {
                            return CircleCategoryItem(
                              brand: brands[index],
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 10.h,) ,
                SectionHeader(title: 'View Our Range Of Categories', onShowMore: () {  },) ,
                SizedBox(
                  height: 100.h,
                  child: ListView.builder(itemBuilder:(context,index){
                    return SquareCategoryItem(title: "supermarket products", imagePath: "assets/images/Image (3).png");
                  } , scrollDirection: Axis.horizontal,itemCount: 5,),
                ),
                SizedBox(height: 10.h,),
                SectionHeader(title: ' Find Best Deals', onShowMore: () {  },) ,
                SizedBox(


                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(

                      children: [ProductCard(),ProductCard(),ProductCard(),],
                    ),
                  )
                ),




              ],
            ),
          ),
        ),
      ),
    );
  }
}
