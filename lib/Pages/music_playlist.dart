import 'package:flutter/material.dart';

import 'package:youtube_project/Pages/all_video_page.dart';
import 'package:youtube_project/Pages/default_data.dart';
import 'package:youtube_project/Pages/history_page.dart';
import 'package:youtube_project/Pages/home.dart';
import 'package:youtube_project/Pages/shorts_page.dart';
import 'package:youtube_project/Pages/subscribe_page.dart';

class MusicPlaylist extends StatefulWidget {
  const MusicPlaylist({super.key});

  @override
  State<MusicPlaylist> createState() => _MusicPlaylist();
}

class _MusicPlaylist extends State<MusicPlaylist> {















  //ElevetedButton
  
   ButtonStyle get buttonStyle => ElevatedButton.styleFrom(
     
      backgroundColor:Color.fromARGB(255, 255, 255, 255),

      foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      fixedSize: Size(260, 20),
      textStyle: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20))
      ),
    );












  int? _currentIndex;
  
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
        
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              
              children: [
            
              
             Stack(
              children: [
                Container(
                  height: 370,
                width: MediaQuery.of(context).size.width*0.99,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: LinearGradient(
                      colors: [
                        const Color.fromARGB(255, 97, 145, 255),
                         const Color.fromARGB(255, 252, 28, 28),
                         
                      ]
                    )
                  ),
            
                  
                ),
            
            
              Positioned(
                top: 50,
                //left: 6,
                child:  Padding(
                  padding: const EdgeInsets.only(left: 0),
                  child: Container(
                    height: 256,
                    width: MediaQuery.of(context).size.width*0.99,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      color: Colors.amber
                    ),
                            
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: 
                      Image.network(
                        "https://img.freepik.com/premium-psd/dj-music-festival-open-air-neon-lights_803636-3393.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                        fit: BoxFit.fill,
                      ),
                       
                    ),
                  ),
                )
                ),
                ],
             ),
            
            
            
             SizedBox(height: 15,),
            
             Padding(
               padding: const EdgeInsets.all(10),
               
                child: Text("Firebase Projects Build || 2026 New Features Comming ",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                ),
                
                )
              
             ),
             SizedBox(height: 15,),
             Row(
              children: [
                 Padding(
                   padding: const EdgeInsets.only(left: 10),
                   child: ElevatedButton(
                            style: buttonStyle,
                            onPressed: (){
                              setState(() {
                                
                              });
                            },   
                          child:Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.play_arrow, size: 35, color: Colors.black,),
                              SizedBox(width: 5,),
            
                           
                          
                           Text( "Play All",
                   
                            style: TextStyle(
                              fontSize: 15
                            ),
                          )
                          ],
                          ) 
                          ),
                 ),
            
            
                 SizedBox(width: 8,),
                 Container(
                  height: 47,
                  width: 47,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(100)
                  ),
                  child: Center(
                    child: Image.asset("assets/images/bookmark.png" , height: 22, width: 22,),
                  ),
                 ),
            
                 SizedBox(width: 8,),
                 InkWell(
            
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
            
            
                  
                 
                    
            
            
            
            
                   
                  
            
                  child:  Container(
                  height: 47,
                  width: 47,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(100)
                  ),
                  child: Center(
                    child: Image.asset("assets/images/share1.png" , height: 22, width: 22,),
                  ),
                 ),
                ), 
            
            
            SizedBox(width: 8,),
                 Container(
                  height: 47,
                  width: 47,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(100)
                  ),
                  child: Center(
                    child: Image.asset("assets/images/downlaod.png" , height: 26, width: 26,),
                  ),
                 ), 
            
            
            
            
              ],
             ),
            
             SizedBox(height: 18,),
            
           
                  SizedBox(height: 10),
                  InkWell(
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
            
                    child: Row(
                      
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
                            
                                 
                    child: Hero(
                      tag: "heroVideo",
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          "https://img.freepik.com/premium-psd/music-concert_1169337-64.jpg",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                                  
                                ),
                              
                                const SizedBox(width: 10),
                              
                              
                                  Container(
                                    width: 240, 
                                    child: Column(
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                     children: const [
                                           Text(
                                       "Creative youtube thumbnail design template | Free PSD",
                                           style: TextStyle(color: Colors.white, fontSize: 13.6,  ),
                                             maxLines: 2,
                                               overflow: TextOverflow.ellipsis,
                                                 
                                               softWrap: true,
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
                  ),
            
                   SizedBox(height: 10),
            
            
            InkWell(
            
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
              child: Row(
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
                
                    child: Hero(
                      tag: "heroVideo",
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          "https://img.freepik.com/premium-psd/youtube-thumbnail-gaming-livestreaming-web-banner-youtube-thumbnail-design-psd_916390-285.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  
                ),
              
                const SizedBox(width: 10),
              
              
                   Container(
                    width: 240,
                     child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Creative youtube thumbnail design template | Free PSD",
                          style: TextStyle(color: Colors.white, fontSize: 13.6),
                          maxLines: 2,
                          softWrap: true,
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
            ),
            
                   SizedBox(height: 10),
            
            
            
              InkWell(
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
                child: Row(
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
                
                    child: Hero(
                      tag: "heroVideo",
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          "https://img.freepik.com/premium-psd/music-event-poster-with-photo_444361-506.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  
                ),
                          
                const SizedBox(width: 10),
                          
               
                   Container(
                    width: 240,
                     child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Creative youtube thumbnail design template | Free PSD",
                          style: TextStyle(color: Colors.white, fontSize: 13.6),
                          maxLines: 2,
                          softWrap: true,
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
              ),
            
                   SizedBox(height: 10),
            
            
            
              InkWell(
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
                child: Row(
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
                          
                    child: Hero(
                      tag: "heroVideo",
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          "https://img.freepik.com/premium-psd/music-banner-youtube-social-media_714173-1239.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  
                ),
                          
                const SizedBox(width: 10),
                          
                
                   Container(
                    width: 240,
                     child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Creative youtube thumbnail design template | Free PSD",
                          style: TextStyle(color: Colors.white, fontSize: 13.6),
                          maxLines: 2,
                          softWrap: true,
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
              ),
            
                   SizedBox(height: 10),
            
            
            
              InkWell(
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
                child: Row(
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
                
                    child: Hero(
                      tag: "heroVideo",
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          "https://img.freepik.com/premium-vector/1cdr_958026-50.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  
                ),
                          
                const SizedBox(width: 10),
                          
               
                   Container(
                    width: 240,
                     child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Creative youtube thumbnail design template | Free PSD",
                          style: TextStyle(color: Colors.white, fontSize: 13.6),
                          maxLines: 2,
                          softWrap: true,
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
              ),
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
             
              
            
              ],
            
                    
                    ),
          )
      
      ),




      backgroundColor: Colors.black,
    );
  }
}