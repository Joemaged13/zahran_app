import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({super.key, this.hintText,  this.controller, this.isPassword=false});
  final String? hintText;
  final TextEditingController? controller ;
  final bool isPassword ;


  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isPasswordVisible = true ;
  @override
  Widget build(BuildContext context) {

    return TextFormField(

      controller: widget.controller,


      obscureText: widget.isPassword ? isPasswordVisible : false,
      decoration: InputDecoration(


        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Colors.black45),
        fillColor: Colors.white,
        filled: true,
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
        suffixIcon: widget.isPassword ? GestureDetector(onTap: (){
          setState(() {
            isPasswordVisible = !isPasswordVisible ;
          });
        } , child:Icon(isPasswordVisible ? Icons.visibility_off_outlined :Icons.visibility_outlined) ) : null,

      ),

    );
  }
}
