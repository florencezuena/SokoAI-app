import 'package:flutter/material.dart';
import 'add_product_screen.dart';
import 'my_products_screen.dart';
import 'sales_insights_screen.dart';



class SellerDashboardScreen extends StatelessWidget {

  const SellerDashboardScreen({super.key});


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

                  "Seller Dashboard",

                  style: TextStyle(

                    fontSize: 28,

                    fontWeight: FontWeight.bold,

                    color: Colors.white,

                  ),

                ),




                const SizedBox(height: 8),




                const Text(

                  "Manage your SokoAI shop",

                  style: TextStyle(

                    fontSize: 16,

                    color: Colors.white70,

                  ),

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




                        child: const Icon(


                          Icons.store,


                          color: Colors.white,


                          size: 30,


                        ),



                      ),




                      const SizedBox(width: 16),




                      const Column(


                        crossAxisAlignment:
                        CrossAxisAlignment.start,



                        children: [



                          Text(


                            "Your Shop",


                            style: TextStyle(


                              color: Colors.white,


                              fontSize: 18,


                              fontWeight:
                              FontWeight.w600,


                            ),


                          ),




                          SizedBox(height: 5),




                          Text(


                            "0 products listed",


                            style: TextStyle(


                              color: Colors.white54,


                            ),


                          ),



                        ],


                      )


                    ],


                  ),


                ),




                const SizedBox(height: 30),




                const Text(

                  "Quick Actions",

                  style: TextStyle(

                    fontSize: 20,

                    fontWeight: FontWeight.bold,

                    color: Colors.white,

                  ),

                ),




                const SizedBox(height: 15),




                _actionCard(


                  context,


                  Icons.add_box_outlined,


                  "Add Product",


                  "Upload a new product",


                  () {



                    Navigator.push(


                      context,


                      MaterialPageRoute(


                        builder: (_) =>
                        const AddProductScreen(),


                      ),


                    );



                  },


                ),





                const SizedBox(height: 15),





                _actionCard(


                  context,


                  Icons.inventory_2_outlined,


                  "My Products",


                  "Manage your listings",


                  () {



                    Navigator.push(


                      context,


                      MaterialPageRoute(


                        builder: (_) =>
                        const MyProductsScreen(),


                      ),


                    );



                  },


                ),





                const SizedBox(height: 15),





                _actionCard(


                  context,


                  Icons.analytics_outlined,


                  "Sales & Insights",


                  "Track your growth",


                  () {



                    Navigator.push(


                      context,


                      MaterialPageRoute(


                        builder: (_) =>
                        const SalesInsightsScreen(),


                      ),


                    );



                  },


                ),





                const SizedBox(height: 30),


              ],


            ),


          ),


        ),


      ),


    );


  }






  Widget _actionCard(


      BuildContext context,


      IconData icon,


      String title,


      String subtitle,


      VoidCallback onTap,


      ) {



    return InkWell(


      onTap: onTap,


      borderRadius:
      BorderRadius.circular(18),




      child: Container(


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



            Icon(


              icon,


              size: 32,


              color: Theme.of(context)
                  .colorScheme
                  .secondary,


            ),




            const SizedBox(width: 18),




            Expanded(


              child: Column(


                crossAxisAlignment:
                CrossAxisAlignment.start,



                children: [



                  Text(


                    title,


                    style: const TextStyle(


                      color: Colors.white,


                      fontSize: 17,


                      fontWeight:
                      FontWeight.w600,


                    ),


                  ),





                  const SizedBox(height: 5),




                  Text(


                    subtitle,


                    style: const TextStyle(


                      color: Colors.white54,


                      fontSize: 13,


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