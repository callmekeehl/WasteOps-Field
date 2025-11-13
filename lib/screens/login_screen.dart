import 'package:flutter/material.dart';
import 'package:waste_ops_field/constants/colors.dart';
import 'package:waste_ops_field/widgets/custom_input_field.dart';
import 'package:waste_ops_field/widgets/my_navbar.dart';
import '../utils/screen_size.dart';
import '../widgets/custom_app_bar.dart';
import 'package:page_transition/page_transition.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: AppMedia.width(context) * 0.02
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AppBar
            CustomAppBar(label: "WasteOps Field", statut: "v1.0",),

            SizedBox(height: AppMedia.height(context) * 0.05,),

            Center(
              child: Column(
                children: [
                  // App centered logo and welcome message
                  Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      color: darkGreen,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Center(
                      child: Text("W", style: TextStyle(color: whiteColor, fontSize: 35, fontWeight: FontWeight.bold),),
                    ),
                  ),
                  SizedBox(height: AppMedia.height(context) * 0.015,),
                  Text("Bienvenue", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                  SizedBox(height: AppMedia.height(context) * 0.015,),
                  Text("Connectez vous pour démarrer votre tournée", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w300),),
                  SizedBox(height: AppMedia.height(context) * 0.05,),
                  // Login form

                  // Username field
                  CustomInputField(hintText: "Nom d'utilisateur", isObscure: false, icon: "assets/icons/profile.svg"),

                  SizedBox(height: AppMedia.height(context) * 0.02,),
                  // Password field
                  CustomInputField(hintText: "Mot de passe", isObscure: false, icon: "assets/icons/tag.svg"),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                          onPressed: (){}, 
                          child: Text("Pas de compte ? Créer en un")
                      )
                    ],
                  ),

                  SizedBox(height: AppMedia.height(context) * 0.11,),

                  // Login button
                  Container(
                    height: 70,
                    width: AppMedia.width(context),
                    decoration: BoxDecoration(
                      color: darkGreen,
                      borderRadius: BorderRadius.circular(50)
                    ),
                    child: Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: darkGreen
                          ),
                            onPressed: (){
                            Navigator.push(
                                context,
                                PageTransition(
                                  type: PageTransitionType.fade,
                                  duration: Duration(milliseconds: 500),
                                  alignment: Alignment.center,
                                  child: MyNavbar()
                                )
                            );
                            },
                            child: Text('Se connecter', style: TextStyle(fontSize: 20, color: whiteColor),)
                        )
                    ),
                  ),
                  SizedBox(height: AppMedia.height(context) * 0.04,),

                  Text("Problème de connexion ? Mode Hors-ligne disponible"),

                ],
              )
            ),

          ],
        ),
      ),
    );
  }
}
