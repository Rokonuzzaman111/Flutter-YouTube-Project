import 'package:flutter/material.dart';
import 'package:youtube_project/Pages/all_video_page.dart';
import 'package:youtube_project/Pages/channel_page.dart';
import 'package:youtube_project/Pages/default_data.dart';


class Sports extends StatefulWidget {
  const Sports({super.key});

  @override
  State<Sports> createState() => _SportsState();
}

class _SportsState extends State<Sports> {

//eleveted
   ButtonStyle get buttonStyle => ElevatedButton.styleFrom(
     
      backgroundColor: isSubscribed ? Colors.grey : const Color.fromARGB(255, 255, 255, 255),

      foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      fixedSize: Size(210, 20),
      textStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20))
      ),
    );

    bool isSubscribed = false;


    //outline
  ButtonStyle get buttonStyle1 => OutlinedButton.styleFrom(
    backgroundColor: const Color.fromARGB(255, 49, 47, 47),
    foregroundColor: Colors.white


  );























  @override
  Widget build(BuildContext context) {

    bool isDots = true;
    bool isSearch = true;
    








    return Scaffold(

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.black,
        toolbarHeight: 50,
        title: Text("Sports", style: TextStyle(color: Colors.white, fontSize: 21),),
        leading: IconButton(onPressed: (){
          setState(() {
            Navigator.pop(context);
          });

        }, icon: Icon(Icons.arrow_back, size: 25, color: Colors.white,)
        ),
      
        actions: [
     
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
      






      body: SafeArea(
       
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            
            
            
                      // Home
                    SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: 
                    
                         Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                            SizedBox(height: 10,),
            
                           SizedBox(
                          height:450,
                               child: PageView(
                                scrollDirection: Axis.horizontal,
                           children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>AllVideoPage(videoUrl:
                                 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
                                 )));
                              },
                              child: Stack(
                                children: [
                              
                                
                                  Container(
                                    height: 430,
                              width: double.infinity,
                              color: const Color.fromARGB(255, 0, 0, 0),
                              child: Image.network(
                                "https://graphicsfamily.com/wp-content/uploads/edd/2020/11/Sports-eCommerce-Instagram-Post-Design-Download-scaled.jpg",
                                 fit: BoxFit.fill,
                              
                              ),
                                                    ),
                                                    Positioned(
                                                      top: 320,
                                                      left: 30,
                                                      child: Text(
                              "Plicart Songs",
                              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                                                      
                                                      )
                                                    ),
                                                
                              
                                                     Positioned(
                                                      top: 350,
                                                      left: 20,
                                                      child: Text(
                              "Rahman Dakait Entry Song Dhurandhar ",
                              style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                                                      
                                                      )
                                                    ),
                              
                                                  
                              
                                                     Positioned(
                                                      top: 380,
                                                      left: 20,
                                                      child: Text(
                              "(Official Song)",
                              style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                                                      
                                                      )
                                                    ),
                              
                              
                              
                              
                              
                              
                              
                                                    ],
                                                  ),
                            ),
            
            
            
            
            
                      InkWell(
                         onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>AllVideoPage(videoUrl:
                                 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
                                 )));
                              },
                        child: Stack(
                                children: [
                        
                                
                                  Container(
                                    height: 430,
                              width: double.infinity,
                              color: const Color.fromARGB(255, 0, 0, 0),
                              child: Image.network(
                                "https://img.freepik.com/premium-psd/football-man-match-post-template_412608-2027.jpg",
                                 fit: BoxFit.fill,
                              
                              ),
                          ),
                          Positioned(
                            top: 320,
                            left: 30,
                            child: Text(
                              "Fligut Critva",
                              style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 18, fontWeight: FontWeight.bold),
                            
                            )
                          ),
                                          
                        
                           Positioned(
                            top: 350,
                            left: 20,
                            child: Text(
                              "Rahman Dakait Entry Song Dhurandhar ",
                              style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                            
                            )
                          ),
                        
                        
                        
                           Positioned(
                            top: 380,
                            left: 20,
                            child: Text(
                              "(Official Song)",
                              style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                            
                            )
                          ),
                        
                        
                        
                        
                        
                        
                        
                          ],
                        ),
                      ),
            
            
            
            
            
                      InkWell(
                         onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>AllVideoPage(
                                  videoUrl: 
                                'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
                                )));
                              },
                        child: Stack(
                                children: [
                        
                                
                                  Container(
                                    height: 430,
                              width: double.infinity,
                              color: const Color.fromARGB(255, 0, 0, 0),
                              child: Image.network(
                                "https://img.freepik.com/premium-vector/sticker-style-t20-cricket-font-with-red-ball-faceless-cricketer-players-action-pose-green-gray-brush-effect-background_1302-34787.jpg",
                                 fit: BoxFit.fill,
                              
                              ),
                          ),
                          Positioned(
                            top: 320,
                            left: 30,
                            child: Text(
                              "Litupat Garivas",
                              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                            
                            )
                          ),
                                          
                        
                           Positioned(
                            top: 350,
                            left: 20,
                            child: Text(
                              "Rahman Dakait Entry Song Dhurandhar ",
                              style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                            
                            )
                          ),
                        
                        
                        
                           Positioned(
                            top: 380,
                            left: 20,
                            child: Text(
                              "(Official Song)",
                              style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                            
                            )
                          ),
                        
                        
                        
                        
                        
                        
                        
                          ],
                        ),
                      ),
            
            
            
            
            
                      InkWell(
                         onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>AllVideoPage(videoUrl: 
                                'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
                                )));
                              },
                        child: Stack(
                                children: [
                        
                                
                                  Container(
                                    height: 430,
                              width: double.infinity,
                              color: const Color.fromARGB(255, 0, 0, 0),
                              child: Image.network(
                                "https://img.freepik.com/premium-psd/ad-basketball-game-called-game_332376-304.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                                 fit: BoxFit.fill,
                              
                              ),
                          ),
                          Positioned(
                            top: 320,
                            left: 30,
                            child: Text(
                              "Tylar Blanks",
                              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                            
                            )
                          ),
                                          
                        
                           Positioned(
                            top: 350,
                            left: 20,
                            child: Text(
                              "Rahman Dakait Entry Song Dhurandhar ",
                              style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                            
                            )
                          ),
                        
                        
                        
                           Positioned(
                            top: 380,
                            left: 20,
                            child: Text(
                              "(Official Song)",
                              style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                            
                            )
                          ),
                        
                        
                        
                          ],
                        ),
                      ),
            
            
                     ]
                            )
            
                         )
                     ]
            
            
                )
                ),
            
                SizedBox(height: 20,),
            
            
                Padding(
                    padding: const EdgeInsets.only(left: 18),
                    child: Row(
            children: [
              Text("Highlights",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18
              ),
              
              ),
              SizedBox(width: 260,),
            
                  OutlinedButton(
                style: buttonStyle1,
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
                  "https://i.pinimg.com/736x/58/54/89/585489e110a2df3232449ebefba79b8e.jpg",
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
                  "https://media.sportsplatform.io/bleacher-report/pt/images/2025-12/20251224055724160-null.png",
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
                  "https://media.sportsplatform.io/bleacher-report/pt/images/2025-12/20251217025543310-null.png",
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
                  "https://marketplace.canva.com/EAGkr5LyG5A/1/0/1600w/canva-red-modern-highlight-score-youtube-thumbnail-PNb2J2n8MMY.jpg",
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
                  "https://cdn3.f-cdn.com//files/download/203966049/foot%204.png?width=780&height=439&fit=crop",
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
            
            
            
            
            
            
            
             SizedBox(height: 20,),
            
            
                Padding(
                    padding: const EdgeInsets.only(left: 18),
                    child: Row(
            children: [
              Text("Trending",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18
              ),
              
              ),
              SizedBox(width: 260,),
            
                  OutlinedButton(
                style: buttonStyle1,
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
                  "https://e0.365dm.com/25/04/2048x1152/skysports-graphic-liverpool_6888268.png?20250416145749",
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
                  "https://images.mlssoccer.com/image/private/t_editorial_landscape_8_desktop_mobile/mls/jcmdyd0hhky2yivpom2n.jpg",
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
                  "https://mir-s3-cdn-cf.behance.net/project_modules/1400_webp/cc26ec193079615.65e62366b24d2.jpg",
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
                  "https://marketplace.canva.com/EAGkr5LyG5A/1/0/1600w/canva-red-modern-highlight-score-youtube-thumbnail-PNb2J2n8MMY.jpg",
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
                  "https://cdn3.f-cdn.com//files/download/203966049/foot%204.png?width=780&height=439&fit=crop",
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
            




                                  SizedBox(height: 14,),


                 Padding(
                   padding: const EdgeInsets.only(left: 10),
                   child: Container(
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
                                   "https://i.ytimg.com/vi/9HX_tQBA-Iw/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLDUsSnOznKb3FN1MOaY-7ohMh2wAw",
                                   fit: BoxFit.fill,
                                   )
                                 ),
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
                    "Raistor  796k views . 10 days ago",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 206, 190, 190)
                    ),
                  ),
                )
               ), 
                 
            
           
          ),






                      SizedBox(height: 14,),


                 Padding(
                   padding: const EdgeInsets.only(left: 10),
                   child: Container(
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
                                   "https://i.ytimg.com/vi/VcYhfXGnSkA/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLBVyf_ReHspnFugLa9DWnKrCt-JFw",
                                   fit: BoxFit.fill,
                                   )
                                 ),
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
                    "Raistor  796k views . 10 days ago",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 206, 190, 190)
                    ),
                  ),
                )
               ), 
                 
            
           
          ),





            SizedBox(height: 14,),


                 Padding(
                   padding: const EdgeInsets.only(left: 10),
                   child: Container(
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
                                   "https://media.cnn.com/api/v1/images/stellar/prod/231202112633-lionel-messi-world-cup-2022-file.jpg?c=16x9&q=h_833,w_1480,c_fill",
                                   fit: BoxFit.fill,
                                   )
                                 ),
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
                    "Raistor  796k views . 10 days ago",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 206, 190, 190)
                    ),
                  ),
                )
               ), 
                 
            
           
          ),







            SizedBox(height: 14,),


                 Padding(
                   padding: const EdgeInsets.only(left: 10),
                   child: Container(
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
                                   "https://d1csarkz8obe9u.cloudfront.net/posterpreviews/football-world-cup-match-youtube-thumbnail-design-template-6910e2dde001d54103cf978cde366304_screen.jpg?ts=1732959620",
                                   fit: BoxFit.fill,
                                   )
                                 ),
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
                    "Raistor  796k views . 10 days ago",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 206, 190, 190)
                    ),
                  ),
                )
               ), 
                 
            
           
          ),






                          









            
            
              ]
                    
                    ),
          ),
      ),
    
            











   backgroundColor: Colors.black,

    );
  }
}