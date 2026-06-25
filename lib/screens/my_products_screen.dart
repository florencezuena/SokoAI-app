import 'package:flutter/material.dart';


class MyProductsScreen extends StatelessWidget {

  const MyProductsScreen({super.key});


  @override
  Widget build(BuildContext context) {


    return Scaffold(


      body: SafeArea(


        child: Padding(


          padding:
          const EdgeInsets.symmetric(horizontal: 24),



          child: Column(


            crossAxisAlignment:
            CrossAxisAlignment.start,



            children: [



              const SizedBox(height: 35),




              const Text(


                "My Products",


                style: TextStyle(


                  fontSize: 28,


                  fontWeight: FontWeight.bold,


                  color: Colors.white,


                ),


              ),




              const SizedBox(height: 8),




              const Text(


                "Manage your shop listings",


                style: TextStyle(


                  fontSize: 16,


                  color: Colors.white70,


                ),


              ),




              const SizedBox(height: 35),




              Container(


                width: double.infinity,


                padding:
                const EdgeInsets.all(25),



                decoration: BoxDecoration(


                  color: Colors.white10,


                  borderRadius:
                  BorderRadius.circular(20),


                ),




                child: Column(


                  children: [



                    const Icon(


                      Icons.inventory_2_outlined,


                      size: 55,


                      color: Colors.white54,


                    ),




                    const SizedBox(height: 15),




                    const Text(


                      "No products yet",


                      style: TextStyle(


                        fontSize: 18,


                        fontWeight:
                        FontWeight.w600,


                        color: Colors.white,


                      ),


                    ),




                    const SizedBox(height: 8),




                    const Text(


                      "Add your first product\nand start selling on SokoAI",


                      textAlign:
                      TextAlign.center,


                      style: TextStyle(


                        color: Colors.white54,


                        height: 1.5,


                      ),


                    ),


                  ],


                ),


              ),




              const Spacer(),




              SizedBox(


                width: double.infinity,


                height: 58,



                child: ElevatedButton(


                  onPressed: () {


                    Navigator.pop(context);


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


                    "Back to Dashboard",


                    style: TextStyle(


                      fontSize: 17,


                      fontWeight:
                      FontWeight.w600,


                    ),


                  ),


                ),


              ),




              const SizedBox(height: 25),


            ],


          ),


        ),


      ),


    );


  }

}