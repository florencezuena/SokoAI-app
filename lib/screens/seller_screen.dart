import 'package:flutter/material.dart';
import 'seller_profile_screen.dart';

class SellerScreen extends StatelessWidget {
  const SellerScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(

            padding: const EdgeInsets.symmetric(horizontal: 24),

            child: Column(

              children: [


                const SizedBox(height: 60),



                Container(

                  width: 100,

                  height: 100,

                  decoration: BoxDecoration(

                    color: Theme.of(context)
                        .colorScheme
                        .secondary,

                    borderRadius:
                    BorderRadius.circular(30),

                  ),

                  child: const Icon(

                    Icons.storefront_outlined,

                    size: 50,

                    color: Colors.white,

                  ),

                ),



                const SizedBox(height: 35),



                const Text(

                  "Welcome Seller",

                  textAlign: TextAlign.center,

                  style: TextStyle(

                    fontSize: 30,

                    fontWeight: FontWeight.bold,

                    color: Colors.white,

                  ),

                ),



                const SizedBox(height: 12),



                const Text(

                  "Grow your business with SokoAI",

                  textAlign: TextAlign.center,

                  style: TextStyle(

                    fontSize: 18,

                    color: Colors.white70,

                  ),

                ),



                const SizedBox(height: 30),



                const Text(

                  "List your products, reach more buyers,\nand let AI help customers discover your shop.",

                  textAlign: TextAlign.center,

                  style: TextStyle(

                    fontSize: 15,

                    height: 1.5,

                    color: Colors.white54,

                  ),

                ),



                const SizedBox(height: 70),



                SizedBox(

                  width: double.infinity,

                  height: 58,

                  child: ElevatedButton(

                    onPressed: () {


                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const SellerProfileScreen(),

                        ),

                      );


                    },


                    style: ElevatedButton.styleFrom(

                      backgroundColor:
                      Theme.of(context)
                          .colorScheme
                          .secondary,

                      foregroundColor:
                      Colors.white,

                      shape:
                      RoundedRectangleBorder(

                        borderRadius:
                        BorderRadius.circular(18),

                      ),

                    ),



                    child: const Text(

                      "Create Seller Profile",

                      style: TextStyle(

                        fontSize: 18,

                        fontWeight:
                        FontWeight.w600,

                      ),

                    ),

                  ),

                ),



                const SizedBox(height: 25),



                const Text(

                  "Start selling with SokoAI",

                  style: TextStyle(

                    color: Colors.white38,

                    fontSize: 13,

                  ),

                ),



                const SizedBox(height: 20),


              ],

            ),

          ),

        ),

      ),

    );

  }

}