import 'package:flutter/material.dart';


class AddProductScreen extends StatefulWidget {

  const AddProductScreen({super.key});


  @override
  State<AddProductScreen> createState() =>
      _AddProductScreenState();

}



class _AddProductScreenState extends State<AddProductScreen> {


  String? selectedCategory;



  final List<String> categories = [

    "Fashion & Clothing",
    "Electronics",
    "Phones & Accessories",
    "Beauty & Cosmetics",
    "Food & Groceries",
    "Home & Furniture",
    "Automotive",
    "Sports & Fitness",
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



                const SizedBox(height: 40),



                const Text(


                  "Add Product",


                  style: TextStyle(


                    fontSize: 28,


                    fontWeight: FontWeight.bold,


                    color: Colors.white,


                  ),


                ),



                const SizedBox(height: 10),



                const Text(


                  "Create your product listing",


                  style: TextStyle(


                    color: Colors.white70,


                    fontSize: 16,


                  ),


                ),



                const SizedBox(height: 35),




                Container(


                  height: 140,


                  width: double.infinity,


                  decoration: BoxDecoration(


                    color: Colors.white10,


                    borderRadius:
                    BorderRadius.circular(20),


                  ),


                  child: const Column(


                    mainAxisAlignment:
                    MainAxisAlignment.center,


                    children: [



                      Icon(


                        Icons.image_outlined,


                        size: 45,


                        color: Colors.white54,


                      ),



                      SizedBox(height: 10),



                      Text(


                        "Add Product Image",


                        style: TextStyle(


                          color: Colors.white54,


                        ),


                      )


                    ],


                  ),


                ),




                const SizedBox(height: 25),




                _inputField(

                  Icons.shopping_bag_outlined,

                  "Product name",

                ),




                const SizedBox(height: 16),




                _inputField(

                  Icons.description_outlined,

                  "Product description",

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


                      isExpanded: true,


                      hint: const Text(

                        "Product category",

                        style: TextStyle(

                          color: Colors.white54,

                        ),

                      ),



                      dropdownColor:
                      const Color(0xff202020),



                      items:
                      categories.map((item) {



                        return DropdownMenuItem(


                          value: item,


                          child: Text(


                            item,


                            style: const TextStyle(

                              color: Colors.white,

                            ),

                          ),


                        );


                      }).toList(),



                      onChanged: (value){


                        setState(() {


                          selectedCategory = value;


                        });


                      },

                    ),

                  ),

                ),




                const SizedBox(height: 16),




                _inputField(

                  Icons.attach_money,

                  "Price",

                ),




                const SizedBox(height: 16),




                _inputField(

                  Icons.location_on_outlined,

                  "Product location",

                ),




                const SizedBox(height: 35),




                SizedBox(


                  width: double.infinity,


                  height: 58,



                  child: ElevatedButton(


                    onPressed: () {


                      ScaffoldMessenger.of(context)
                          .showSnackBar(


                        const SnackBar(

                          content:

                          Text("Product listed 🚀"),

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


                      "Publish Product",


                      style: TextStyle(


                        fontSize: 18,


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


      ),


    );


  }





  Widget _inputField(

      IconData icon,

      String hint,

      ) {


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