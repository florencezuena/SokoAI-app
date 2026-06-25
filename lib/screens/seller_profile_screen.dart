import 'package:flutter/material.dart';
import 'seller_dashboard_screen.dart';


class SellerProfileScreen extends StatefulWidget {

  const SellerProfileScreen({super.key});


  @override
  State<SellerProfileScreen> createState() =>
      _SellerProfileScreenState();

}



class _SellerProfileScreenState extends State<SellerProfileScreen> {


  String? selectedCategory;



  final List<String> categories = [

    "Fashion & Clothing",
    "Electronics",
    "Phones & Accessories",
    "Beauty & Cosmetics",
    "Food & Groceries",
    "Restaurants & Catering",
    "Home & Furniture",
    "Health & Wellness",
    "Automotive",
    "Sports & Fitness",
    "Services",
    "Other",

  ];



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


                const SizedBox(height: 45),



                Container(


                  width: 90,

                  height: 90,


                  decoration: BoxDecoration(


                    color: Theme.of(context)
                        .colorScheme
                        .secondary,


                    borderRadius:
                    BorderRadius.circular(25),


                  ),


                  child: const Icon(


                    Icons.store_outlined,


                    size: 45,


                    color: Colors.white,


                  ),


                ),



                const SizedBox(height: 30),



                const Text(


                  "Create your seller profile",


                  textAlign: TextAlign.center,


                  style: TextStyle(


                    fontSize: 26,


                    fontWeight: FontWeight.bold,


                    color: Colors.white,


                  ),


                ),



                const SizedBox(height: 10),



                const Text(


                  "Help buyers discover your business",


                  textAlign: TextAlign.center,


                  style: TextStyle(


                    fontSize: 16,


                    color: Colors.white70,


                  ),


                ),



                const SizedBox(height: 35),



                _inputField(


                  icon: Icons.store,


                  hint: "Shop name",


                ),



                const SizedBox(height: 16),



                Container(


                  padding:
                  const EdgeInsets.symmetric(horizontal: 15),


                  decoration: BoxDecoration(


                    color: Colors.white10,


                    borderRadius:
                    BorderRadius.circular(16),


                  ),



                  child: DropdownButtonHideUnderline(


                    child: DropdownButton<String>(


                      value: selectedCategory,


                      hint: const Text(


                        "Business category",


                        style: TextStyle(

                          color: Colors.white54,

                        ),

                      ),



                      dropdownColor:
                      const Color(0xff202020),



                      isExpanded: true,



                      icon: const Icon(


                        Icons.keyboard_arrow_down,


                        color: Colors.white54,


                      ),



                      items: categories.map((category) {


                        return DropdownMenuItem(


                          value: category,


                          child: Text(


                            category,


                            style: const TextStyle(


                              color: Colors.white,


                            ),


                          ),


                        );


                      }).toList(),



                      onChanged: (value) {


                        setState(() {


                          selectedCategory = value;


                        });


                      },


                    ),


                  ),


                ),



                const SizedBox(height: 16),



                _inputField(


                  icon: Icons.location_on_outlined,


                  hint: "Shop location",


                ),



                const SizedBox(height: 16),



                _inputField(


                  icon: Icons.phone_outlined,


                  hint: "Phone number",


                ),



                const SizedBox(height: 40),



                SizedBox(


                  width: double.infinity,


                  height: 58,



                  child: ElevatedButton(


                    onPressed: () {



                      Navigator.push(


                        context,


                        MaterialPageRoute(


                          builder: (_) =>
                          const SellerDashboardScreen(),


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


                      "Continue",


                      style: TextStyle(


                        fontSize: 18,


                        fontWeight: FontWeight.w600,


                      ),


                    ),


                  ),


                ),



                const SizedBox(height: 25),


              ],


            ),


          ),


        ),


      ),


    );


  }





  Widget _inputField({


    required IconData icon,


    required String hint,


  }) {


    return Container(


      decoration: BoxDecoration(


        color: Colors.white10,


        borderRadius:
        BorderRadius.circular(16),


      ),



      child: TextField(


        style: const TextStyle(


          color: Colors.white,


        ),



        decoration: InputDecoration(


          prefixIcon: Icon(


            icon,


            color: Colors.white54,


          ),



          hintText: hint,



          hintStyle: const TextStyle(


            color: Colors.white54,


          ),



          border: InputBorder.none,



          contentPadding:
          const EdgeInsets.symmetric(

            vertical: 18,

          ),


        ),


      ),


    );


  }


}