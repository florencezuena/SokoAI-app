import 'package:flutter/material.dart';
import 'sign_in_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});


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



                // Logo placeholder
                Container(

                  width: 110,

                  height: 110,

                  decoration: BoxDecoration(

                    color: Theme.of(context)
                        .colorScheme
                        .secondary,

                    borderRadius:
                    BorderRadius.circular(32),

                  ),

                  child: const Icon(

                    Icons.shopping_bag_outlined,

                    size: 55,

                    color: Colors.white,

                  ),

                ),



                const SizedBox(height: 40),



                const Text(

                  "Welcome to SokoAI",

                  textAlign: TextAlign.center,

                  style: TextStyle(

                    fontSize: 30,

                    fontWeight: FontWeight.bold,

                    color: Colors.white,

                  ),

                ),



                const SizedBox(height: 14),



                const Text(

                  "Your smarter way to shop",

                  textAlign: TextAlign.center,

                  style: TextStyle(

                    fontSize: 20,

                    fontWeight: FontWeight.w600,

                    color: Colors.white70,

                  ),

                ),



                const SizedBox(height: 18),



                const Text(

                  "Discover products, compare prices,\nand find what you need faster with AI.",

                  textAlign: TextAlign.center,

                  style: TextStyle(

                    fontSize: 16,

                    height: 1.5,

                    color: Colors.white54,

                  ),

                ),



                const SizedBox(height: 45),



                Row(

                  mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,

                  children: [


                    _feature(
                      Icons.search,
                      "Find",
                    ),


                    _feature(
                      Icons.compare_arrows,
                      "Compare",
                    ),


                    _feature(
                      Icons.auto_awesome,
                      "AI",
                    ),


                  ],

                ),



                const SizedBox(height: 60),



                SizedBox(

                  width: double.infinity,

                  height: 58,

                  child: ElevatedButton(

                    onPressed: () {


                      Navigator.pushReplacement(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const SignInScreen(),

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

                      elevation: 0,

                    ),


                    child: const Text(

                      "Continue",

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

                  "Smart shopping starts here",

                  style: TextStyle(

                    fontSize: 13,

                    color: Colors.white38,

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



  Widget _feature(IconData icon, String text) {


    return Column(

      children: [


        Container(

          padding:
          const EdgeInsets.all(12),

          decoration: BoxDecoration(

            color: Colors.white10,

            borderRadius:
            BorderRadius.circular(14),

          ),


          child: Icon(

            icon,

            size: 25,

            color: Colors.white70,

          ),

        ),



        const SizedBox(height: 8),



        Text(

          text,

          style: const TextStyle(

            fontSize: 13,

            color: Colors.white54,

          ),

        ),


      ],

    );

  }

}