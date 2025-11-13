import 'package:flutter/material.dart';
import 'package:waste_ops_field/constants/colors.dart';
import '../utils/screen_size.dart';

class ParamOption extends StatelessWidget {
  const ParamOption({super.key, required this.label, required this.icon, required this.option});
  final String label;
  final IconData icon;
  final String option;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: 8
      ),
      height: 50,
      width: AppMedia.width(context),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.grey.shade400,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.brown,),
              SizedBox(width: 10,),
              Text(label)
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: 10
            ),
            height: 30,
            decoration: BoxDecoration(
                color: lightGrey,
                borderRadius: BorderRadius.circular(50)
            ),
            child: Center(child: Text(option, style: TextStyle(color: Colors.grey),),),
          )
        ],
      ),
    )
    ;
  }
}
