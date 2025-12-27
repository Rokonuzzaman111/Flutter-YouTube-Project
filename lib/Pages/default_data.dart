import 'package:flutter/material.dart';
import 'package:youtube_project/Pages/gaming.dart';
import 'package:youtube_project/Pages/history_page.dart';

import 'package:youtube_project/Pages/home.dart';
import 'package:youtube_project/Pages/music.dart';

import 'package:youtube_project/Pages/shorts_page.dart';
import 'package:youtube_project/Pages/sports.dart';
import 'package:youtube_project/Pages/subscribe_page.dart';
import 'package:youtube_project/Pages/youtube_premium.dart';
import 'package:youtube_project/Pages/yt_kids.dart';
import 'package:youtube_project/Pages/yt_music.dart';
import 'package:youtube_project/Pages/yt_studio.dart';









class CustomDelegateSearch extends SearchDelegate{

  List<String> searchTerms=[
"App development for beginners",
"Mobile app development tutorial",
"Android app development full course",
"App development in Java",
"Android app development in Kotlin",
"Android Studio tutorial",
"Android Firebase tutorial",
"iOS app development tutorial",
"Swift app development",
"Flutter app development",
"React Native tutorial",
"Flutter vs React Native",
"Cross platform app development",
"Firebase app development",
"Firebase authentication tutorial",
"REST API for mobile app",
"Mobile app UI design",
"Figma app design tutorial",
"Material UI app design",
"App monetization tutorial"
"AI app development",
"Real world app development",
"App clone tutorial",
  ];


  @override
 List<Widget> buildActions(BuildContext context){
    return [
      IconButton(
        onPressed: (){
          query = '';

        },
      icon: Icon(Icons.clear)
      )

    ];

  }



   @override
  Widget buildLeading(BuildContext context){
    return IconButton(
    onPressed: (){
      close (context, null);


    }, 
    icon: Icon(Icons.arrow_back)
    );
    
  }



   @override
  Widget buildResults(BuildContext context){
    List<String> matchQuery =[];

    for(var Items in searchTerms ){
      if(Items.toLowerCase().contains(query.toLowerCase())){
        matchQuery.add(Items);

      }

    }
    
    return ListView.builder(
        itemCount: matchQuery.length,
        itemBuilder: (context, index){
          var result = matchQuery [index];

          return ListTile(
            title: Text(result),
            onTap: () {
              query = result;
            },
          );


        }

        

      );




    
  }



   @override
  Widget buildSuggestions(BuildContext context){

     List<String> matchQuery =[];

    for(var Items in searchTerms ){
      if(Items.toLowerCase().contains(query.toLowerCase())){
        matchQuery.add(Items);

      }

    }
    
    return ListView.builder(
        itemCount: matchQuery.length,
        itemBuilder: (context, index){
          var result = matchQuery [index];

          return ListTile(
            title: Text(result),
            onTap: () {
              query = result;
            },
          );


        }

        

      );




    
  }



    
  }


  






//BottomNavBar


 Widget DefaultBottomNavBar(BuildContext context, int currentindex){
   return BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    backgroundColor: Colors.black,
    unselectedItemColor: Colors.white,
    unselectedFontSize: 15,
    selectedItemColor: const Color.fromARGB(255, 255, 222, 237),
    selectedFontSize: 17,
   
    currentIndex: currentindex,



    onTap: (index) {
      if(index == 0){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
        

      }
      else if(index == 1){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> ShortsPage()));

      }

      else if(index == 2){
        bottomSheet(context);
        

      }

      else if(index == 3){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>SubscribePage()));

      }

      else if(index == 4){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>HistoryPage()));
        

      }
    },

 
    items: [
       BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/images/house.png", ), size: 23,), label: "Home"),
        BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/images/short-video.png", ), size: 23,), label: "Shorts"),
          BottomNavigationBarItem(icon: Padding(
            padding: const EdgeInsets.only(top: 7),
            child: ImageIcon(AssetImage("assets/images/add.png", ), size: 32,),
          ), label: '',),
          BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/images/play.png", ), size:23,), label: "Subscribe"),
           BottomNavigationBarItem(icon: SizedBox(
            height: 25,
            width: 25,
             child: CircleAvatar(
                     backgroundImage: AssetImage("assets/images/user.png",),
                   
                     
                     
               ),
           ),
             label: "You"
            )
   
      
    ] 
   );

 }




