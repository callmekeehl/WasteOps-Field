import 'package:flutter/material.dart';
import 'package:waste_ops_field/constants/colors.dart';
import 'package:waste_ops_field/utils/screen_size.dart';
import 'package:waste_ops_field/widgets/custom_app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});



  @override
  Widget build(BuildContext context) {


    // features widgets
    Widget buildFeature(String label){
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        height: 50,
        width: AppMedia.width(context),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: Colors.grey.shade300
            )
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(fontSize: 17),),

            Container(
              height: 20,
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                  color: lightGrey,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: Colors.grey.shade300
                  )
              ),
              child: Center(
                child: Text("OK"),
              ),
            )
          ],
        ),
      );

    }

    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: AppMedia.width(context) * 0.02
          ),
          child: Column(
            children: [
              // AppBar
              CustomAppBar(label: "WasteOps Field", statut: "v1.0",),
              SizedBox(height: 20,),

              // Network container
              Container(
                padding: EdgeInsets.all(20),
                height: 150,
                width: AppMedia.width(context),
                decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: Colors.grey.shade300
                    )
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Column(
                        children: [
                          Icon(Icons.cloud_off),
                          Text("Vous êtes hors-ligne", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                        ],
                      ),
                    ),
                    Text("Vos données seront synchronisées\nautomatiquement", style: TextStyle(fontSize: 16, color: Colors.grey),)
                  ],
                ),
              ),
              SizedBox(height: 20,),

              // features container
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                height: 320,
                width: AppMedia.width(context),
                decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: Colors.grey.shade300
                    )
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Fonctionnalités disponibles", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),

                    SizedBox(height: 20,),
                    // 1st features
                    buildFeature("Voir itinéraire téléchargé"),
                    SizedBox(height: 10,),

                    // 2nd features
                    buildFeature("Valider collectes"),
                    SizedBox(height: 10,),

                    // 3rd Features
                    buildFeature("Encaisser paiements"),
                    SizedBox(height: 10,),

                    // 4th feature
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      height: 50,
                      width: AppMedia.width(context),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: Colors.grey.shade300
                          )
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Cartes", style: TextStyle(fontSize: 17),),

                          Container(
                            height: 20,
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              color: orangeColor,
                            ),
                            child: Center(
                              child: Text("Limité"),
                            ),
                          )
                        ],
                      ),
                    ),



                  ],
                ),
              ),
              SizedBox(height: 20,),

              // Sync container
              Container(
                padding: EdgeInsets.all(15),
                height: 200,
                width: AppMedia.width(context),
                decoration: BoxDecoration(
                    color: whiteColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.grey.shade300,
                  )
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Synchronisation", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Actions en attente", style: TextStyle(fontSize: 18),),
                        Text("6", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),)
                      ],
                    ),
                    Text("Dernière synchro : 08:12", style: TextStyle(fontSize: 18, color: Colors.grey),),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      height: 60,
                      width: AppMedia.width(context) * 0.4,
                      decoration: BoxDecoration(
                        color: beigeColor,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: Colors.grey.shade300
                        )
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Icon(Icons.sync, color: Colors.brown,),
                          Text("Réessayer", style: TextStyle(fontSize: 18, color: Colors.brown),)
                        ],
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 20,),



            ],
          ),
        ),
      ),
    );
  }
}
