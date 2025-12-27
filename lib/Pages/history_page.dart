import 'package:flutter/material.dart';
import 'package:youtube_project/Pages/all_video_page.dart';
import 'package:youtube_project/Pages/default_data.dart';
import 'package:youtube_project/Pages/downloads.dart';
import 'package:youtube_project/Pages/movies.dart';
import 'package:youtube_project/Pages/playlist.dart';
import 'package:youtube_project/Pages/profile_page.dart';
import 'package:youtube_project/Pages/setting.dart';
import 'package:youtube_project/Pages/yourvideo.dart';
import 'package:youtube_project/Pages/youtube_premium.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {


  //outlinedbutton

  ButtonStyle get buttonStyle => OutlinedButton.styleFrom(
    backgroundColor: const Color.fromARGB(255, 49, 47, 47),
    foregroundColor: Colors.white


  );




  int currentindex = 4;



  @override
  Widget build(BuildContext context) {

    bool isCast = true;
    bool isNotification = true;
    bool isSearch = true;
    bool isSetting = true;






    return Scaffold(

       appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.black,
        toolbarHeight: 50,
        leading: IconButton(onPressed: (){
          setState(() {
            Navigator.pop(context);
          });

        }, icon: Icon(Icons.arrow_back, size: 25, color: Colors.white,)
        ),
      
        actions: [
          if (isCast)
            IconButton(
              onPressed: () {
                castBottomSheet(context);
              },
              icon: const Icon(
                Icons.cast,
                color: Colors.white,
                size: 27,
              ),
            ),

                      const SizedBox(width: 10),
          if (isNotification)
            IconButton(
              onPressed: () {
              
              },
              icon: const Icon(
                Icons.notifications,
                color: Colors.white,
                size: 27,
              ),
            ),
         
          const SizedBox(width: 10),
          if (isSearch)
            IconButton(
              onPressed: () {
                showSearch(
                  context: context,
                  delegate: CustomDelegateSearch(),
                );
              },
              icon: const Icon(
                Icons.search,
                color: Colors.white,
                size: 27,
              ),
            ),

              const SizedBox(width: 10),
          if (isSetting)
            IconButton(
              onPressed: () {
                setState(() {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Setting()));
                });
              
              },
              icon: const Icon(
                Icons.settings,
                color: Colors.white,
                size: 27,
              ),
            ),



        ]
       ) ,

       bottomNavigationBar: DefaultBottomNavBar(context, currentindex),

       body: SafeArea(
        child: ListView(
          children: [

            Column(
              children: [

                 SizedBox(height: 40,),

      InkWell(
        onTap: () {
          setState(() {
            Navigator.push(context, MaterialPageRoute(builder: (contex)=>ProfilePage()));
          });
        },
        



        child:Row(
  children: [

    
    
    Padding(
      padding: const EdgeInsets.only(left: 20),


      child: SizedBox(
        height: 60,
        width: 60,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          child: Image.asset(
            "assets/images/p10.png",
            fit: BoxFit.fill,
          ),
        ),
      ),
    ),

    SizedBox(width: 10,),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text( 
          "Getox Gamer",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
          ),
        
        ),
        SizedBox(height: 5,),
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text( 
            "View Channel ",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          
          ),
        ),
      ],
    )




  ],
),

),
     
      

      SizedBox(height: 20,),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            SizedBox(width: 5,),
            OutlinedButton(
              style: buttonStyle,
              onPressed: (){
                

            }, 
            child: Row(
              children: [
                Image.asset(
                  "assets/images/user-account.png",
                  height: 25,
                  width: 25,
                ),


                SizedBox(width: 8,),
                Text("Switch Account", style: TextStyle(color: Colors.white, fontSize: 13,  ),)

              ],
            )
            ),
            SizedBox(width: 15,),




            OutlinedButton(
              style: buttonStyle,
              onPressed: (){
                

            }, 
            child: Row(
              children: [
                Image.asset(
                  "assets/images/search.png",
                  height: 20,
                  width: 20,
                ),


                SizedBox(width: 8,),
                Text("Google Account", style: TextStyle(color: Colors.white, fontSize: 13,  ),)

              ],
            )
            ),
            SizedBox(width: 15,),


            OutlinedButton(
              style: buttonStyle,
              onPressed: (){
                

            }, 
            child: Row(
              children: [
                Image.asset(
                  "assets/images/incognito.png",
                  height: 25,
                  width: 25,
                ),


                SizedBox(width: 8,),
                Text("Turn on Incognito", style: TextStyle(color: Colors.white, fontSize: 13,  ),)

              ],
            )
            ),
            SizedBox(width: 15,),



            OutlinedButton(
              style: buttonStyle,
              onPressed: (){
                

            }, 
            child: InkWell(

              onTap: () {


                 showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent, 
          builder: (BuildContext context) {
            return Container(
              height: 350,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 37, 34, 34),  
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Share",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),

                  SizedBox(height: 10,),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                  
                 child: Row(
                    
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: CircleAvatar(
                              child: Image.asset("assets/images/whatsapp.png"),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              "Whatsapp",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),

                        ],
                      ),

                      SizedBox(width: 7,),


                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Image.asset("assets/images/facebook.png"),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              "Messanger",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),

                        ],
                      ),


                      SizedBox(width: 7,),


                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: CircleAvatar(
                              child: Image.asset("assets/images/twitter.png"),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              "Twitter",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),

                        ],
                      ),



                      SizedBox(width: 7,),


                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: CircleAvatar(
                              child: Image.asset("assets/images/fb1.png"),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              "Facebook",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),

                        ],
                      ),



                      SizedBox(width: 7,),


                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: CircleAvatar(
                              child: Image.asset("assets/images/instagram.png"),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              "Instagram",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),

                        ],
                      ),



                      SizedBox(width: 7,),


                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: CircleAvatar(
                              child: Image.asset("assets/images/blutooth.png"),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              "Blutooth",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),

                        ],
                      ),


                      SizedBox(width: 7,),


                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: CircleAvatar(
                              child: Image.asset("assets/images/telegram.png"),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              "Telegram",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),

                        ],
                      ),


                      SizedBox(width: 7,),


                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Image.asset("assets/images/gmail.png", height: 30,),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              "Gmail",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),

                        ],
                      ),


                       SizedBox(width: 7,),


                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: CircleAvatar(
                              child: Image.asset("assets/images/circle.png"),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              "Samgsung Notes",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),

                        ],
                      ),
                      

                    ],
                   ), 
                  ),
                  SizedBox(height: 10,),
                  Divider(thickness: 2.5, color: Colors.white,),

                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.grey,
                      child: Image.asset("assets/images/copy.png", height: 30,),
                    ),
                    title: Text('Copy Link', style: TextStyle(color: Colors.white, fontSize: 18),),
                  ),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.grey,
                      child: Image.asset("assets/images/share1.png", height: 22,),
                    ),
                    title: Text('Quick Share', style: TextStyle(color: Colors.white, fontSize: 18),),
                  ),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.grey,
                      child: Image.asset("assets/images/create.png", height: 30,),
                    ),
                    title: Text('Create Post', style: TextStyle(color: Colors.white, fontSize: 18),),
                  ),



                ],
              )
            );
          },
        );
                








              },
              child: Row(
                children: [
                  Image.asset(
                    "assets/images/share2.png",
                    height: 20,
                    width:20,
                  ),
              
              
                  SizedBox(width: 8,),
                  Text("Share Channel", style: TextStyle(color: Colors.white, fontSize: 13,  ),)
              
                ],
              ),
            )
            ),
            SizedBox(width: 15,),

          ],
        ),

      ),

      SizedBox(height: 23,),

      Padding(
        padding: const EdgeInsets.only(left: 15),
        child: Row(
          children: [
            Text("History",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18
            ),
            
            ),
            SizedBox(width: 285,),

                OutlinedButton(
              style: buttonStyle,
              onPressed: (){

               }, 
            child:
                Text("View All", style: TextStyle(color: Colors.white, fontSize: 12,),)

              
          
            ),

        
        
          ],
        ),
      ),

      SizedBox(height: 10,),
      
      SingleChildScrollView(
            scrollDirection: Axis.horizontal,
         
          child: Row(
               mainAxisAlignment: MainAxisAlignment.start,
              children: [
             SizedBox(width:  10,), 
               Container(
                  height: 160,
                   width: 270,
                   
                   decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(21)
                    
                   ),

                   child:  GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>AllVideoPage(
                  videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4"
                  )));

              },
              child: Hero(
              tag: "heroVideo", 
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child:  Image.network(
                "https://fiverr-res.cloudinary.com/images/q_auto,f_auto/gigs/244299172/original/dbd97d5420e15853a757a93ca01ec1bcd8833974/design-3-amazing-youtube-thumbnail-in-12-hours.jpg",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),
         
        
               SizedBox(width:  10,), 
               Container(
                  height: 160,
                   width: 270,
                   
                   decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(25)
                    
                   ),

                   child:  GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>AllVideoPage(
                  videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4"
                  )));

              },
              child: Hero(
              tag: "heroVideo", 
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child:  Image.network(
                "https://i.ytimg.com/vi/FFZSgalRSQQ/maxresdefault.jpg",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),







                SizedBox(width:  10,), 
               Container(
                  height: 160,
                   width: 270,
                   
                   decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(21)
                    
                   ),

                   child:  GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>AllVideoPage(
                  videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4"
                  )));

              },
              child: Hero(
              tag: "heroVideo", 
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child:  Image.network(
                "https://i.ytimg.com/vi/EkiiLSZANyM/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLCWYHwAJZjhnKuyQH7P_Bc1cuyp9Q",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),




               SizedBox(width:  10,), 
               Container(
                  height: 160,
                   width: 270,
                   
                   decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(21)
                    
                   ),

                   child:  GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>AllVideoPage(
                  videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4"
                  )));

              },
              child: Hero(
              tag: "heroVideo", 
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child:  Image.network(
                "https://img.freepik.com/free-psd/creative-youtube-thumbnail-design-template_505751-6059.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),

               
                SizedBox(width:  10,), 
               Container(
                  height: 160,
                   width: 270,
                   
                   decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(21)
                    
                   ),

                   child:  GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>AllVideoPage(
                  videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4"
                  )));

              },
              child: Hero(
              tag: "heroVideo", 
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child:  Image.network(
                "https://img.freepik.com/premium-psd/attractive-new-creative-youtube-thumbnail-design_941802-3527.jpg?w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),


             
              ],
            ),
           )  ,




            


              
               SizedBox(height: 24,),

      Padding(
        padding: const EdgeInsets.only(left: 15),
        child: Row(
          children: [
            Text("Playlists",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18
             ),
            
            ),

            SizedBox(width: 230,),

            Icon(Icons.add, size: 25, color: Colors.white,),
            SizedBox(width: 20,),

                OutlinedButton(
              style: buttonStyle,
              onPressed: (){

               }, 
            child:
                Text("View All", style: TextStyle(color: Colors.white, fontSize: 12,),)

              
          
            ),
            

          ],
        ),
      ),

      SizedBox(height: 10,),
      SingleChildScrollView(
            scrollDirection: Axis.horizontal,
         
          child: Row(
               mainAxisAlignment: MainAxisAlignment.start,
              children: [
             SizedBox(width:  10,), 
               Container(
                  height: 150,
                   width: 250,
                   
                   decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(21)
                    
                   ),

                   child:  GestureDetector(
              onTap: () {
               Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage(
                  
                  )));


              },
              child: Hero(
              tag: "heroVideo", 
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child:  Image.network(
                "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),
         
        
               SizedBox(width:  10,), 
               Container(
                  height: 150,
                   width: 250,
                   
                   decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(21)
                    
                   ),

                   child:  GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage(
                  
                  )));


              },
              child: Hero(
              tag: "heroVideo", 
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child:  Image.network(
                "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),







                SizedBox(width:  10,), 
               Container(
                  height: 150,
                   width: 250,
                   
                   decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(21)
                    
                   ),

                   child:  GestureDetector(
              onTap: () {
               Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage(
                  
                  )));


              },
              child: Hero(
              tag: "heroVideo", 
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child:  Image.network(
                "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),




               SizedBox(width:  10,), 
               Container(
                  height: 150,
                   width: 250,
                   
                   decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(21)
                    
                   ),

                   child:  GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage(
                  
                  )));

              },
              child: Hero(
              tag: "heroVideo", 
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child:  Image.network(
                "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),

               
                SizedBox(width:  10,), 
               Container(
                  height: 150,
                   width: 250,
                   
                   decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(21)
                    
                   ),

                   child:  GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage(
                  
                  )));

              },
              child: Hero(
              tag: "heroVideo", 
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child:  Image.network(
                "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),


             
              ],
            ),
           )  ,


           SizedBox(height: 16,),

           Padding(
             padding: const EdgeInsets.only(left: 6),
             child: InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>YourVideo()));
              },
               child: ListTile(
                leading: Image.asset("assets/images/yt.png",
                height: 20,
                width: 20,
                ),
                title: Text("Your videos",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
               
                   ),
                ),
               
               ),
             ),
           ),

         

           InkWell(
            onTap:(){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Download()));
            },
             child: ListTile(
              leading: Icon(Icons.download, size: 25, color: Colors.white, ),
              title: Text("Downloads",
                 style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
             
                 ),
              ),
             
             ),
           ),

        


           Padding(
             padding: const EdgeInsets.only(left: 3),
             child: InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Movies()));
              },
               child: ListTile(
                leading: Image.asset("assets/images/clapperboard.png",
                height: 20,
                width: 20,
                ),
                title: Text("Movies",
                   style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
               
                   ),
                ),
               
               ),
             ),
           ),
           SizedBox(height: 8,),
           Divider(color: Colors.white, thickness: 0.8,),


              Padding(
             padding: const EdgeInsets.only(left: 6),
             
             child: InkWell(
              onTap: (){
                setState(() {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>YoutubePremium()));
                });
              } ,

             
             
            child: ListTile(
              leading: Image.asset("assets/images/youtube.png",
              height: 20,
              width: 20,
              ),
              title: Text("Get Youtube Premium",
                 style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
             
                 ),
              ),
             
             ),
             ),
           ),

           

     














              ],
            )

           








          ]
        )
       
       
       ),














   backgroundColor: Colors.black,
    );
    
  }
}