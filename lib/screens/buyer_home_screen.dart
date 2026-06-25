import 'package:flutter/material.dart';


class BuyerHomeScreen extends StatelessWidget {

  const BuyerHomeScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFF0A2540),


      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.symmetric(horizontal:20),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children:[


              const SizedBox(height:20),



              // HEADER

              Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,


                children:[


                  const Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,


                    children:[


                      Text(

                        "Good morning 👋",

                        style:TextStyle(

                          color:Colors.white70,

                          fontSize:14,

                        ),

                      ),



                      SizedBox(height:5),



                      Text(

                        "Florence",

                        style:TextStyle(

                          color:Colors.white,

                          fontSize:28,

                          fontWeight:FontWeight.bold,

                        ),

                      ),



                      SizedBox(height:5),



                      Text(

                        "Shop smarter with SokoAI",

                        style:TextStyle(

                          color:Colors.white60,

                        ),

                      ),


                    ],

                  ),



                  CircleAvatar(

                    radius:25,

                    backgroundColor:Colors.white10,

                    child:Icon(

                      Icons.person_outline,

                      color:Colors.white,

                    ),

                  )


                ],

              ),




              const SizedBox(height:25),





              // AI SEARCH


              Container(

                padding:
                const EdgeInsets.symmetric(horizontal:16),


                decoration:BoxDecoration(

                  color:const Color(0xFF1A3A5C),

                  borderRadius:

                  BorderRadius.circular(18),

                ),


                child:const TextField(

                  style:

                  TextStyle(color:Colors.white),


                  decoration:InputDecoration(

                    icon:Icon(

                      Icons.auto_awesome,

                      color:Colors.greenAccent,

                    ),

                    hintText:

                    "Ask SokoAI anything...",


                    hintStyle:

                    TextStyle(color:Colors.white54),


                    border:InputBorder.none,

                  ),

                ),

              ),




              const SizedBox(height:30),





              const Text(

                "Shopping Tools",

                style:TextStyle(

                  color:Colors.white,

                  fontSize:20,

                  fontWeight:FontWeight.bold,

                ),

              ),



              const SizedBox(height:15),




              Row(

                children:[


                  _toolCard(

                    Icons.account_balance_wallet_outlined,

                    "Budget",

                  ),



                  const SizedBox(width:10),



                  _toolCard(

                    Icons.document_scanner_outlined,

                    "Scan Receipt",

                  ),



                  const SizedBox(width:10),



                  _toolCard(

                    Icons.favorite_border,

                    "Wishlist",

                  ),



                ],

              ),





              const SizedBox(height:15),





              Row(

                children:[


                  _toolCard(

                    Icons.history,

                    "Purchases",

                  ),



                  const SizedBox(width:10),



                  _toolCard(

                    Icons.category_outlined,

                    "Categories",

                  ),



                  const SizedBox(width:10),



                  _toolCard(

                    Icons.recycling,

                    "Second Hand",

                  ),


                ],

              ),





              const SizedBox(height:30),






              // BUDGET TRACKER


              Container(

                padding:
                const EdgeInsets.all(20),


                decoration:BoxDecoration(

                  gradient:

                  const LinearGradient(

                    colors:[

                      Color(0xFF134E5E),

                      Color(0xFF1A8A70),

                    ],

                  ),


                  borderRadius:

                  BorderRadius.circular(22),

                ),



                child:const Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,


                  children:[



                    Text(

                      "Monthly Spending",

                      style:TextStyle(

                        color:Colors.white70,

                        fontSize:15,

                      ),

                    ),



                    SizedBox(height:8),




                    Text(

                      "KES 18,450",

                      style:TextStyle(

                        color:Colors.white,

                        fontSize:26,

                        fontWeight:FontWeight.bold,

                      ),

                    ),




                    SizedBox(height:8),




                    Row(

                      children:[


                        Icon(

                          Icons.trending_down,

                          color:Colors.greenAccent,

                        ),



                        SizedBox(width:8),



                        Text(

                          "12% less than last month",

                          style:TextStyle(

                            color:Colors.white,

                          ),

                        )


                      ],

                    )



                  ],

                ),

              ),






              const SizedBox(height:30),






              // CATEGORIES


              _sectionTitle(

                "Explore Categories",

                "See all",

              ),




              const SizedBox(height:15),




              GridView.count(

                crossAxisCount:4,

                shrinkWrap:true,

                physics:

                const NeverScrollableScrollPhysics(),


                children:[


                  _category(Icons.checkroom,"Fashion"),

                  _category(Icons.phone_android,"Phones"),

                  _category(Icons.restaurant,"Food"),

                  _category(Icons.devices,"Tech"),

                  _category(Icons.home,"Home"),

                  _category(Icons.health_and_safety,"Health"),

                  _category(Icons.directions_car,"Auto"),

                  _category(Icons.recycling,"Used"),


                ],


              ),





              const SizedBox(height:30),






              // STORE COMPARISON


              _sectionTitle(

                "Compare Stores",

                "View all",

              ),




              const SizedBox(height:15),




              SizedBox(

                height:140,


                child:ListView(

                  scrollDirection:

                  Axis.horizontal,


                  children:[



                    _storeCard(

                      Icons.local_mall_outlined,

                      "Malls",

                      "Compare prices",

                    ),




                    const SizedBox(width:12),




                    _storeCard(

                      Icons.shopping_cart_outlined,

                      "Supermarkets",

                      "Deals & offers",

                    ),




                    const SizedBox(width:12),




                    _storeCard(

                      Icons.storefront_outlined,

                      "Nearby Shops",

                      "Local sellers",

                    ),




                    const SizedBox(width:12),




                    _storeCard(

                      Icons.delivery_dining,

                      "Delivery",

                      "Fast options",

                    ),



                  ],

                ),

              ),





              const SizedBox(height:30),






              // PURCHASE HISTORY


              _sectionTitle(

                "Recent Purchases",

                "View all",

              ),




              const SizedBox(height:15),




              Container(

                padding:

                const EdgeInsets.all(18),


                decoration:BoxDecoration(

                  color:

                  const Color(0xFF1A3A5C),


                  borderRadius:

                  BorderRadius.circular(20),

                ),



                child:const Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,


                  children:[



                    Icon(

                      Icons.receipt_long,

                      color:Colors.greenAccent,

                    ),




                    SizedBox(height:10),



                    Text(

                      "No purchases tracked yet",

                      style:TextStyle(

                        color:Colors.white,

                        fontWeight:FontWeight.bold,

                      ),

                    ),




                    SizedBox(height:5),




                    Text(

                      "Scan receipts and SokoAI will track your spending.",

                      style:TextStyle(

                        color:Colors.white60,

                      ),

                    )


                  ],

                ),

              ),





              const SizedBox(height:30),






              // AI RECOMMENDATIONS


              _sectionTitle(

                "Smart Picks For You",

                "See all",

              ),




              const SizedBox(height:15),




              Container(

                padding:

                const EdgeInsets.all(20),


                decoration:BoxDecoration(

                  color:

                  const Color(0xFF1A3A5C),


                  borderRadius:

                  BorderRadius.circular(22),

                ),




                child:const Text(

                  "SokoAI is learning your shopping habits and will recommend products, stores and better prices.",


                  style:TextStyle(

                    color:Colors.white60,

                    height:1.5,

                  ),

                ),


              ),





              const SizedBox(height:50),


            ],

          ),

        ),

      ),





      floatingActionButton:

      FloatingActionButton.extended(

        backgroundColor:

        const Color(0xFF00C853),


        onPressed:(){},


        icon:

        const Icon(Icons.chat),


        label:

        const Text("Ask SokoAI"),


      ),


    );

  }






  Widget _toolCard(IconData icon,String text){


    return Expanded(

      child:Container(

        padding:

        const EdgeInsets.symmetric(vertical:16),


        decoration:BoxDecoration(

          color:

          const Color(0xFF1A3A5C),


          borderRadius:

          BorderRadius.circular(18),

        ),


        child:Column(

          children:[


            Icon(

              icon,

              color:Colors.white,

            ),



            const SizedBox(height:8),



            Text(

              text,

              style:const TextStyle(

                color:Colors.white,

                fontSize:11,

              ),

            )

          ],

        ),

      ),

    );

  }






  Widget _storeCard(

      IconData icon,

      String title,

      String subtitle,

      ){


    return Container(

      width:150,


      padding:

      const EdgeInsets.all(18),



      decoration:BoxDecoration(

        color:

        const Color(0xFF1A3A5C),


        borderRadius:

        BorderRadius.circular(20),

      ),




      child:Column(

        crossAxisAlignment:

        CrossAxisAlignment.start,


        children:[


          Icon(

            icon,

            color:Colors.greenAccent,

            size:30,

          ),



          const SizedBox(height:12),



          Text(

            title,

            style:const TextStyle(

              color:Colors.white,

              fontWeight:FontWeight.bold,

            ),

          ),




          const SizedBox(height:5),




          Text(

            subtitle,

            style:const TextStyle(

              color:Colors.white54,

              fontSize:12,

            ),

          )


        ],

      ),

    );

  }






  Widget _category(IconData icon,String text){


    return Container(

      margin:const EdgeInsets.all(5),


      decoration:BoxDecoration(

        color:

        const Color(0xFF1A3A5C),


        borderRadius:

        BorderRadius.circular(15),

      ),



      child:Column(

        mainAxisAlignment:

        MainAxisAlignment.center,


        children:[


          Icon(

            icon,

            color:Colors.white,

            size:22,

          ),



          const SizedBox(height:5),



          Text(

            text,

            style:const TextStyle(

              color:Colors.white,

              fontSize:10,

            ),

          )


        ],

      ),

    );

  }






  Widget _sectionTitle(String title,String action){


    return Row(

      mainAxisAlignment:

      MainAxisAlignment.spaceBetween,


      children:[


        Text(

          title,

          style:const TextStyle(

            color:Colors.white,

            fontSize:20,

            fontWeight:FontWeight.bold,

          ),

        ),



        Text(

          action,

          style:const TextStyle(

            color:Colors.greenAccent,

          ),

        )

      ],

    );

  }


}