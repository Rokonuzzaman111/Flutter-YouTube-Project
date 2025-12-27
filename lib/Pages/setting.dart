import 'package:flutter/material.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: (){
            setState(() {
              Navigator.pop(context);
            });
              
        }, 
        icon: Icon(Icons.arrow_back,  size: 26, color: Colors.white,)
       
        
        ),
        title: Text("Settings",
        style: TextStyle(
          color: Colors.white,
          fontSize: 23,
        ), 
        
        ),
      ),

      body: ListView(
        children: [
          SizedBox(height: 15,),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(
              "Account",
              style: TextStyle(
            color: Colors.white,
            fontSize: 22,
              )
            ),
          ),
          SizedBox(height: 10,),

           Column(
              children: [
              
                 Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s10.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Text("General",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),

                Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/user-account.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Switch account",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),



              Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s9.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Family Center",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),


                  Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s8.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Languages",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),




  Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/analysis.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Time management",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),




  Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s4.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Notifications",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),



  Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s7.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Purchases and memberships",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),




  Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s6.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Billings and payments",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),



  Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s11.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Manage all history",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),




  Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s5.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Your data is YouTube",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),



  Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s3.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Privacy",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),




  Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s2.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Connected apps",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 19,),



  Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s1.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Try experimental new features ",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                SizedBox(height: 25,),
                Divider(color: Colors.grey, thickness: 0.3,),
                SizedBox(height: 5,),


              ],
            ),

             Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(
              "Video and audio preferences",
              style: TextStyle(
            color: Colors.white,
            fontSize: 22,
              )
            ),
          ),
          SizedBox(height: 20,),

          Column(
            children: [
                               Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s12.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Video quality preferences",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                 SizedBox(height: 19,),


                                 Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s13.png",
              height: 20,
              width: 20,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("playback",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                 SizedBox(height: 19,),


                                 Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s14.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Captions",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

           SizedBox(height: 19,),

                                 Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s15.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Data saving",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

            SizedBox(height: 19,),
                                 Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/downlaod.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Downloads",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

             SizedBox(height: 19,),

                                 Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s16.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Live chat",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

         SizedBox(height: 19,),

                                 Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s17.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Accessibility",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

         SizedBox(height: 19,),

                                 Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/tv.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Text("Watch on TV",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),
                         


                SizedBox(height: 25,),
                Divider(color: Colors.grey, thickness: 0.3,),
                SizedBox(height: 5,),






               
            ],
          ),

            Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(
              "Help and policy",
              style: TextStyle(
            color: Colors.white,
            fontSize: 22,
              )
            ),
          ),
          SizedBox(height: 20,),

          Column(
            children: [
              Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s19.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Help",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                 SizedBox(height: 19,),


                                 Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/file.png",
              height: 20,
              width: 20,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Youtube Terms of Services",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

                 SizedBox(height: 19,),


                                 Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s21.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("Send feedback",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

           SizedBox(height: 19,),






           
                                 Row(
                  children: [
                    SizedBox(width: 15,),
                    Image.asset("assets/images/s20.png",
              height: 23,
              width: 23,
              ),
              SizedBox(width: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Text("About",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                             
                   ),
                ),
              ),

                  ],
                ),

               
            ],
          ),


            



          




        
          
          
          
          
          
          
          
          
          
          
          
          
          
       





        ],
      ),



















         backgroundColor: Colors.black,
    );
    

  }
}