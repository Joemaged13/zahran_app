


import 'package:flutter/material.dart';

import '../../../../core/strings/app_assets.dart';
import '../../../zahran/cart/cart.dart';
import '../../../zahran/cateogries/cateogeries.dart';
import '../../../zahran/home/home.dart';
import '../../../zahran/profile/profile.dart';
import '../../../zahran/search/search.dart';
import 'active_nav_icon.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBar();
}

class _BottomNavBar extends State<BottomNavBar> {
  int _selectedIndex = 0;
  List<Widget> Screens = [
    const Home(),
    const Cateogeries(),
    const Search(),
    const Cart(),
    const Profile()


  ] ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar:


     SizedBox(
       height:70 ,
       child: BottomNavigationBar(

           currentIndex: _selectedIndex,
           onTap: (index) {
           setState(() {
           _selectedIndex = index;
           });
           },
           type:  BottomNavigationBarType.fixed,
         backgroundColor: const Color(0xff252568), // Dark Blue background
         selectedItemColor: const Color(0xffFFC107), // Gold for selected label
         unselectedItemColor: Colors.white, // White for unselected items
         selectedFontSize: 12,
         unselectedFontSize: 12,
         showSelectedLabels: true,
         showUnselectedLabels: true,


           items: [
           BottomNavigationBarItem(
           label: "Home",
           icon: Image.asset(
           AppAssets.home,
           width: 24,
           color: Colors.white,
           ),
           activeIcon: ActiveNavIcon( image: AppAssets.home,),
           ),

           BottomNavigationBarItem(
           label: "Categories",
           icon: Image.asset(
           AppAssets.dashboard,
           width: 24,
           color: Colors.white,
           ),
           activeIcon: ActiveNavIcon( image: AppAssets.dashboard,),
           ),

           BottomNavigationBarItem(
           label: "Search",
           icon: Image.asset(
           AppAssets.search,
           width: 24,
           color: Colors.white,
           ),
           activeIcon: ActiveNavIcon(image: AppAssets.search, ),
           ),

           BottomNavigationBarItem(
           label: "Cart",
           icon: Image.asset(
           AppAssets.cart,
           width: 24,
           color: Colors.white,
           ),
           activeIcon: ActiveNavIcon( image: AppAssets.cart,),
           ),

           BottomNavigationBarItem(
           label: "Profile",
           icon: Image.asset(
           AppAssets.user,
           width: 24,
           color: Colors.white,
           ),
           activeIcon: ActiveNavIcon( image: AppAssets.user,),
           ),
           ],
           ),
     ),

      body: Screens[_selectedIndex],


    );
  }
}

