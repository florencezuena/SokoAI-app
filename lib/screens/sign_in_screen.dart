import 'package:flutter/material.dart';
import 'seller_screen.dart';
import 'buyer_profile_screen.dart';



class SignInScreen extends StatelessWidget {

  const SignInScreen({super.key});



  @override
  Widget build(BuildContext context) {


    return Scaffold(


      body: SafeArea(


        child: SingleChildScrollView(


          child: Padding(


            padding:
            const EdgeInsets.symmetric(horizontal: 24),



            child: Column(


              children: [



                const SizedBox(height: 50),




                Container(


                  width: 85,

                  height: 85,



                  decoration: BoxDecoration(


                    color: Theme.of(context)
                        .colorScheme
                        .secondary,



                    borderRadius:
                    BorderRadius.circular(24),


                  ),




                  child: const Icon(


                    Icons.storefront_outlined,


                    size: 42,


                    color: Colors.white,


                  ),



                ),




                const SizedBox(height: 30),




                const Text(


                  "Welcome back to SokoAI",


                  textAlign: TextAlign.center,


                  style: TextStyle(


                    fontSize: 28,


                    fontWeight: FontWeight.bold,


                    color: Colors.white,


                  ),


                ),




                const SizedBox(height: 12),




                const Text(


                  "Choose how you want to continue",


                  textAlign: TextAlign.center,


                  style: TextStyle(


                    fontSize: 16,


                    color: Colors.white70,


                  ),


                ),




                const SizedBox(height: 45),





                _optionCard(


                  context,


                  icon: Icons.shopping_cart_outlined,


                  title: "Continue as Buyer",


                  subtitle:
                  "Discover products, compare prices and shop",



                  onTap: () {



                    Navigator.push(


                      context,


                      MaterialPageRoute(


                        builder: (_) =>
                        const BuyerProfileScreen(),


                      ),


                    );



                  },


                ),





                const SizedBox(height: 18),





                _optionCard(


                  context,


                  icon: Icons.store_outlined,


                  title: "Continue as Seller",


                  subtitle:
                  "Create your shop and list your products",



                  onTap: () {



                    Navigator.push(


                      context,


                      MaterialPageRoute(


                        builder: (_) =>
                        const SellerScreen(),


                      ),


                    );



                  },


                ),





                const SizedBox(height: 35),





                Container(


                  padding:
                  const EdgeInsets.all(12),




                  decoration: BoxDecoration(


                    color: Colors.white10,


                    borderRadius:
                    BorderRadius.circular(15),


                  ),




                  child: const Text(


                    "Authentication will be added soon",



                    style: TextStyle(


                      fontSize: 12,


                      color: Colors.white38,


                    ),


                  ),


                ),





                const SizedBox(height: 30),


              ],


            ),


          ),


        ),


      ),


    );


  }






  Widget _optionCard(


      BuildContext context, {

        required IconData icon,


        required String title,


        required String subtitle,


        required VoidCallback onTap,


      }) {



    return InkWell(


      onTap: onTap,


      borderRadius:
      BorderRadius.circular(20),




      child: Container(


        padding:
        const EdgeInsets.all(18),




        decoration: BoxDecoration(


          color: Colors.white10,


          borderRadius:
          BorderRadius.circular(20),



          border: Border.all(


            color: Colors.white12,


          ),


        ),





        child: Row(


          children: [



            Container(


              padding:
              const EdgeInsets.all(14),




              decoration: BoxDecoration(


                color: Theme.of(context)
                    .colorScheme
                    .secondary,



                borderRadius:
                BorderRadius.circular(16),


              ),




              child: Icon(


                icon,


                color: Colors.white,


                size: 28,


              ),


            ),





            const SizedBox(width: 16),





            Expanded(


              child: Column(


                crossAxisAlignment:
                CrossAxisAlignment.start,



                children: [



                  Text(


                    title,


                    style: const TextStyle(


                      fontSize: 17,


                      fontWeight:
                      FontWeight.w600,


                      color: Colors.white,


                    ),


                  ),





                  const SizedBox(height: 5),





                  Text(


                    subtitle,


                    style: const TextStyle(


                      fontSize: 13,


                      height: 1.3,


                      color: Colors.white54,


                    ),


                  ),



                ],


              ),


            ),





            const Icon(


              Icons.arrow_forward_ios,


              size: 15,


              color: Colors.white54,


            )



          ],


        ),


      ),


    );


  }


}