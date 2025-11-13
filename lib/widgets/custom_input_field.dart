import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class CustomInputField extends StatelessWidget {
  const CustomInputField({super.key, required this.hintText, required this.isObscure, required this.icon});
  final String hintText;
  final bool isObscure;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(
            horizontal: 10
        ),
        height: 50,
        width: AppMedia.width(context),
        decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(50),
            border: Border.all(
                color: Colors.grey
            )
        ),
        child: Center(
          child: TextFormField(
            obscureText: isObscure,
            decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(color: navItemColor),
                border: InputBorder.none,
                filled: true,
                fillColor: whiteColor,
                prefixIcon: Container(
                  padding: EdgeInsets.all(12),
                  child: SvgPicture.asset(icon, color: navItemColor,),
                )
            ),
          ),
        )
    );
  }
}
