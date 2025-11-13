import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:waste_ops_field/constants/colors.dart';
import 'package:waste_ops_field/screens/collect_screen.dart';
import 'package:waste_ops_field/screens/home_screen.dart';
import 'package:waste_ops_field/screens/profile_screen.dart';
import 'package:waste_ops_field/utils/screen_size.dart';

class MyNavbar extends StatefulWidget {
  const MyNavbar({super.key});

  @override
  State<MyNavbar> createState() => _MyNavbarState();
}

class _MyNavbarState extends State<MyNavbar> {
  int selectedIndex = 0;

  // page list

  List<Widget> pageList = [
    HomeScreen(),
    Center(child: Text("Map page"),),
    CollectScreen(),
    Center(child: Text("Clients page"),),
    ProfileScreen()
  ];

  void selectPage(int index){
    setState(() {
      selectedIndex = index;
    });
  }

  // Nav item widget
  Widget buildNavItem(String icon, String label, int index){
    return GestureDetector(
      onTap: (){
        selectPage(index);
      },
      child: Container(
        padding: EdgeInsets.only(top: 10),
        height: AppMedia.height(context) * 0.08,
        width: 70,
        decoration: BoxDecoration(
            color: selectedIndex==index? navItemContColor : Colors.transparent
        ),
        child: Column(
          children: [
            SvgPicture.asset(icon, height: 25, color: selectedIndex==index? darkGreen : Colors.grey,),
            Text(label, style: TextStyle(color: selectedIndex==index? darkGreen : Colors.grey),)
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pageList[selectedIndex],
      backgroundColor: bgColor,
      bottomNavigationBar: Container(
        height: AppMedia.height(context) * 0.08,
        color: whiteColor,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            buildNavItem("assets/icons/home.svg", "Acceuil", 0),
            buildNavItem("assets/icons/maps.svg", "Carte", 1),
            buildNavItem("assets/icons/scan.svg", "Collecte", 2),
            buildNavItem("assets/icons/list.svg", "Clients", 3),
            buildNavItem("assets/icons/account.svg", "Profile", 4),

          ],
        ),
      ),
    );
  }
}
