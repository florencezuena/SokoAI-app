import 'package:flutter/material.dart';


class SalesInsightsScreen extends StatelessWidget {

  const SalesInsightsScreen({super.key});


  @override
  Widget build(BuildContext context) {


    return Scaffold(


      body: SafeArea(


        child: SingleChildScrollView(


          child: Padding(


            padding:
            const EdgeInsets.symmetric(horizontal: 24),



            child: Column(


              crossAxisAlignment:
              CrossAxisAlignment.start,



              children: [



                const SizedBox(height: 35),




                const Text(


                  "Sales & Insights",


                  style: TextStyle(


                    fontSize: 28,


                    fontWeight: FontWeight.bold,


                    color: Colors.white,


                  ),


                ),




                const SizedBox(height: 8),




                const Text(


                  "Understand your business growth",


                  style: TextStyle(


                    fontSize: 16,


                    color: Colors.white70,


                  ),


                ),




                const SizedBox(height: 35),




                _statCard(

                  context,

                  Icons.payments_outlined,

                  "Total Sales",

                  "KES 0",

                ),




                const SizedBox(height: 15),




                _statCard(

                  context,

                  Icons.shopping_bag_outlined,

                  "Orders",

                  "0 orders",

                ),




                const SizedBox(height: 15),




                _statCard(

                  context,

                  Icons.people_outline,

                  "Customers",

                  "0 buyers",

                ),




                const SizedBox(height: 30),




                Container(


                  width: double.infinity,


                  padding:
                  const EdgeInsets.all(20),



                  decoration: BoxDecoration(


                    color: Colors.white10,


                    borderRadius:
                    BorderRadius.circular(20),


                  ),




                  child: const Column(


                    crossAxisAlignment:
                    CrossAxisAlignment.start,



                    children: [



                      Text(


                        "AI Business Insights",


                        style: TextStyle(


                          color: Colors.white,


                          fontSize: 18,


                          fontWeight:
                          FontWeight.w600,


                        ),


                      ),




                      SizedBox(height: 12),




                      Text(


                        "AI recommendations will help you understand pricing, customer demand and product performance.",


                        style: TextStyle(


                          color: Colors.white54,


                          height: 1.5,


                        ),


                      ),



                    ],


                  ),


                ),




                const SizedBox(height: 40),



              ],


            ),


          ),


        ),


      ),


    );


  }





  Widget _statCard(


      BuildContext context,


      IconData icon,


      String title,


      String value,


      ) {


    return Container(


      width: double.infinity,


      padding:
      const EdgeInsets.all(18),



      decoration: BoxDecoration(


        color: Colors.white10,


        borderRadius:
        BorderRadius.circular(18),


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




          const SizedBox(width: 18),




          Column(


            crossAxisAlignment:
            CrossAxisAlignment.start,



            children: [



              Text(


                title,


                style: const TextStyle(


                  color: Colors.white70,


                  fontSize: 14,


                ),


              ),




              const SizedBox(height: 5),




              Text(


                value,


                style: const TextStyle(


                  color: Colors.white,


                  fontSize: 22,


                  fontWeight:
                  FontWeight.bold,


                ),


              ),



            ],


          )


        ],


      ),


    );


  }


}