//bottomSheet For CreatPage

bottomSheet(BuildContext context){
    return showModalBottomSheet(
      
      
    context: context, 
    isScrollControlled: true,
    backgroundColor: Colors.black,
    builder: (BuildContext context){
      return SizedBox(
        height: MediaQuery.of(context).size.height * 0.96,
      
        width: double.infinity,
        child: Column(
          children: [
            Stack(
              children: [

              
            Container(
              height: 40,
              width: double.infinity,
              //color: Colors.amber,
              
              child: Row(
  
  children: [
    
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.clear, color: Colors.white),
        ),
        SizedBox(width: 7,),
        Text(
          "Create Post",
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
         SizedBox(width: 200,),
   
    Padding(
      padding: const EdgeInsets.only(top: 5),
      child: ElevatedButton(
        
        onPressed: () {},
        child: Text("Post"),
      ),
    ),
  ],
),
            )


            ],
            ),

            SizedBox(height: 50,),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: SizedBox(
                    height:55,
                    width: 55,
                    child: CircleAvatar(
                      backgroundImage: AssetImage("assets/images/p1.png"),
                    ),
                  ),
                ),
                Column(
                  children: [

                 
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Text("Hello Flutter", style: TextStyle(fontSize: 15, color: Colors.white),),
                ),
               

                 ],
                ),


              ],
            ),

            SizedBox(height: 25,),
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                style: TextStyle(color: Colors.white),
                maxLines: 20,
                decoration: InputDecoration(
                  hint: Text("What's on your mind?", style:TextStyle(fontSize: 13, color: const Color.fromARGB(255, 231, 224, 224)), )
                ),
              ),
            ),
            SizedBox(height: 10,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Container(
                    height: 80,
                    width: 80,
                    color: Colors.amber,
                  ),
                  SizedBox(width: 10,),

                   Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 96, 255, 223),
                  ),
                  SizedBox(width: 10,),
                 Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 255, 31, 214),
                  ),
                  SizedBox(width: 10,),

                   Container(
                    height: 80,
                    width:80,
                    color: const Color.fromARGB(255, 24, 230, 76),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 117, 135, 252),
                  ),
                  SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 227, 112, 77),
                  ),
                  SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 159, 52, 77),
                  ),
                  SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 85, 33, 126),
                  ),
                  SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 183, 165, 26),
                  ),
                  SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 178, 7, 184),
                  ),
                  SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 188, 8, 20),
                  ),
                  SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 48, 70, 5),
                  ),

                   SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 48, 70, 5),
                  ),

                   SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 48, 70, 5),
                  ),

                   SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 48, 70, 5),
                  ),


                   SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 48, 70, 5),
                  ),

                   SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 48, 70, 5),
                  ),

                   SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 48, 70, 5),
                  ),

                   SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 48, 70, 5),
                  ),

                   SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 48, 70, 5),
                  ),

                   SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 48, 70, 5),
                  ),

                   SizedBox(width: 10,),
                    Container(
                    height: 80,
                    width: 80,
                    color: const Color.fromARGB(255, 48, 70, 5),
                  ),
                  

                ],
              ),
            ),

            SizedBox(height: 10,),
            
            Row(
              
              children: [
                SizedBox(width: 20,),
                Icon(Icons.add_box, size: 25, color: Colors.white,),
                SizedBox(width: 20,),
                SizedBox (height: 20, width: 20, child: Image.asset("assets/images/icons2.png", fit: BoxFit.contain,)),
                 SizedBox(width: 20,),
                SizedBox(height: 20, width: 20, child: Image.asset("assets/images/Icon1.png", fit: BoxFit.contain))
              ],
            )



          ],
        ),
        
      );

      }
    );

  }


  //Drawer

  Widget DefaultDrawer(BuildContext context){
    return Drawer(
      
      backgroundColor: const Color.fromARGB(255, 30, 29, 29),
      
      child: ListView(
        children: [
          
        
               Row(
                 children: [
                   Padding(
                     padding: const EdgeInsets.all(10),
                     child: Image.asset(
                        "assets/images/youtube.png",
                        height: 40,
                        fit: BoxFit.contain,
                     
                             ),
                   ),
                 
          
      SizedBox(width: 6),
      // Title
       Text(
          "YouTube",
          style: TextStyle(
            color: Colors.white,
            fontSize: 26, 
            fontWeight: FontWeight.bold,
          ),
        ),
        ],
               ),
               SizedBox(height: 30,),

 

               InkWell(

                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Music()));
                },
                child: ListTile(
                leading: Image.asset("assets/images/musical-note.png", height: 20,
                width: 20,
                ),
                
                title: Text(
                  "Music",
                  style: TextStyle(color: Colors.white),
                ),
               ),
             ),  


                   InkWell(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Gaming()));
                    },
                    
                     child: ListTile(
                                     leading: Image.asset("assets/images/console.png", height: 20,
                                     width: 20,
                                     ),
                                     
                                     title: Text(
                                       "Gaming",
                                       style: TextStyle(color: Colors.white),
                                     ),
                                    ),
                   ),









                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Sports()));
                      },
                      child: ListTile(
                                      leading: Image.asset("assets/images/trophy.png", height: 20,
                                      width: 20,
                                      ),
                                      
                                      title: Text(
                                        "Sports",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                     ),
                    ),



               


             
               SizedBox(height: 25,),

               Divider(),
 

           InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>YoutubePremium()));
            },
               child:  ListTile(
                leading: Image.asset("assets/images/youtube.png", height: 20,
                width: 20,
                ),
                
                title: Text(
                  "YouTube Premium",
                  style: TextStyle(color: Colors.white),
                ),
               ),
              ), 

                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>YtStudio()));
                  },
                  child: ListTile(
                  leading: Image.asset("assets/images/studio.png", height: 20,
                  width: 20,
                  ),
                  
                  title: Text(
                    "Youtube Studio",
                    style: TextStyle(color: Colors.white),
                  ),
                                 ),
                ),

                InkWell(
                    onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>YtMusic()));
                  },

                  child: ListTile(
                  leading: Image.asset("assets/images/music1.png", height: 20,
                  width: 20,
                  ),
                  
                  title: Text(
                    "Youtube Music",
                    style: TextStyle(color: Colors.white),
                  ),
                                 ),
                ),

                 InkWell(
                    onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>YtKids()));
                  },
                   child: ListTile(
                                   leading: Image.asset("assets/images/kids.png", height: 20,
                                   width: 20,
                                   ),
                                   
                                   title: Text(
                    "Youtube Kids",
                    style: TextStyle(color: Colors.white),
                                   ),
                                  ),
                 ),

               SizedBox(height: 410,),
             
               Center(child: Text("Privacy Policy . Terms of Services", style: TextStyle(color: Colors.grey, fontSize: 12),)),
             
               
               

         
        ],
      ),
    );

  }


// castBottomSheet

 castBottomSheet(BuildContext context){
  return showModalBottomSheet(
  context: context, 
  isScrollControlled: true,
  backgroundColor: const Color.fromARGB(255, 0, 0, 0),
  builder: (BuildContext context){
   return Material(               
        color: Colors.black,          
        child: SizedBox(
          height: 120,
          width: double.infinity,
          child: Column(
            children: [
              ListTile(
                leading:IconButton(onPressed: (){}, icon: Icon(Icons.tv, size: 25,), color: Colors.white, ),
                title: const Text(
                  "65 Crystal UHD",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20
                  ),
          )
              ),

              

              ListTile(
                leading:IconButton(onPressed: (){}, icon: Icon(Icons.tv, size: 25,), color: Colors.white,),
                title: const Text(
                  "Link with TV code",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20
                  ),
          )
              )
        ],
      ),
        )
   );
  }
);
}