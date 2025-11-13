import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:waste_ops_field/constants/colors.dart';
import 'package:waste_ops_field/utils/screen_size.dart';
import 'package:waste_ops_field/widgets/custom_app_bar.dart';

class CollectScreen extends StatelessWidget {
  const CollectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: 10
          ),
          child: Column(
            children: [
              CustomAppBar(label: "Problème", statut: "Rapide"),
              SizedBox(height: 20,),

              // 1st row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  //absent client
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    height: 50,
                    width: AppMedia.width(context) * 0.4,
                    decoration: BoxDecoration(
                        color: whiteColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.grey.shade300
                        )
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.lock, color: Colors.white,),
                        Text("Client absent", style: TextStyle(fontSize: 16),)
                      ],
                    ),
                  ),

                  // Locked access
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    height: 50,
                    width: AppMedia.width(context) * 0.4,
                    decoration: BoxDecoration(
                        color: whiteColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.grey.shade300
                        )
                    ),
                    child: Row(
                      children: [
                        Icon(CupertinoIcons.lock, color: Colors.brown,),
                        Text("Client absent", style: TextStyle(fontSize: 16),)
                      ],
                    ),
                  )

                ],
              ),
              SizedBox(height: 20,),

              // 2nd row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  // Rejected payout
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    height: 100,
                    width: AppMedia.width(context) * 0.4,
                    decoration: BoxDecoration(
                        color: whiteColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.grey.shade300
                        )
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.wallet, color: Colors.brown,),
                        Text("Refus paiement", style: TextStyle(fontSize: 15),)
                      ],
                    ),
                  ),

                  // blocked road
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    height: 100,
                    width: AppMedia.width(context) * 0.4,
                    decoration: BoxDecoration(
                        color: whiteColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.grey.shade300
                        )
                    ),
                    child: Row(
                      children: [
                        Icon(CupertinoIcons.lock, color: Colors.white,),
                        Text("Route\nimpraticable", style: TextStyle(fontSize: 16),)
                      ],
                    ),
                  )

                ],
              ),
              SizedBox(height: 20,),

              // 3rd Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  // security
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    height: 50,
                    width: AppMedia.width(context) * 0.4,
                    decoration: BoxDecoration(
                        color: whiteColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.grey.shade300
                        )
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(CupertinoIcons.exclamationmark_shield, color: Colors.black,),
                        Text("Sécurité", style: TextStyle(fontSize: 16),)
                      ],
                    ),
                  ),

                  // cancellation
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    height: 50,
                    width: AppMedia.width(context) * 0.4,
                    decoration: BoxDecoration(
                        color: whiteColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.grey.shade300
                        )
                    ),
                    child: Row(
                      children: [
                        Icon(CupertinoIcons.lock, color: Colors.white,),
                        Text("Annulation", style: TextStyle(fontSize: 16),)
                      ],
                    ),
                  )

                ],
              ),
              SizedBox(height: 30,),

              // other container
              Container(
                padding: EdgeInsets.all(10),
                height: 200,
                width: AppMedia.width(context),
                decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(20)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Autre", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                    // Text field
                    Container(
                      height: 80,
                      width: AppMedia.width(context),
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: Colors.grey.shade300
                          )
                      ),
                      child: Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Décrivez votre problème...",
                                hintStyle: TextStyle(color: Colors.grey)
                            ),
                          )
                      ),
                    ),

                    // Last row
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10
                          ),
                          height: 60,
                          width: AppMedia.width(context) * 0.3,
                          decoration: BoxDecoration(
                              color: beigeColor,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.grey.shade300,
                              )
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(CupertinoIcons.photo_camera, color: Colors.brown,),
                              Text("Photo", style: TextStyle(color: Colors.brown, fontSize: 17),)
                            ],
                          ),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10
                          ),
                          height: 60,
                          width: AppMedia.width(context) * 0.3,
                          decoration: BoxDecoration(
                              color: beigeColor,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.grey.shade300,
                              )
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(CupertinoIcons.mic, color: Colors.brown,),
                              Text("Vocal", style: TextStyle(color: Colors.brown, fontSize: 17),)
                            ],
                          ),
                        )

                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 20,),

              // Red button
              Container(
                  height: 80,
                  width: AppMedia.width(context),
                  decoration: BoxDecoration(
                      color: redColor,
                      borderRadius: BorderRadius.circular(30)
                  ),
                  child: Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: redColor
                        ),
                        onPressed: (){},
                        child: Center(
                          child: Text("Envoyer le rapport", style: TextStyle(color: whiteColor, fontSize: 20, fontWeight: FontWeight.bold),),
                        ),
                      )
                  )
              ),
              SizedBox(height: 20,),

              // Orange container
              Container(
                padding: EdgeInsets.all(15),
                height: 85,
                width: AppMedia.width(context),
                decoration: BoxDecoration(
                    color: orangeColor,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Hors-ligne: sera synchronisé\nautomatiquement", style: TextStyle(fontSize: 18),)
                  ],
                ),
              ),
              SizedBox(height: 20,),
            ],
          ),
        ),
      )
    );
  }
}
