import 'package:flutter/material.dart';

import '../constants/colors.dart';
class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.label, required this.statut});
  final String label;
  final String statut;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: 80,
        bottom: 10
      ),
      color: whiteColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // App icon
              Container(
                  height: 30,
                  width: 30,
                  margin: EdgeInsets.only(
                      right: 10
                  ),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: darkGreen
                  ),
                  child: Center(
                    child: Text("W", style: TextStyle(color: whiteColor, fontSize: 20, fontWeight: FontWeight.bold),),
                  )
              ),
              // App name
              Text(label, style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),)
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: 5
            ),
            height: 20,
            decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(20)
            ),
            child: Text(statut),
          )
        ],
      ),
    );
  }
}
