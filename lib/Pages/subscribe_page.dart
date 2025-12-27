import 'package:flutter/material.dart';
import 'package:youtube_project/Pages/all_video_page.dart';
import 'package:youtube_project/Pages/channel_page.dart';
import 'package:youtube_project/Pages/default_data.dart';
import 'package:youtube_project/Pages/shorts_page.dart'; 

class SubscribePage extends StatefulWidget {
  const SubscribePage({super.key});

  @override
  State<SubscribePage> createState() => _SubscribePage();
}

class _SubscribePage extends State<SubscribePage> {
  final PageController _pageController = PageController();
  int currentIndex = 3; 

  String selectedChip = "All";

  List<String> chipList = [
    "All",
    "Today",
    "Video",
    "Shorts",
    "Lives",
    "Podcasts",
    "Posts",
    "Unwatched",
    "Continue Watching",
  ];

  void onChipTap(String title, int pageIndex) {
    setState(() {
      selectedChip = title;
    });

    _pageController.animateToPage(
      pageIndex,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isCast = true;
    bool isNotification = true;
    bool isSearch = true;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.black,
        toolbarHeight: 50,
        title: Row(
          children: [
            Container(
              height: 80,
              width: 150,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/youtube.png",
                    height: 40,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    "YouTube",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )
          ],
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
              onPressed: () {},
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
        ],
      ),

      
      body: Column(
        
        
        children: [
          SizedBox(height: 20,),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: 8,),
                SizedBox(
                    height:55,
                    width: 55,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                      },
                      child: CircleAvatar(
                        backgroundImage: AssetImage("assets/images/p1.png"),
                      ),
                    ),
                  ),
               SizedBox(width: 14,),
               

