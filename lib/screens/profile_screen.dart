import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:waste_ops_field/constants/colors.dart';
import 'package:waste_ops_field/utils/screen_size.dart';
import 'package:waste_ops_field/widgets/param_option.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: whiteColor,
        leading: Container(
          margin: EdgeInsets.all(10),
          height: 10,
          width: 10,
          decoration: BoxDecoration(
            color: darkGreen,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text("W", style: TextStyle(color: whiteColor, fontSize: 18, fontWeight: FontWeight.bold),),
          ),
        ),
        title: Row(
          children: [
            Text("Profile", style: TextStyle(fontWeight: FontWeight.bold),)
          ],
        ),
        actions: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: 10
            ),
            padding: EdgeInsets.symmetric(
              horizontal: 10
            ),
            height: 20,
            decoration: BoxDecoration(
              color: lightGrey,
              borderRadius: BorderRadius.circular(50)
            ),
            child: Text("Paramètres"),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: 10
            ),
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: AppMedia.height(context) * 0.02,),
                  // profil pic,
                  Container(
                    height: AppMedia.height(context) * 0.1,
                    width: AppMedia.width(context) * 0.21,
                    decoration: BoxDecoration(
                        color: lightGrey,
                        borderRadius: BorderRadius.circular(20),
                        image: DecorationImage(image: AssetImage("assets/images/profile.png",), fit: BoxFit.cover)
                    ),
                  ),
                  SizedBox(height: AppMedia.height(context) * 0.01,),
                  // user infos
                  Text("K. Adébayor", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                  SizedBox(height: AppMedia.height(context) * 0.01,),
                  // Location info
                  Text("Zone Ouest · Véhicule TRK-204", style: TextStyle(fontSize: 17, color: Colors.grey),),
                  SizedBox(height: AppMedia.height(context) * 0.02,),

                  // Stats container card
                  Container(
                    height: 150,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: whiteColor,
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // 1st Column
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Clients (mois)", style: TextStyle(color: Colors.grey.shade600, fontSize: 16),),
                            Text("1120", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),),
                            Text("Montants", style: TextStyle(color: Colors.grey.shade600, fontSize: 16),),
                            Text("420k CFA", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),),
                          ],
                        ),

                        // 2nd Column
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text("Clients (mois)", style: TextStyle(color: Colors.grey.shade600, fontSize: 16),),
                            Text("96%", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),),
                            Text("Badge", style: TextStyle(color: Colors.grey.shade600, fontSize: 16),),
                            Container(
                              height: 30,
                              width: 200,
                              decoration: BoxDecoration(
                                  color: lightGrey,
                                  borderRadius: BorderRadius.circular(20)
                              ),
                              child: Center(child: Text("Or"),),
                            )


                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: AppMedia.height(context) * 0.04,),

                  // Parameters container
                  Container(
                    padding: EdgeInsets.all(12),
                    height: AppMedia.height(context) * 0.6,
                    width: AppMedia.width(context),
                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text("Paramètres", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),),
                        SizedBox(height: 20,),
                        // 1st option
                        ParamOption(label: "Notification", icon: Icons.notifications_none_rounded, option: "Activitées"),
                        SizedBox(height: 20,),
                        ParamOption(label: "Mode hors-ligne", icon: Icons.cloud_off, option: "Auto"),
                        SizedBox(height: 20,),
                        ParamOption(label: "Langue", icon: CupertinoIcons.globe, option: "Français"),
                        SizedBox(height: 20,),
                        ParamOption(label: "Télécharger cartes", icon: Icons.file_download_outlined, option: "128 Mo"),
                        SizedBox(height: 20,),
                        ParamOption(label: "Synchronisation", icon: Icons.sync, option: "Dernier: 08:12"),
                        SizedBox(height: 20,),
                        ParamOption(label: "Économie de batterie", icon: CupertinoIcons.battery_0, option: "On")


                      ],
                    ),
                  )
                ],
              ),
            )
        ),
      ),
    );
  }
}
