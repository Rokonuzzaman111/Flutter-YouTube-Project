import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_project/Pages/all_video_page.dart';
import 'package:youtube_project/Pages/channel_page.dart';
import 'package:youtube_project/Pages/default_data.dart';
import 'package:youtube_project/Pages/shorts_page.dart'; 

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePage();
}

class _HomePage extends State<HomePage> {
   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final PageController _pageController = PageController();

  //Video Controller

  late VideoPlayerController _controller;


 @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset("assets/Videos/video1.mp4")
    .. initialize().then((_){
      setState(() {
        
      });
    }

    );


  


    
  }


@override
  void dispose(){
    _controller.dispose();
    super.dispose();

  }




  int currentIndex = 0; 

  String selectedChip = "All";

  List<String> chipList = [
    "All",
    "News",
    "Gaming",
    "Songs",
    "Movies",
    "Funny",
    "Football",
    "Cricket",
    "Entertainment",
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
        key: _scaffoldKey,
    drawer: DefaultDrawer(context),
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
     
         SizedBox(height: 5),
          SizedBox(
            height: 60,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              
              child: Row(
                children: 
                List.generate(
                  chipList.length,
                  (index) {
                    String chipTitle = chipList[index];
                    bool isSelected = selectedChip == chipTitle;
//Important
                return Row(
      children: [

        /// ONLY "All" chip er age icon
        if (chipTitle == "All")
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 6),
            child: GestureDetector(
              onTap: () {
                _scaffoldKey.currentState?.openDrawer();
              },
              child: Image.asset(
                "assets/images/compass1.png", 
                height: 30,
                width: 30,
               
              ),
            ),
          ),
//Important


        Padding(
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
        ),
      ],
    );
                  },
                ),
              ),
            ),
          ),
        


          Expanded(
  child: PageView(
    controller: _pageController,
    physics: const NeverScrollableScrollPhysics(),
    children: [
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
                "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/505995365_122176919972317508_7095469746876200483_n.jpg?_nc_cat=111&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeFhkd1knT285WAmxmLWAmo2p0u21I2tEXSnS7bUja0RdKzAm3Yl-o_U8tbjLhlhvCPAZE2leZnh9l6orB8dWC4u&_nc_ohc=GgilGboXLNUQ7kNvwGqhrG1&_nc_oc=AdlqarIItKVLHATEB96NXAT8X9RHb8qLfti2-IqRwYYQ3CQavc2rfs10PBsFMbc3KYw&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=RozBm2z8N204hywU9XGx5g&oh=00_Afld3T9kQMp-Ou3jQRh7RXSNJx-UL2niRgJvLm_WkNlKAg&oe=694F156F",
                fit: BoxFit.fill,
                )
              ),
            ),
          ),
         
          Container(
            height: 75,
            color: Colors.black,
         
         
               child:  InkWell(
                onTap: () {
                  setState(() {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                  });
                },


                child:  ListTile(
                  leading: CircleAvatar(
                 child: InkWell(
                   onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                  },
                  
                  child: Image.asset("assets/images/p1.png", height: 60, width: 60,)),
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
                 
            
           
          ),


          SizedBox(height: 12,),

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
                "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/486043810_1297352565306812_4131932438586837686_n.jpg?_nc_cat=111&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeE8iCfQjGVQSWLohNGBETyl1VR4iLNvteHVVHiIs2-14W5fpptHsqZRdnk952-s7WCEd38cq8KhEyq5cg9cOArd&_nc_ohc=gJClI3fLufIQ7kNvwHdHYew&_nc_oc=AdmTCcHoe8n204MRPASoaMB0GvLnV5cJZDZMo98x1wd5JED5NL123sos_rfEfioDyXA&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=_4sKiJ9gp4ilZIBN84FkTA&oh=00_Aflsw7yYP4cRXmv0fIQ1IS20KnIfxN1-w4eAV3BdKS27Lg&oe=694F1C90",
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
                 child: InkWell(
                   onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                  },
                  child: Image.asset("assets/images/p2.png", height: 60, width: 60,)),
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

          SizedBox(height: 15,),

          ListTile(
          leading: Image.asset(
            "assets/images/shorts2.png",
             height: 50,
             width: 50,
          ),
          title: Text("Shorts", style: TextStyle(color: Colors.white, fontSize: 20),  ),

        ),
        SizedBox(height: 5,),





          Row(
      children: [
        SizedBox(width: 3,),
        Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 1),
              child: Container(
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
             Padding(
               padding: const EdgeInsets.only(left: 1),
               child: Container(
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








           SizedBox(height: 30,),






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
                "https://img.freepik.com/premium-psd/youtube-video-thumbnail-web-banner-template-business-video-with-youtube-marketing-company_797457-134.jpg?semt=ais_hybrid&w=740&q=80",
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
                 child: InkWell(
                   onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                  },
                  child: Image.asset("assets/images/p3.png", height: 60, width: 60,)),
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

          SizedBox(height: 12,),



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
                "https://img.freepik.com/premium-psd/school-education-admission-youtube-thumbnail-web-banner-template_475351-415.jpg",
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
                 child: InkWell(
                   onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                  },
                  child: Image.asset("assets/images/p4.png", height: 60, width: 60,)),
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

          SizedBox(height: 12,),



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
                "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/505995947_122176919720317508_3572003017671180197_n.jpg?_nc_cat=109&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeHQbwnHKlmMwlDrlS3T4m9EJJ7_t310BRAknv-3fXQFEF0Iw0C-eMSRYAzD1SwsRQex122p3XLMOlJo8eEnCy3y&_nc_ohc=q6xfmz_NN_IQ7kNvwGY95fF&_nc_oc=AdnL-xHacylOc7O5xT9LbpFh7FHgCLajQi0zjg_7Ls58SNi_ivesf_iYpOc39VKtpec&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=Yjg-Qt9K3LIei6A61BValQ&oh=00_Afl5Sf7zzbxQAAjTkcpt_W6-haFEky3weyyhCGKBlY-u5w&oe=694F15C4",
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
                 child: InkWell(
                   onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                  },
                  child: Image.asset("assets/images/p5.png", height: 60, width: 60,)),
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
          SizedBox(height: 12,),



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
                "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/506201908_122176919468317508_402474828351844410_n.jpg?_nc_cat=111&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeGccEjZnD4XKUnHfRPXKnxCBgvDz7T3bQoGC8PPtPdtCqMC5ucsCGyY8wjOF5p0OIalJZDSpXCxorKOt1fHWbmq&_nc_ohc=IGjTMD9tg0sQ7kNvwF7vRZ9&_nc_oc=AdnUROZgV_N3AqNVICMWQN33XTfrzxWhMSTsSRMPrIJBOe8jeLdTIPxY8Rqk21xAk48&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=i2D_sjWefJWzRpRYxBWM5g&oh=00_Afkvjdb8qxAFE7cXpLyI5qInO-pJnPys9PxTxgy-KZzYNw&oe=694F0925",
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
                 child: InkWell(
                   onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                  },
                  child: Image.asset("assets/images/p6.png", height: 60, width: 60,)),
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

          SizedBox(height: 12,),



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
                "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/505497457_122176919840317508_8900343076271726962_n.jpg?_nc_cat=100&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeHkI9prTWshQoNAcZBYB8HMWqmFIXzIZ8laqYUhfMhnyZh6mUqloSKHEHh8_LV0rJ9LxKzqfraL4DBFFQo1C8UW&_nc_ohc=EfFPx30cmhYQ7kNvwG0JbOa&_nc_oc=AdkYN_6SOruwC5tnv51X0ykL4P30K_TJw3EIUVHIAmmUMnoiALpeO_sZdawI3jjRsOo&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=Oi7R2KgNhTB0ry1Ow3Jegw&oh=00_Afk-Aa-vqPkJkdK93WHu_CJlsgpJbO_9xNyZthCPtivNTQ&oe=694EF21E",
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
                 child: Image.asset("assets/images/p7.png", height: 60, width: 60,),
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
          SizedBox(height: 12,),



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
                "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/506001606_122176919870317508_8458385792550769481_n.jpg?_nc_cat=106&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeGOdbBlMnHY3O20AELPaPKsr67ky8xhb4qvruTLzGFvijak5s6PJWgq2cL5w50-8wPCytRxrjlObstzk4FPw-_1&_nc_ohc=cCug7kLVSKkQ7kNvwGLwJ8g&_nc_oc=Adki6sjzW6cjE31QrZDG1SCu2QGI9eJFuoOs-LsN8RS6GxD_oSG284-4lWV1eG7_Hk0&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=AaY57fXgYCRr-y6u7AegYA&oh=00_AfnXqF_wmlN7vFSQQeWaqaZKn_IH8LdGtNz5enOvb9CO_A&oe=694F03DC",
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
                 child: Image.asset("assets/images/p8.png", height: 60, width: 60,),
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

          SizedBox(height: 12,),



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
                "https://cdn.dribbble.com/userupload/10627950/file/original-3bbe640edae8451196016eb2897f2f9f.jpg?resize=752x&vertical=center",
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
                 child: Image.asset("assets/images/p11.png", height: 60, width: 60,),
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
          SizedBox(height: 12,),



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
                "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/506020788_122176920014317508_3412003095508104160_n.jpg?_nc_cat=101&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeE8-WbVNPvYMR5-WyjsXCMTGfI_dooKrXcZ8j92igqtdwWK01b9Lt-0UYuaZlyAf94_egAj3ywDdcy2yoAt4NTU&_nc_ohc=VD_Cg3RcaxwQ7kNvwGuAzJd&_nc_oc=Adnsr5eEZrt5_iLkpLwPKTTADqh-JpUaRPsoJ4Rsl_fod6ZzkayDIw3w9PS723D_RZE&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=83CuYQm_Zg03AZ_sHITe1Q&oh=00_Afk46fwIPalb2FYoewTlX4d278kDBWsnSfMCFmQGPk7e6Q&oe=694EF2B5",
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
                 child: Image.asset("assets/images/p12.png", height: 60, width: 60,),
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
          SizedBox(height: 12,),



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
                "https://mir-s3-cdn-cf.behance.net/project_modules/1400_webp/7eb1a2198327725.663f4b88e901e.jpg",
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
                 child: Image.asset("assets/images/p13.png", height: 60, width: 60,),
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

          SizedBox(height: 12,),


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
                "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/597970287_816556148049067_5989560954385739971_n.jpg?_nc_cat=106&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeH9xXOkkvrak-0gd1C-hOFfp5r50vh851-nmvnS-HznXxNLHb4RWG-GYzvF90qC4d4GeV652dghdUO_nj5p0wSN&_nc_ohc=HhH6MczZLiQQ7kNvwGqA-kk&_nc_oc=Adlx7HrjOWrhtqN11Gr5UQl_fJ2SZa7YvrBEDVzN52JqtTKGjSBi1CwDtknMp00TTD0&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=WriGKzr1rja41aJNqOpKpQ&oh=00_Afnv3hdVsPcaQbnqfLo-v1iqd3ZI1wIl7k882NvZOo1isw&oe=694EFBCA",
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
                 child: Image.asset("assets/images/p14.png", height: 60, width: 60,),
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

          SizedBox(height: 12,),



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
                "https://wpassets.trainingpeaks.com/wp-content/uploads/2025/04/01171028/031025.1-CyclingRun.2.jpg",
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
                 child: Image.asset("assets/images/p15.png", height: 60, width: 60,),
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

          SizedBox(height: 12,),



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
                "https://cdn01.justjared.com/wp-content/uploads/headlines/2025/12/avengers-castchanges.jpg",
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
                 child: Image.asset("assets/images/p16.png", height: 60, width: 60,),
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

          SizedBox(height: 12,),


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
                "https://marketplace.canva.com/EAFSv6o6beQ/2/0/1600w/canva-red-bold-finance-youtube-thumbnail-vGSnQGShz3c.jpg",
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
                 child: Image.asset("assets/images/p1.png", height: 60, width: 60,),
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
          SizedBox(height: 12,),


          
        ],
      )
    ),

   

      // News page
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
                "https://i.ytimg.com/vi/oEfr_XrQFg0/hq720.jpg?v=69443de1&sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLC3PmZrZjG6tNiYBE2kSgR9EekTNQ",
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

      
      
      // Gaming page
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

         


          
        ],
      )
    ),


      // Songs page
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


      // Movies page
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


      // Funny page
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
                "https://i.pinimg.com/736x/cc/a1/ba/cca1ba28ca2a159c156cb59386a99688.jpg",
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
                 child: InkWell(
                   onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                  },
                  child: Image.asset("assets/images/p4.png", height: 60, width: 60,)),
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


      // Football page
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
                "https://i.ytimg.com/vi/7RJk23Wr_xs/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLBhd_wEGUVCQMpKnkR28Fn6BYa0jQ",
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
                 
          )
           
         

          
        ],
      )
    ),


      // Critket page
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
                "https://img.olympics.com/images/image/private/t_s_pog_staticContent_hero_xl_2x/f_auto/primary/wmsrfzdcgcspu8grtusk",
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


      // Entertainment page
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
                "https://sb.kaleidousercontent.com/67418/1920x1100/c90f4e1295/yt-thumbnail-page.png",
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

