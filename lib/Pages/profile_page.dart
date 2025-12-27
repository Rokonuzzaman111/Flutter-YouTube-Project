import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_project/Pages/all_video_page.dart';
import 'package:youtube_project/Pages/default_data.dart';
import 'package:youtube_project/Pages/history_page.dart';

import 'package:youtube_project/Pages/home.dart';
import 'package:youtube_project/Pages/playlist.dart';

import 'package:youtube_project/Pages/shorts_page.dart';
import 'package:youtube_project/Pages/subscribe_page.dart';

class ProfilePage extends StatefulWidget {
  
   ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePage();
}

class _ProfilePage extends State<ProfilePage> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(""))

     .. initialize().then((_){
      setState(() {
        
      });
    }

    );
  }



  @override
void dispose() {
  _controller.dispose();
 
  super.dispose();
}


  







  //ElevetedButton
  
   ButtonStyle get buttonStyle => ElevatedButton.styleFrom(
     
      backgroundColor:  const Color.fromARGB(201, 46, 43, 43) ,

      foregroundColor:   const Color.fromARGB(255, 255, 255, 255),
      fixedSize: Size(300, 20),
      textStyle: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20))
      ),
    );

    bool isSubscribed = false;

    //

  String? activeButton;

  //

  int? _currentIndex;





  int currentindex = 4;
  @override
  Widget build(BuildContext context) {
    bool isCast = true;
    bool isDots = true;
    bool isSearch = true;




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
          if (isDots)
            IconButton(
              onPressed: () {

       showModalBottomSheet(
  context: context, 
  isScrollControlled: true,
  backgroundColor: const Color.fromARGB(255, 0, 0, 0),
  builder: (BuildContext context){
   return Material(               
        color:  const Color.fromARGB(255, 39, 38, 38),          
        child: SizedBox(
          height: 300,
          width: double.infinity,
          child: Column(
            children: [
              ListTile(
                leading:IconButton(onPressed: (){}, icon: Icon(Icons.share, size: 20,), color: Colors.white, ),
                title: const Text(
                  "Share",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15
                  ),
          )
              ),

              

               ListTile(
                leading:IconButton(onPressed: (){}, icon: Icon(Icons.info, size: 20,), color: Colors.white, ),
                title: const Text(
                  "About Channel",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15
                  ),
          )
              ),

               ListTile(
                leading:IconButton(onPressed: (){}, icon: Icon(Icons.dangerous_outlined, size: 20,), color: Colors.white, ),
                title: const Text(
                  "Hide user from my channel",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15
                  ),
          )
              ),


               ListTile(
                leading:IconButton(onPressed: (){}, icon: Icon(Icons.flag, size: 20,), color: Colors.white, ),
                title: const Text(
                  "Report user",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15
                  ),
          )
              ),
               ListTile(
                leading:IconButton(onPressed: (){}, icon: Icon(Icons.question_mark_outlined, size: 20,), color: Colors.white, ),
                title: const Text(
                  "Help and feedback",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15
                  ),
          )
              ),


              





        ],
      ),
        )
   );
  }
);







              },
              icon: const Icon(
                Icons.more_vert,
                color: Colors.white,
                size: 27,
              ),
            ),



        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    backgroundColor: Colors.black,
      currentIndex: _currentIndex ?? 0,

  selectedItemColor:
      _currentIndex == null ? Colors.white : const Color.fromARGB(255, 255, 222, 237),

  unselectedItemColor: Colors.white,

  onTap: (index) {
    setState(() {
      _currentIndex = index;
    });

    if (index == 0) {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => HomePage()));
    } else if (index == 1) {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => ShortsPage()));
    } else if (index == 2) {
      bottomSheet(context);
    } else if (index == 3) {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => SubscribePage()));
    } else if (index == 4) {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => HistoryPage()));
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
   ),
      body: SafeArea(
        child: Column(
          
          children: [
            SizedBox(height: 5,),
            //bannar
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Container(
                height: 127,
                width: 456,
                decoration: BoxDecoration(
                color: Colors.amber,
                  borderRadius: BorderRadius.circular(25)
              
                ),

              child:ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset(
                "assets/images/hq720.jpg",
                fit: BoxFit.fill,
              
              ),
             ) 
              ),
            ),
            SizedBox(height: 40,),


            ListTile(
              leading: CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,

                child: ClipOval(
                    child: Image.asset("assets/images/p7.png", height: 60,),
               ),
              ),
              title: Text(
                "Getox Gamer",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,

                ),
              ),
              subtitle:  Text(
                "556k subscriber . 186 videos",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,

                ),
              ),
              
            ),
            SizedBox(height: 20,),
  

  Row(
    children: [

    
             Padding(
               padding: const EdgeInsets.only(left: 15),
               child: ElevatedButton(
                        style: buttonStyle,
                        onPressed: (){
                          setState(() {
                             isSubscribed = !isSubscribed;
                          });
               
                        }, 
                       
                      child: Text(
                        
                        "Manage Videos",
               
                        style: TextStyle(
                          fontSize: 10
                        ),
                      )
                      ),
             ),

                    SizedBox(width: 20,),

                    Container(
                      height: 45,
                      width:45,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: const Color.fromARGB(201, 46, 43, 43) ,
                      ),
                      child: Center(
                        child: Image.asset("assets/images/analysis.png", height: 18, width: 18,),
                      ),
                    ),

                     SizedBox(width: 8,),

                    Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: const Color.fromARGB(201, 46, 43, 43) ,
                      ),
                      child: Center(
                        child: Image.asset("assets/images/pencil.png", height: 18, width: 18,),
                      ),
                    ),




      
      ],
  ), 

                    SizedBox(height: 12,),

                  
                    

            DefaultTabController(
     length: 5,
    child: Expanded(
    child: Column(
      children: [
        TabBar(
          dividerColor: const Color.fromARGB(255, 32, 32, 32),
          isScrollable: true,
          labelColor: Colors.white,
          indicatorColor: Colors.white,
          labelPadding: EdgeInsetsGeometry.only(right: 30),
          unselectedLabelColor: Colors.grey,
          
          tabs: const [
            Tab(text: "Home"),
            Tab(text: "Videos"),
            Tab(text: "Shorts"),
            Tab(text: "Playlists"),
            Tab(text: "Posts"),
          ],
        ),

        Expanded(
          child: TabBarView(
            children: [
              //Home
               ListView(
      scrollDirection: Axis.vertical,
      children: [

       Column(
        children: [
          Container(
            height: 235,
            width: 445,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            
              
            ),
            child: GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>AllVideoPage(
                  videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4"
                  )));

              },
              child: Hero(
              tag: "heroVideo", 
              child: Image.network(
                "https://i.ytimg.com/vi/FaiG3OcG4mg/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLDl3eK5lQHBHs-sQu75GJ0yTZ-ZXw",
                fit: BoxFit.fill,
                )
              ),
            ),
          ),
         

          Container(
            height: 75,
            color: Colors.black,
         
               child:  ListTile(
                  leading: CircleAvatar(
                 child: Image.asset("assets/images/p4.png", height: 60, width: 60,),
                  ),
                  title: Wrap(
                    children: [
                  Text("How to Build a YouTube Style Video Streaming App in Flutter from Scratch | Step by Step Guide ", 
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14
                  ),
                ),
               ],
             ),
                  subtitle: Text(
                    "CodeX  100k views . 5 days ago",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 206, 190, 190)
                    ),
                  ),
                )
                 
            
           
          ),


          SizedBox(height: 18,),
          Padding(
            padding: const EdgeInsets.only(right: 360),
            child: Text("For You", style: TextStyle(color: Colors.white, fontSize: 17),),
          ),
          SizedBox(height: 10,),


          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Stack(
                  children: [
                    Container(
                      height: 275,
                      width: 316,
//color: Colors.amber,
                    ),
                    Positioned(
                      left: 10,
                      child:  Container(
                  height: 180,
                   width: 300,
                   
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
                "https://img.freepik.com/premium-psd/youtube-video-thumbnail-design-background-business-video_1101917-4158.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),
                
                   
                    ),

                    Positioned(
                      top: 185,
                      left: 18,
                       right: 8,
                      child:
                     
                      Text(
                            "The Day Lionel Messi and Kylian Mbappé Shocked and Play each Other!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              
                              
                            ),
                            softWrap: true,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                          ),
                       
                    
                    ),

               

                       Positioned(
                      top: 230,
                      left: 18,
                      child:
                        Text(
                          "Football Club",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                        ),
                    
                    ),


                     Positioned(
                      top: 250,
                      left: 18,
                      child:
                        Text(
                          "7.6M views . 8 month ago",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                        ),
                    
                    ),


                  
                
                  ],
                ),

                //2


                 Stack(
                  children: [
                    Container(
                      height: 275,
                      width: 316,
                    // color: Colors.amber,
                    ),
                    Positioned(
                      left: 10,
                      child:  Container(
                  height: 180,
                   width: 300,
                   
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
                "https://img.freepik.com/premium-photo/black-green-modern-youtube-thumbnail-1_1197616-456.jpg",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),
                
                   
                    ),

                    Positioned(
                      top: 185,
                      left: 18,
                       right: 8,
                      child:
                     
                      Text(
                            "The Day Lionel Messi and Kylian Mbappé Shocked and Play each Other!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              
                              
                            ),
                            softWrap: true,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                          ),
                       
                    
                    ),

               

                       Positioned(
                      top: 230,
                      left: 18,
                      child:
                        Text(
                          "Football Club",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                        ),
                    
                    ),


                     Positioned(
                      top: 250,
                      left: 18,
                      child:
                        Text(
                          "7.6M views . 8 month ago",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                        ),
                    
                    ),


                  
                
                  ],
                ),




//3





                          Stack(
                  children: [
                    Container(
                      height: 275,
                      width: 316,
                   //  color: Colors.amber,
                    ),
                    Positioned(
                      left: 10,
                      child:  Container(
                  height: 180,
                   width: 300,
                   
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
                "https://img.freepik.com/premium-vector/creative-youtube-thumbnail-social-media-cover-design_502601-1541.jpg",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),
                
                   
                    ),

                    Positioned(
                      top: 185,
                      left: 18,
                       right: 8,
                      child:
                     
                      Text(
                            "The Day Lionel Messi and Kylian Mbappé Shocked and Play each Other!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              
                              
                            ),
                            softWrap: true,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                          ),
                       
                    
                    ),

               

                       Positioned(
                      top: 230,
                      left: 18,
                      child:
                        Text(
                          "Football Club",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                        ),
                    
                    ),


                     Positioned(
                      top: 250,
                      left: 18,
                      child:
                        Text(
                          "7.6M views . 8 month ago",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                        ),
                    
                    ),


                  
                
                  ],
                ),




//4


                     Stack(
                  children: [
                    Container(
                      height: 275,
                      width: 316,
                   //  color: Colors.amber,
                    ),
                    Positioned(
                      left: 10,
                      child:  Container(
                  height: 180,
                   width: 300,
                   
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
                "https://img.freepik.com/premium-psd/youtube-video-thumbnail-web-banner-template-business_776674-1145958.jpg",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),
                
                   
                    ),

                    Positioned(
                      top: 185,
                      left: 18,
                       right: 8,
                      child:
                     
                      Text(
                            "The Day Lionel Messi and Kylian Mbappé Shocked and Play each Other!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              
                              
                            ),
                            softWrap: true,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                          ),
                       
                    
                    ),

               

                       Positioned(
                      top: 230,
                      left: 18,
                      child:
                        Text(
                          "Football Club",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                        ),
                    
                    ),


                     Positioned(
                      top: 250,
                      left: 18,
                      child:
                        Text(
                          "7.6M views . 8 month ago",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                        ),
                    
                    ),


                  
                
                  ],
                ),