                 SizedBox(
                    height:55,
                    width: 55,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                      },
                      child: CircleAvatar(
                        backgroundImage: AssetImage("assets/images/p2.png"),
                      ),
                    ),
                  ),
               SizedBox(width: 14,),

                SizedBox(
                    height:55,
                    width: 55,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                      },
                      child: CircleAvatar(
                        backgroundImage: AssetImage("assets/images/p3.png"),
                      ),
                    ),
                  ),
               SizedBox(width:14,),
               

                 SizedBox(
                    height:55,
                    width: 55,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                      },
                      child: CircleAvatar(
                        backgroundImage: AssetImage("assets/images/p4.png"),
                      ),
                    ),
                  ),

               SizedBox(width: 14,),
                SizedBox(
                    height:55,
                    width: 55,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                      },
                      child: CircleAvatar(
                        backgroundImage: AssetImage("assets/images/p5.png"),
                      ),
                    ),
                  ),
               SizedBox(width: 14,),
               

                 SizedBox(
                    height:55,
                    width: 55,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                      },
                      child: CircleAvatar(
                        backgroundImage: AssetImage("assets/images/p6.png"),
                      ),
                    ),
                  ),
               SizedBox(width: 14,),
                SizedBox(
                    height:55,
                    width: 55,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                      },
                      child: CircleAvatar(
                        backgroundImage: AssetImage("assets/images/p7.png"),
                      ),
                    ),
                  ),
               SizedBox(width: 14,),
               

                 SizedBox(
                    height:55,
                    width: 55,
                    child: CircleAvatar(
                      backgroundImage: AssetImage("assets/images/p8.png"),
                    ),
                  ),
               SizedBox(width: 12,),
                

              ],
            ),
          ),









          const SizedBox(height: 13),
          SizedBox(
            height: 60,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  chipList.length,
                  (index) {
                    String chipTitle = chipList[index];
                    bool isSelected = selectedChip == chipTitle;

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: ChoiceChip(
                        label: Text(chipTitle),
                        selected: isSelected,
                        selectedColor: Colors.white,
                        backgroundColor: const Color.fromARGB(255, 40, 38, 38),
                        showCheckmark: false,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.black : Colors.white,
                        ),
                        onSelected: (_) => onChipTap(chipTitle, index),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
  child: PageView(
    controller: _pageController,
    physics: const NeverScrollableScrollPhysics(),
    children: [
      // All page
      SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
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
                "https://assets.nintendo.com/image/upload/q_auto/f_auto/store/software/switch/70010000000964/a28a81253e919298beab2295e39a56b7a5140ef15abdb56135655e5c221b2a3a",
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
                "https://cdn.dribbble.com/userupload/10762500/file/original-7d549bbae8dc409738c573c107a3687c.jpg?resize=752x&vertical=center",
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
                "https://assets.nintendo.com/image/upload/q_auto/f_auto/store/software/switch/70010000000964/a28a81253e919298beab2295e39a56b7a5140ef15abdb56135655e5c221b2a3a",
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
                "https://assets.nintendo.com/image/upload/q_auto/f_auto/store/software/switch/70010000000964/a28a81253e919298beab2295e39a56b7a5140ef15abdb56135655e5c221b2a3a",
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

         


          
        ],
      )
    ),


      // Today page
       SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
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
                "https://i.ytimg.com/vi/K7o9fUEP3GU/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLB-1f2BuI3_FNrP2CJ40EApPtjFKg",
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
         

       
          
        ],
      )
    ),


      // Video page
      SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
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

          

          
        ],
      )
    ),

      // Shorts page
      SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [

           Row(
      children: [
        SizedBox(width: 3,),
        Stack(
          children: [
            Container(
            height: 335,
            width: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20)
              
            ),
                
          
            child: GestureDetector(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
              },
          
                child:
                ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    "https://img.freepik.com/premium-psd/engaging-thumbnail-template-reels-youtube-shorts_1191939-171.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                      fit: BoxFit.cover,
                    ),
                ),
                
            ),
            
            
          
          
          
          
          
          
          
            ),

               Positioned(
            top: 280,
            left: 10,
            right: 10,
            child: Text("How to make youtube videos  #shorts #videos #trending", 
            style: 
            TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 13, overflow: TextOverflow.ellipsis , fontWeight: FontWeight.bold),
            maxLines: 3,
            softWrap: true,
            
            )
          
          )








          ]
        ),
        SizedBox(width: 8,),


        Stack(
          children: [
            Container(
            height: 335,
            width: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              
            ),
                
          
            child: GestureDetector(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
              },
          
                child:
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
          
                  child: Image.network(
                    "https://img.freepik.com/premium-psd/reels-thumbnail-youtube-shorts-instagram-facebook-story_1060129-377.jpg",
                      fit: BoxFit.cover,
                    ),
                ),
                
            ),
          
          
          
          ),

             Positioned(
            top: 280,
            left: 10,
            right: 10,
            child: Text("How to make youtube videos  #shorts #videos #trending", 
            style: 
            TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 13, overflow: TextOverflow.ellipsis  , fontWeight: FontWeight.bold ),
            maxLines: 3,
            softWrap: true,
            
            )
          
          )
















          ]

        ),
       

      ],
    ),


    SizedBox(height: 8,),




      Row(
      children: [
        SizedBox(width: 3,),
        Stack(
          children: [
             Container(
            height: 335,
            width: 220,
           decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              
            ),
          
            child: GestureDetector(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
              },
          
                child:
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    "https://img.freepik.com/premium-psd/professional-youtube-shorts-thumbnail-reels-thumbnail_1060129-362.jpg",
                      fit: BoxFit.cover,
                    ),
                ),
                
            ),


          
          ),


             Positioned(
            top: 280,
            left: 10,
            right: 10,
            child: Text("How to make youtube videos  #shorts #videos #trending", 
            style: 
            TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 13, overflow: TextOverflow.ellipsis  , fontWeight: FontWeight.bold),
            maxLines: 3,
            softWrap: true,
            
            )
          
          )










          ],
        ),
        SizedBox(width: 8,),


        Stack(
          children: [
            Container(
            height: 335,
            width: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              
            ),
           
          
            child: GestureDetector(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
              },
          
                child:
                ClipRRect(
                   borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    "https://img.freepik.com/premium-psd/youtube-thumbnail-short_505751-7828.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                      fit: BoxFit.cover,
                    ),
                ),
                
            ),
          
          
          
          ),
          Positioned(
            top: 280,
            left: 10,
            right: 10,
            child: Text("How to make youtube videos  #shorts #videos #trending", 
            style: 
            TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 13, overflow: TextOverflow.ellipsis  , fontWeight: FontWeight.bold),
            maxLines: 3,
            softWrap: true,
            
            )
          
          )
        ]
      ),
       

      ],
    ),


     SizedBox(height: 8,),



     Row(
      children: [
        SizedBox(width: 3,),
        Stack(
          children: [
            Container(
            height: 335,
            width: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20)
              
            ),
                
          
            child: GestureDetector(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
              },
          
                child:
                ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    "https://img.freepik.com/premium-psd/engaging-thumbnail-template-reels-youtube-shorts_1191939-171.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                      fit: BoxFit.cover,
                    ),
                ),
                
            ),
            
            
          
          
          
          
          
          
          
            ),

               Positioned(
            top: 280,
            left: 10,
            right: 10,
            child: Text("How to make youtube videos  #shorts #videos #trending", 
            style: 
            TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 13, overflow: TextOverflow.ellipsis , fontWeight: FontWeight.bold),
            maxLines: 3,
            softWrap: true,
            
            )
          
          )








          ]
        ),
        SizedBox(width: 8,),


        Stack(
          children: [
            Container(
            height: 335,
            width: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              
            ),
                
          
            child: GestureDetector(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
              },
          
                child:
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
          
                  child: Image.network(
                    "https://img.freepik.com/premium-psd/reels-thumbnail-youtube-shorts-instagram-facebook-story_1060129-377.jpg",
                      fit: BoxFit.cover,
                    ),
                ),
                
            ),
          
          
          
          ),

             Positioned(
            top: 280,
            left: 10,
            right: 10,
            child: Text("How to make youtube videos  #shorts #videos #trending", 
            style: 
            TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 13, overflow: TextOverflow.ellipsis  , fontWeight: FontWeight.bold ),
            maxLines: 3,
            softWrap: true,
            
            )
          
          )
















          ]

        ),
       

      ],
    ),


    SizedBox(height: 8,),




      Row(
      children: [
        SizedBox(width: 3,),
        Stack(
          children: [
             Container(
            height: 335,
            width: 220,
           decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              
            ),
          
            child: GestureDetector(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
              },
          
                child:
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    "https://img.freepik.com/premium-psd/professional-youtube-shorts-thumbnail-reels-thumbnail_1060129-362.jpg",
                      fit: BoxFit.cover,
                    ),
                ),
                
            ),


          
          ),


             Positioned(
            top: 280,
            left: 10,
            right: 10,
            child: Text("How to make youtube videos  #shorts #videos #trending", 
            style: 
            TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 13, overflow: TextOverflow.ellipsis  , fontWeight: FontWeight.bold),
            maxLines: 3,
            softWrap: true,
            
            )
          
          )










          ],
        ),
        SizedBox(width: 8,),


        Stack(
          children: [
            Container(
            height: 335,
            width: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              
            ),
           
          
            child: GestureDetector(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (_) => ShortsPage(),),);
              },
          
                child:
                ClipRRect(
                   borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    "https://img.freepik.com/premium-psd/youtube-thumbnail-short_505751-7828.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                      fit: BoxFit.cover,
                    ),
                ),
                
            ),
          
          
          
          ),
          Positioned(
            top: 280,
            left: 10,
            right: 10,
            child: Text("How to make youtube videos  #shorts #videos #trending", 
            style: 
            TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 13, overflow: TextOverflow.ellipsis  , fontWeight: FontWeight.bold),
            maxLines: 3,
            softWrap: true,
            
            )
          
          )
        ]
      ),
       

      ],
    ),









         
          

          
        ],
      )
    ),

      // Lives page
       SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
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

          

          
        ],
      )
    ),
      // Podcasts page
       SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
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

          

          
        ],
      )
    ),
      // Posts page
      SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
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

          

          
        ],
      )
    ),

      // Unwatched page
      SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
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

          

          
        ],
      )
    ),

      // Continue Watching page
       SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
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

          

          
        ],
      )
    ),








    ],
  ),
),

        ],
      ),
      bottomNavigationBar: DefaultBottomNavBar(context, currentIndex),
      backgroundColor: Colors.black,
    );
  }
}

