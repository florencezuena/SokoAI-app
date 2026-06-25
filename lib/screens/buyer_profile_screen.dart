import 'package:flutter/material.dart';
import 'buyer_home_screen.dart';



class BuyerProfileScreen extends StatefulWidget {

  const BuyerProfileScreen({super.key});


  @override
  State<BuyerProfileScreen> createState() =>
      _BuyerProfileScreenState();

}



class _BuyerProfileScreenState extends State<BuyerProfileScreen> {


  String? selectedInterest;

  bool hidePassword = true;



  final List<String> interests = [


    "Fashion",

    "Electronics",

    "Phones",

    "Food & Groceries",

    "Beauty",

    "Home",

    "Fitness",

    "Services",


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



                const SizedBox(height: 35),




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


                    Icons.person_outline,


                    size: 45,


                    color: Colors.white,


                  ),


                ),




                const SizedBox(height: 25),




                const Text(


                  "Create your buyer profile",


                  textAlign: TextAlign.center,


                  style: TextStyle(


                    fontSize: 26,


                    fontWeight: FontWeight.bold,


                    color: Colors.white,


                  ),


                ),





                const SizedBox(height: 10),




                const Text(


                  "Help SokoAI personalize your shopping experience",


                  textAlign: TextAlign.center,


                  style: TextStyle(


                    color: Colors.white70,


                    fontSize: 15,


                  ),


                ),





                const SizedBox(height: 30),




                _inputField(

                  Icons.person,

                  "Full name",

                ),




                const SizedBox(height: 15),




                _inputField(

                  Icons.email_outlined,

                  "Email address",

                ),




                const SizedBox(height: 15),




                _inputField(

                  Icons.phone_outlined,

                  "Phone number",

                ),




                const SizedBox(height: 15),




                _inputField(

                  Icons.location_on_outlined,

                  "Location",

                ),




                const SizedBox(height: 15),




                Container(


                  decoration: BoxDecoration(


                    color: Colors.white10,


                    borderRadius:
                    BorderRadius.circular(16),


                  ),




                  child: TextField(


                    obscureText: hidePassword,



                    style: const TextStyle(

                      color: Colors.white,

                    ),



                    decoration: InputDecoration(


                      prefixIcon: const Icon(

                        Icons.lock_outline,

                        color: Colors.white54,

                      ),




                      hintText:

                      "Create password",




                      hintStyle:

                      const TextStyle(

                        color: Colors.white54,

                      ),




                      suffixIcon: IconButton(


                        icon: Icon(


                          hidePassword

                              ? Icons.visibility_off

                              : Icons.visibility,


                          color: Colors.white54,


                        ),




                        onPressed: () {


                          setState(() {


                            hidePassword =
                            !hidePassword;


                          });


                        },


                      ),



                      border:

                      InputBorder.none,


                    ),


                  ),


                ),





                const SizedBox(height: 25),




                Container(


                  padding:
                  const EdgeInsets.symmetric(horizontal:15),




                  decoration: BoxDecoration(


                    color: Colors.white10,


                    borderRadius:
                    BorderRadius.circular(16),


                  ),




                  child: DropdownButtonHideUnderline(


                    child: DropdownButton<String>(


                      value: selectedInterest,



                      isExpanded: true,



                      hint: const Text(


                        "Shopping interest",


                        style:

                        TextStyle(

                          color: Colors.white54,

                        ),


                      ),




                      dropdownColor:

                      const Color(0xff202020),




                      items:

                      interests.map((item){



                        return DropdownMenuItem(


                          value:item,



                          child: Text(


                            item,


                            style:

                            const TextStyle(

                              color: Colors.white,

                            ),


                          ),


                        );


                      }).toList(),




                      onChanged:(value){


                        setState((){


                          selectedInterest=value;


                        });


                      },


                    ),


                  ),


                ),





                const SizedBox(height:40),





                SizedBox(


                  width:double.infinity,


                  height:58,



                  child:ElevatedButton(



                    onPressed:(){



                      Navigator.pushReplacement(


                        context,


                        MaterialPageRoute(


                          builder:(_)=>

                          const BuyerHomeScreen(),


                        ),


                      );



                    },




                    style:

                    ElevatedButton.styleFrom(



                      backgroundColor:

                      Theme.of(context)

                          .colorScheme

                          .secondary,



                      shape:

                      RoundedRectangleBorder(



                        borderRadius:

                        BorderRadius.circular(18),


                      ),


                    ),




                    child:

                    const Text(


                      "Create Profile & Start Shopping",



                      style:

                      TextStyle(


                        fontSize:17,


                        fontWeight:

                        FontWeight.w600,


                      ),


                    ),



                  ),


                ),




                const SizedBox(height:25),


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

      ){



    return Container(


      decoration:BoxDecoration(


        color:Colors.white10,


        borderRadius:

        BorderRadius.circular(16),


      ),



      child:TextField(



        style:

        const TextStyle(

          color:Colors.white,

        ),




        decoration:InputDecoration(


          prefixIcon:

          Icon(

            icon,

            color:Colors.white54,

          ),




          hintText:hint,



          hintStyle:

          const TextStyle(

            color:Colors.white54,

          ),



          border:

          InputBorder.none,


          contentPadding:

          const EdgeInsets.symmetric(

            vertical:18,

          ),


        ),


      ),


    );


  }


}