//5

                     


                      Stack(
                  children: [
                    Container(
                      height: 275,
                      width: 316,
                   //  color: Colors.amber,
                    ),
                    Positioned(
                      left: 10,
                      child:  Container(
                  height: 180,
                   width: 300,
                   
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
                "https://img.freepik.com/premium-psd/how-use-chatgpt-pro-guide-10-minutes_1060129-251.jpg",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),
                
                   
                    ),

                    Positioned(
                      top: 185,
                      left: 18,
                       right: 8,
                      child:
                     
                      Text(
                            "The Day Lionel Messi and Kylian Mbappé Shocked and Play each Other!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              
                              
                            ),
                            softWrap: true,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                          ),
                       
                    
                    ),

               

                       Positioned(
                      top: 230,
                      left: 18,
                      child:
                        Text(
                          "Football Club",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                        ),
                    
                    ),


                     Positioned(
                      top: 250,
                      left: 18,
                      child:
                        Text(
                          "7.6M views . 8 month ago",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                        ),
                    
                    ),


                  
                
                  ],
                ),



              ],
            )
          ),

          








           SizedBox(height: 18,),
            Padding(
            padding: const EdgeInsets.only(right: 310),
            child: Text("Popular Videos", style: TextStyle(color: Colors.white, fontSize: 15),),
          ),

          SizedBox(height: 25,),

          Row(
            children: [
              SizedBox(width: 10,),
               Container(
                height: 110,
                width: 190,
                
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 0, 0, 0),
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
                "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg?resize=752x&vertical=center",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),




            

              SizedBox(width: 10,),
         Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Creative youtube thumbnail design template | Free PSD",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.6,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
        
            const SizedBox(height: 6),
        
            Text(
              "1.5M views · 2 years ago",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
         ) 







            ],
          ),

          SizedBox(height: 10,),

            Row(
            children: [
              SizedBox(width: 10,),
               Container(
                height: 110,
                width: 190,
                
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 0, 0, 0),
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
                "https://img.freepik.com/psd-premium/youtube-thumbnail-design-vorlage_941802-4723.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),




            

              SizedBox(width: 10,),
         Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Creative youtube thumbnail design template | Free PSD",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.6,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
        
            const SizedBox(height: 6),
        
            Text(
              "1.5M views · 2 years ago",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
         ) 



            ],
          ),


           SizedBox(height: 10,),

            Row(
            children: [
              SizedBox(width: 10,),
               Container(
                height: 110,
                width: 190,
                
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 0, 0, 0),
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
                "https://img.freepik.com/premium-psd/youtube-video-thumbnail-web-banner-template-business-video-with-youtube-marketing-company_797457-134.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),




            

              SizedBox(width: 10,),
         Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Creative youtube thumbnail design template | Free PSD",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.6,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
        
            const SizedBox(height: 6),
        
            Text(
              "1.5M views · 2 years ago",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
         ) 







            ],
          ),



           SizedBox(height: 10,),

            Row(
            children: [
              SizedBox(width: 10,),
               Container(
                height: 110,
                width: 190,
                
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 0, 0, 0),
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
                "https://img.freepik.com/premium-psd/youtube-video-thumbnail-web-banner-template-business-video-with-youtube-marketing-company_797457-134.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),




            

              SizedBox(width: 10,),
         Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Creative youtube thumbnail design template | Free PSD",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.6,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
        
            const SizedBox(height: 6),
        
            Text(
              "1.5M views · 2 years ago",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
         ) 







            ],
          ),






 SizedBox(height: 10,),

            Row(
            children: [
              SizedBox(width: 10,),
               Container(
                height: 110,
                width: 190,
                
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 0, 0, 0),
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
                "https://img.freepik.com/premium-psd/youtube-video-thumbnail-web-banner-template-business-video-with-youtube-marketing-company_797457-134.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),




            

              SizedBox(width: 10,),
         Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Creative youtube thumbnail design template | Free PSD",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.6,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
        
            const SizedBox(height: 6),
        
            Text(
              "1.5M views · 2 years ago",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
         ) 







            ],
          ),






 SizedBox(height: 10,),

            Row(
            children: [
              SizedBox(width: 10,),
               Container(
                height: 110,
                width: 190,
                
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 0, 0, 0),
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
                "https://img.freepik.com/premium-psd/youtube-video-thumbnail-web-banner-template-business-video-with-youtube-marketing-company_797457-134.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),




            

              SizedBox(width: 10,),
         Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Creative youtube thumbnail design template | Free PSD",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.6,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
        
            const SizedBox(height: 6),
        
            Text(
              "1.5M views · 2 years ago",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
         ) 







            ],
          ),





 SizedBox(height: 10,),

            Row(
            children: [
              SizedBox(width: 10,),
               Container(
                height: 110,
                width: 190,
                
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 0, 0, 0),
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
                "https://img.freepik.com/premium-psd/youtube-video-thumbnail-web-banner-template-business-video-with-youtube-marketing-company_797457-134.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),




            

              SizedBox(width: 10,),
         Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Creative youtube thumbnail design template | Free PSD",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.6,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
        
            const SizedBox(height: 6),
        
            Text(
              "1.5M views · 2 years ago",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
         ) 







            ],
          ),





 SizedBox(height: 10,),

            Row(
            children: [
              SizedBox(width: 10,),
               Container(
                height: 110,
                width: 190,
                
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 0, 0, 0),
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
                "https://img.freepik.com/premium-psd/youtube-video-thumbnail-web-banner-template-business-video-with-youtube-marketing-company_797457-134.jpg?semt=ais_hybrid&w=740&q=80",
                fit: BoxFit.fill,
                )
                )  
              ),
            ),
          ),




            

              SizedBox(width: 10,),
         Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Creative youtube thumbnail design template | Free PSD",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.6,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
        
            const SizedBox(height: 6),
        
            Text(
              "1.5M views · 2 years ago",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
         ) 







            ],
          ),










































          

          
        ],
      )
      ]
    ),





             //Videos
                ListView(
  children: [
    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),




    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),




    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),

    



  ],
),








               //Shorts

                ListView(
  children: [
    SizedBox(height: 0,),
    SizedBox(width: 6,), 
    Row(
      children: [
        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,

          child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://img.freepik.com/premium-psd/instagram-reels-cover-youtube-short-video-thumbnail-design_475351-781.jpg",
                  fit: BoxFit.cover,
                ),
              
          ),
          
          







        ),
        SizedBox(width: 2,),


        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,

          child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLUkJOylU1btLom8EcxcWAhfhMnqDBQi1o1A&s",
                  fit: BoxFit.cover,
                ),
              
          ),



        ),
        SizedBox(width: 2,),

        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,

          
          child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://img.freepik.com/free-psd/youtube-thumbnail-short_505751-7843.jpg?semt=ais_hybrid&w=740&q=80",
                  fit: BoxFit.cover,
                ),
              
          ),



        ),


      ],
    ),


    SizedBox(height: 2,),
    SizedBox(width: 6,), 
    Row(
      children: [
        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,

           child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://cdn.dribbble.com/userupload/43697905/file/original-808b14c82b5d79f6905ed5d4caa74871.jpg?resize=752x&vertical=center",
                  fit: BoxFit.cover,
                ),
              
          ),




        ),
        SizedBox(width: 2,),


        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,

           child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://img.freepik.com/premium-psd/corporate-instagram-reels-youtube-shorts-video-thumbnail-design-template_475351-796.jpg?w=360",
                  fit: BoxFit.cover,
                ),
              
          ),




        ),
        SizedBox(width: 2,),

        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,

           child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://img.freepik.com/premium-psd/business-instagram-reels-cover-youtube-thumbnail-design_475351-769.jpg",
                  fit: BoxFit.cover,
                ),
              
          ),







        ),


      ],
    ),


    SizedBox(height: 2,),
    SizedBox(width: 6,), 
    Row(
      children: [
        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,



           child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://img.freepik.com/premium-psd/corporate-instagram-reels-youtube-shorts-video-thumbnail-design-template_475351-798.jpg?semt=ais_hybrid&w=740&q=80",
                  fit: BoxFit.cover,
                ),
              
          ),

        ),
        SizedBox(width: 2,),


        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,




           child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://img.freepik.com/premium-psd/corporate-instagram-reels-youtube-shorts-video-thumbnail-design-template_475351-796.jpg",
                  fit: BoxFit.cover,
                ),
              
          ),

        ),
        SizedBox(width: 2,),

        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,



           child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://img.freepik.com/premium-psd/corporate-instagram-reels-youtube-shorts-video-thumbnail-design-template_475351-796.jpg",
                  fit: BoxFit.cover,
                ),
              
          ),

        ),


      ],
    ),


    SizedBox(height: 2,),
    SizedBox(width: 6,), 
    Row(
      children: [
        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,



           child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://img.freepik.com/premium-psd/corporate-instagram-reels-youtube-shorts-video-thumbnail-design-template_475351-796.jpg",
                  fit: BoxFit.cover,
                ),
              
          ),

        ),
        SizedBox(width: 2,),


        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,


           child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://img.freepik.com/premium-psd/corporate-instagram-reels-youtube-shorts-video-thumbnail-design-template_475351-796.jpg",
                  fit: BoxFit.cover,
                ),
              
          ),

        ),
        SizedBox(width: 2,),

        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,


           child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://img.freepik.com/premium-psd/corporate-instagram-reels-youtube-shorts-video-thumbnail-design-template_475351-796.jpg",
                  fit: BoxFit.cover,
                ),
              
          ),

        ),


      ],
    ),


    SizedBox(height: 2,),
    SizedBox(width: 6,), 
    Row(
      children: [
        Container(
          height: 253,
          width: 152.5,
          color: Colors.amber,



           child: GestureDetector(
            onTap: () {
              Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
            },

              child:
              Image.network(
                "https://img.freepik.com/premium-psd/corporate-instagram-reels-youtube-shorts-video-thumbnail-design-template_475351-796.jpg",
                  fit: BoxFit.cover,
                ),
              
          ),

        ),
        SizedBox(width: 2,),


       


      ],
    ),

    


    

    



  ],
),       
             






          //Playlist



           ListView(
  children: [
    SizedBox(height: 10,),
 InkWell(
  onTap: () {
    setState(() {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage()));
    });
  },
  
  
  child:Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),


         
        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
         
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: 
                Image.network(
                  "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                  fit: BoxFit.cover,
                ),
                 
              ),
            ),
        

         SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "Getox Gamer  . Playlist",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
              SizedBox(height: 3,),
              Text(
                "Uploated 8 days ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
            
    ),
     ),



     SizedBox(height: 10,),
 InkWell(
  onTap: () {
    setState(() {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage()));
    });
  },
  
  
  child:Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),


         
        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
         
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: 
                Image.network(
                  "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                  fit: BoxFit.cover,
                ),
                 
              ),
            ),
        

         SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "Getox Gamer  . Playlist",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
              SizedBox(height: 3,),
              Text(
                "Uploated 8 days ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
            
    ),
     ),




     SizedBox(height: 10,),
 InkWell(
  onTap: () {
    setState(() {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage()));
    });
  },
  
  
  child:Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),


         
        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
         
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: 
                Image.network(
                  "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                  fit: BoxFit.cover,
                ),
                 
              ),
            ),
        

         SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "Getox Gamer  . Playlist",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
              SizedBox(height: 3,),
              Text(
                "Uploated 8 days ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
            
    ),
     ),





     SizedBox(height: 10,),
 InkWell(
  onTap: () {
    setState(() {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage()));
    });
  },
  
  
  child:Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),


         
        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
         
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: 
                Image.network(
                  "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                  fit: BoxFit.cover,
                ),
                 
              ),
            ),
        

         SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "Getox Gamer  . Playlist",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
              SizedBox(height: 3,),
              Text(
                "Uploated 8 days ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
            
    ),
     ),




     SizedBox(height: 10,),
 InkWell(
  onTap: () {
    setState(() {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage()));
    });
  },
  
  
  child:Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),


         
        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
         
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: 
                Image.network(
                  "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                  fit: BoxFit.cover,
                ),
                 
              ),
            ),
        

         SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "Getox Gamer  . Playlist",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
              SizedBox(height: 3,),
              Text(
                "Uploated 8 days ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
            
    ),
     ),




     SizedBox(height: 10,),
 InkWell(
  onTap: () {
    setState(() {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage()));
    });
  },
  
  
  child:Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),


         
        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
         
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: 
                Image.network(
                  "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                  fit: BoxFit.cover,
                ),
                 
              ),
            ),
        

         SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "Getox Gamer  . Playlist",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
              SizedBox(height: 3,),
              Text(
                "Uploated 8 days ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
            
    ),
     ),




     SizedBox(height: 10,),
 InkWell(
  onTap: () {
    setState(() {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Playlistpage()));
    });
  },
  
  
  child:Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),


         
        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
         
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: 
                Image.network(
                  "https://img.freepik.com/premium-psd/business-youtube-thumbnail-design-template_475351-265.jpg?semt=ais_hybrid&w=740&q=80",
                  fit: BoxFit.cover,
                ),
                 
              ),
            ),
        

         SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "Getox Gamer  . Playlist",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
              SizedBox(height: 3,),
              Text(
                "Uploated 8 days ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
            
    ),
     ),


   



   


    

    



  ],
),
              



           //Posts
             ListView(
              children: [
                SizedBox(height: 12,),
                ListTile(
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/p2.png",  ),
                    
                  ),
                  title:Text("Getox Gamer", 
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,

                  ),
                  ) ,
                  subtitle: Text("3 months ago", 
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,

                  ),
                  ) , 
                  trailing: Icon(Icons.more_vert, size: 22, color: Colors.white),
                ),
                SizedBox(height: 5,),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    "The Next Future is FLutter!   Explore The World 🌏 ", 
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  
                  ),
                ),

                SizedBox(height: 15,),
                Container(
                  height: 465,
                  width: double.infinity,


                  child: Image.network(
                    "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/600393554_122157508064864309_2053580849149838490_n.jpg?_nc_cat=100&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeEolhBal-4uvnuO_KKG_oqKMgrsalJjZQgyCuxqUmNlCFVY2xrRpM4dDa6BDNQ5Xnhu3mQVZijR7zT-27SqUZJy&_nc_ohc=VEnhLVqMs50Q7kNvwGP-cCA&_nc_oc=Adku7iStawZ9eTwID82dCDpsx2SudRXcBAFT-_BLiQEHd26TwDJKznc--HJtplYNAHg&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=_QP9Qxzi6olL4ghHEL8SIQ&oh=00_AflGaasw83ypKALeGC0Urz6eODf2MEUbgksJgQ7e0PsFkQ&oe=694F13F7",
                      fit: BoxFit.fill,

                  ),

                ),

                SizedBox(height: 15,),

                Row(
                  children: [

                    IconButton(onPressed: (){
                        setState(() {
                         if(activeButton == 'like'){
                          activeButton = null;
                      
                         }
                         else { 
                          activeButton = 'like';
                          }
                          
                        });
                      
                      }, 
                      
                      icon: Icon(
                        Icons.thumb_up,
                        color: activeButton =='like' ? Colors.blue : Colors.grey,
                        size: 20,
                      ),
                      
                      ),
                      Text(
                        "15k ",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15
                        ),
                        
                      ),

                      
                    

                  

                     IconButton(onPressed: (){
                      setState(() {
                       if(activeButton=='dislike'){
                        activeButton=null;

                       }
                       else{
                        activeButton='dislike';
                       }
                        
                        
                      });

                    }, icon: Icon(
                      Icons.thumb_down,
                      color: activeButton=='dislike' ? Colors.blue : Colors.grey,
                      size:20,
                    ),
                    ),




                    SizedBox(width: 232,),


                    IconButton(onPressed: (){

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
                      
                      icon: Icon(
                        Icons.share,
                        color:  Colors.grey,
                        size: 20,
                      ),
                      
                      ),
                     
                      
                    

                  

                     IconButton(onPressed: (){




                       showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent, 
          builder: (BuildContext context) {
            return Container(
              height: 850,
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
                      "Comment",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),

                  Divider(
                    thickness: 1.5,
                    color: Colors.white,
                  ),
                  SizedBox(height: 380,),


 
 Row(
   children: [


    Padding(
      padding: const EdgeInsets.only(left: 10),
      child: CircleAvatar(
            radius: 15,
           child: Image.asset("assets/images/p2.png",)
         ),
    ),

       SizedBox(width: 15,),

     SizedBox(
      height: 40,
        width: 340,
        child: TextFormField(
          style: TextStyle(color: Colors.white), // 
          decoration: InputDecoration(
            hintText: "Add a comment......",
            hintStyle: TextStyle(color: Colors.white54, fontSize: 14),
            filled: true,
            fillColor: Colors.grey.withOpacity(0.3), // background color
            contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 1.5),
              borderRadius: BorderRadius.circular(25),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(25),
            ),
          ),
        ),
      ),
   ],
 ),
                 
          
                ],
              )
            );
          }
                  ); 




                      

                    }, icon: Icon(
                      Icons. comment,
                      color: Colors.grey,
                      size:20,
                    ),
                    ),

                    
                  ],
                ),

                SizedBox(height: 8,),
                Divider(color: Colors.white, thickness: 0.5,),



                //2



                SizedBox(height: 12,),
                ListTile(
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/p2.png",  ),
                    
                  ),
                  title:Text("Getox Gamer", 
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,

                  ),
                  ) ,
                  subtitle: Text("3 months ago", 
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,

                  ),
                  ) , 
                  trailing: Icon(Icons.more_vert, size: 22, color: Colors.white),
                ),
                SizedBox(height: 5,),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    "The Next Future is FLutter!   Explore The World 🌏 ", 
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  
                  ),
                ),

                SizedBox(height: 15,),
                Container(
                  height: 465,
                  width: double.infinity,


                  child: Image.network(
                    "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/601486144_122157513128864309_1483398527158010015_n.jpg?_nc_cat=111&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeHCiRG1x593bZZYM2ZWjJBm1-48PFr8tYvX7jw8Wvy1i9hZGCISdVt_okhFpwux2R-2n_UL1VW70_qU9MPYv6eJ&_nc_ohc=N4g3N71JjAwQ7kNvwGEHqdi&_nc_oc=AdmZYSV4NkfX70p8JkkOw5RE5kguA86G4DbSmnno8E0lTrnztPyZUbdf9V3PquVnxQg&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=QXavt-coBOWa4aZZ_F-45g&oh=00_AfmkI46g2yYDk8znohwQozhnf9vjYD6LsPUW4V4VxL4yqA&oe=694EFB36",
                      fit: BoxFit.fill,

                  ),

                ),

                SizedBox(height: 15,),

                Row(
                  children: [

                    IconButton(onPressed: (){
                        setState(() {
                         if(activeButton == 'like'){
                          activeButton = null;
                      
                         }
                         else { 
                          activeButton = 'like';
                          }
                          
                        });
                      
                      }, 
                      
                      icon: Icon(
                        Icons.thumb_up,
                        color: activeButton =='like' ? Colors.blue : Colors.grey,
                        size: 20,
                      ),
                      
                      ),
                      Text(
                        "15k ",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15
                        ),
                        
                      ),

                      
                    

                  

                     IconButton(onPressed: (){
                      setState(() {
                       if(activeButton=='dislike'){
                        activeButton=null;

                       }
                       else{
                        activeButton='dislike';
                       }
                        
                        
                      });

                    }, icon: Icon(
                      Icons.thumb_down,
                      color: activeButton=='dislike' ? Colors.blue : Colors.grey,
                      size:20,
                    ),
                    ),




                    SizedBox(width: 232,),


                    IconButton(onPressed: (){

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
                      
                      icon: Icon(
                        Icons.share,
                        color:  Colors.grey,
                        size: 20,
                      ),
                      
                      ),
                     
                      
                    

                  

                     IconButton(onPressed: (){




                       showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent, 
          builder: (BuildContext context) {
            return Container(
              height: 850,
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
                      "Comment",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),

                  Divider(
                    thickness: 1.5,
                    color: Colors.white,
                  ),
                  SizedBox(height: 380,),


 
 Row(
   children: [


    Padding(
      padding: const EdgeInsets.only(left: 10),
      child: CircleAvatar(
            radius: 15,
           child: Image.asset("assets/images/p2.png",)
         ),
    ),

       SizedBox(width: 15,),

     SizedBox(
      height: 40,
        width: 340,
        child: TextFormField(
          style: TextStyle(color: Colors.white), // 
          decoration: InputDecoration(
            hintText: "Add a comment......",
            hintStyle: TextStyle(color: Colors.white54, fontSize: 14),
            filled: true,
            fillColor: Colors.grey.withOpacity(0.3), // background color
            contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 1.5),
              borderRadius: BorderRadius.circular(25),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(25),
            ),
          ),
        ),
      ),
   ],
 ),
                 
          
                ],
              )
            );
          }
                  ); 




                      

                    }, icon: Icon(
                      Icons. comment,
                      color: Colors.grey,
                      size:20,
                    ),
                    ),

                    
                  ],
                ),

                SizedBox(height: 8,),
                Divider(color: Colors.white, thickness: 0.5,),


                //3

                SizedBox(height: 12,),
                ListTile(
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/p2.png",  ),
                    
                  ),
                  title:Text("Getox Gamer", 
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,

                  ),
                  ) ,
                  subtitle: Text("3 months ago", 
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,

                  ),
                  ) , 
                  trailing: Icon(Icons.more_vert, size: 22, color: Colors.white),
                ),
                SizedBox(height: 5,),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    "The Next Future is FLutter!   Explore The World 🌏 ", 
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  
                  ),
                ),

                SizedBox(height: 15,),
                Container(
                  height: 465,
                  width: double.infinity,


                  child: Image.network(
                    "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/598269565_853127317340202_3549695165504888749_n.jpg?_nc_cat=107&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeEtfGGbKPiPNU3eJsQTejaI-0h_pm3pNb_7SH-mbek1vxRXTReAwMTfWJPFr1yX_IhkWAEoD4B0u8KWTUAwzW6c&_nc_ohc=Z1w-Nd0XXPgQ7kNvwHpZX4Q&_nc_oc=AdnilcqFJt_pv6VfbHtkXZKaDhsvFSoo4NbBb8fKCk5rqFTbFSVKpMA6cYX25yspPjI&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=mWVJYSZGpsa_1qpdJizwGg&oh=00_AfnD5izFjVMOOBzsdVYaoBwbThjm4msvxP2_uve-xgjjmQ&oe=694F1C5F",
                      fit: BoxFit.fill,

                  ),

                ),

                SizedBox(height: 15,),

                Row(
                  children: [

                    IconButton(onPressed: (){
                        setState(() {
                         if(activeButton == 'like'){
                          activeButton = null;
                      
                         }
                         else { 
                          activeButton = 'like';
                          }
                          
                        });
                      
                      }, 
                      
                      icon: Icon(
                        Icons.thumb_up,
                        color: activeButton =='like' ? Colors.blue : Colors.grey,
                        size: 20,
                      ),
                      
                      ),
                      Text(
                        "15k ",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15
                        ),
                        
                      ),

                      
                    

                  

                     IconButton(onPressed: (){
                      setState(() {
                       if(activeButton=='dislike'){
                        activeButton=null;

                       }
                       else{
                        activeButton='dislike';
                       }
                        
                        
                      });

                    }, icon: Icon(
                      Icons.thumb_down,
                      color: activeButton=='dislike' ? Colors.blue : Colors.grey,
                      size:20,
                    ),
                    ),




                    SizedBox(width: 232,),


                    IconButton(onPressed: (){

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
                      
                      icon: Icon(
                        Icons.share,
                        color:  Colors.grey,
                        size: 20,
                      ),
                      
                      ),
                     
                      
                    

                  

                     IconButton(onPressed: (){




                       showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent, 
          builder: (BuildContext context) {
            return Container(
              height: 850,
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
                      "Comment",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),

                  Divider(
                    thickness: 1.5,
                    color: Colors.white,
                  ),
                  SizedBox(height: 380,),


 
 Row(
   children: [


    Padding(
      padding: const EdgeInsets.only(left: 10),
      child: CircleAvatar(
            radius: 15,
           child: Image.asset("assets/images/p2.png",)
         ),
    ),

       SizedBox(width: 15,),

     SizedBox(
      height: 40,
        width: 340,
        child: TextFormField(
          style: TextStyle(color: Colors.white), // 
          decoration: InputDecoration(
            hintText: "Add a comment......",
            hintStyle: TextStyle(color: Colors.white54, fontSize: 14),
            filled: true,
            fillColor: Colors.grey.withOpacity(0.3), // background color
            contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 1.5),
              borderRadius: BorderRadius.circular(25),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(25),
            ),
          ),
        ),
      ),
   ],
 ),
                 
          
                ],
              )
            );
          }
                  ); 




                      

                    }, icon: Icon(
                      Icons. comment,
                      color: Colors.grey,
                      size:20,
                    ),
                    ),

                    
                  ],
                ),

                SizedBox(height: 8,),
                Divider(color: Colors.white, thickness: 0.5,),






                   



                   //4


                   SizedBox(height: 12,),
                ListTile(
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/p2.png",  ),
                    
                  ),
                  title:Text("Getox Gamer", 
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,

                  ),
                  ) ,
                  subtitle: Text("3 months ago", 
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,

                  ),
                  ) , 
                  trailing: Icon(Icons.more_vert, size: 22, color: Colors.white),
                ),
                SizedBox(height: 5,),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    "The Next Future is FLutter!   Explore The World 🌏 ", 
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  
                  ),
                ),

                SizedBox(height: 15,),
                Container(
                  height: 465,
                  width: double.infinity,


                  child: Image.network(
                    "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/603892718_2614157512290441_1645582198305127265_n.jpg?_nc_cat=110&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeGKx6DhQ4z_aEt0PBUQ4XLaTzgqM9jRtPNPOCoz2NG083kdN9n2zL8y8H1zjvKKyWYq3JLs_sUzPTApIpoR2xDQ&_nc_ohc=jliSH0OOZGsQ7kNvwHLFUQ6&_nc_oc=AdnwkPoN8SKZ7CubU0rJYEXs5frQoa36Adxzhs6NJiXMQ7cj7_Eexb4irXL87t-HFyU&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=69C730Aazhei37f7b_3jUA&oh=00_Afkfi9YVQejD3tHh9581CLm8orN8C-U2PBP2DB-ZODizsw&oe=694F2D94",
                      fit: BoxFit.fill,

                  ),

                ),

                SizedBox(height: 15,),

                Row(
                  children: [

                    IconButton(onPressed: (){
                        setState(() {
                         if(activeButton == 'like'){
                          activeButton = null;
                      
                         }
                         else { 
                          activeButton = 'like';
                          }
                          
                        });
                      
                      }, 
                      
                      icon: Icon(
                        Icons.thumb_up,
                        color: activeButton =='like' ? Colors.blue : Colors.grey,
                        size: 20,
                      ),
                      
                      ),
                      Text(
                        "15k ",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15
                        ),
                        
                      ),

                      
                    

                  

                     IconButton(onPressed: (){
                      setState(() {
                       if(activeButton=='dislike'){
                        activeButton=null;

                       }
                       else{
                        activeButton='dislike';
                       }
                        
                        
                      });

                    }, icon: Icon(
                      Icons.thumb_down,
                      color: activeButton=='dislike' ? Colors.blue : Colors.grey,
                      size:20,
                    ),
                    ),




                    SizedBox(width: 232,),


                    IconButton(onPressed: (){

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
                      
                      icon: Icon(
                        Icons.share,
                        color:  Colors.grey,
                        size: 20,
                      ),
                      
                      ),
                     
                      
                    

                  

                     IconButton(onPressed: (){




                       showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent, 
          builder: (BuildContext context) {
            return Container(
              height: 850,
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
                      "Comment",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),

                  Divider(
                    thickness: 1.5,
                    color: Colors.white,
                  ),
                  SizedBox(height: 380,),


 
 Row(
   children: [


    Padding(
      padding: const EdgeInsets.only(left: 10),
      child: CircleAvatar(
            radius: 15,
           child: Image.asset("assets/images/p2.png",)
         ),
    ),

       SizedBox(width: 15,),

     SizedBox(
      height: 40,
        width: 340,
        child: TextFormField(
          style: TextStyle(color: Colors.white), // 
          decoration: InputDecoration(
            hintText: "Add a comment......",
            hintStyle: TextStyle(color: Colors.white54, fontSize: 14),
            filled: true,
            fillColor: Colors.grey.withOpacity(0.3), // background color
            contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 1.5),
              borderRadius: BorderRadius.circular(25),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(25),
            ),
          ),
        ),
      ),
   ],
 ),
                 
          
                ],
              )
            );
          }
                  ); 




                      

                    }, icon: Icon(
                      Icons. comment,
                      color: Colors.grey,
                      size:20,
                    ),
                    ),

                    
                  ],
                ),

                SizedBox(height: 8,),
                Divider(color: Colors.white, thickness: 0.5,),






                    


                    //5




                    SizedBox(height: 12,),
                ListTile(
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/p2.png",  ),
                    
                  ),
                  title:Text("Getox Gamer", 
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,

                  ),
                  ) ,
                  subtitle: Text("3 months ago", 
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,

                  ),
                  ) , 
                  trailing: Icon(Icons.more_vert, size: 22, color: Colors.white),
                ),
                SizedBox(height: 5,),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    "The Next Future is FLutter!   Explore The World 🌏 ", 
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  
                  ),
                ),

                SizedBox(height: 15,),
                Container(
                  height: 465,
                  width: double.infinity,


                  child: Image.network(
                    "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/603749369_1534244851183680_4842560724627674169_n.jpg?_nc_cat=110&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeFLM6SYqSSPLpGe7y9lfylaqZGjsqQSMdipkaOypBIx2GZzYPz-eT39_tFmR3y7Gl8_CnUNIWdhEVyN9GaKPz0h&_nc_ohc=JkC0Qn6PFugQ7kNvwEvrmVI&_nc_oc=Adl6jYdD9V_Lyty9obh5cftp8TkcvaU0ItgkXa-uBJ4EwLezsQZAmHLDGbjnNOCLbec&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=1fkVFpmFppseJfQpMzYNSg&oh=00_AfmQufathaR40QWRKCGmsUP7_fpPlQdTjCyzJQymHKkQMQ&oe=694F1767",
                      fit: BoxFit.fill,

                  ),

                ),

                SizedBox(height: 15,),

                Row(
                  children: [

                    IconButton(onPressed: (){
                        setState(() {
                         if(activeButton == 'like'){
                          activeButton = null;
                      
                         }
                         else { 
                          activeButton = 'like';
                          }
                          
                        });
                      
                      }, 
                      
                      icon: Icon(
                        Icons.thumb_up,
                        color: activeButton =='like' ? Colors.blue : Colors.grey,
                        size: 20,
                      ),
                      
                      ),
                      Text(
                        "15k ",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15
                        ),
                        
                      ),

                      
                    

                  

                     IconButton(onPressed: (){
                      setState(() {
                       if(activeButton=='dislike'){
                        activeButton=null;

                       }
                       else{
                        activeButton='dislike';
                       }
                        
                        
                      });

                    }, icon: Icon(
                      Icons.thumb_down,
                      color: activeButton=='dislike' ? Colors.blue : Colors.grey,
                      size:20,
                    ),
                    ),




                    SizedBox(width: 232,),


                    IconButton(onPressed: (){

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
                      
                      icon: Icon(
                        Icons.share,
                        color:  Colors.grey,
                        size: 20,
                      ),
                      
                      ),
                     
                      
                    

                  

                     IconButton(onPressed: (){




                       showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent, 
          builder: (BuildContext context) {
            return Container(
              height: 850,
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
                      "Comment",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),

                  Divider(
                    thickness: 1.5,
                    color: Colors.white,
                  ),
                  SizedBox(height: 380,),


 
 Row(
   children: [


    Padding(
      padding: const EdgeInsets.only(left: 10),
      child: CircleAvatar(
            radius: 15,
           child: Image.asset("assets/images/p2.png",)
         ),
    ),

       SizedBox(width: 15,),

     SizedBox(
      height: 40,
        width: 340,
        child: TextFormField(
          style: TextStyle(color: Colors.white), // 
          decoration: InputDecoration(
            hintText: "Add a comment......",
            hintStyle: TextStyle(color: Colors.white54, fontSize: 14),
            filled: true,
            fillColor: Colors.grey.withOpacity(0.3), // background color
            contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 1.5),
              borderRadius: BorderRadius.circular(25),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(25),
            ),
          ),
        ),
      ),
   ],
 ),
                 
          
                ],
              )
            );
          }
                  ); 




                      

                    }, icon: Icon(
                      Icons. comment,
                      color: Colors.grey,
                      size:20,
                    ),
                    ),

                    
                  ],
                ),

                SizedBox(height: 8,),
                Divider(color: Colors.white, thickness: 0.5,),









              ],
             )













            ],
          ),
        ),





      ],
    ),
  ),
),
     










          ],

      )
    ),


      backgroundColor: Colors.black,
    );
  }
}