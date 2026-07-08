import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:zahran_app/features/zahran/profile/widgets/profile_container.dart';
import 'package:zahran_app/features/zahran/profile/widgets/properties_of_profile.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("personal information"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(10.sp),
        child: Column(
          children: [
            ProfileContainer(),
            SizedBox(height: 10.sp),
            PropertiesOfProfile(icon: Icons.person, text: 'George Amany',onTap:(){} ,)
            ,
            SizedBox(height: 20.sp),
            PropertiesOfProfile(icon: Icons.phone, text: '01270037845',onTap:(){} ,)
            ,
            SizedBox(height: 20.sp),
            PropertiesOfProfile(icon: Icons.email, text: "john.mclean@examplepetstore.com" , onTap: (){},)

            ,

          ],
        ),
      ),
    );
  }
}
