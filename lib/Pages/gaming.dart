import 'package:flutter/material.dart';
import 'package:youtube_project/Pages/all_video_page.dart';
import 'package:youtube_project/Pages/channel_page.dart';
import 'package:youtube_project/Pages/default_data.dart';

class Gaming extends StatefulWidget {
  const Gaming({super.key});

  @override
  State<Gaming> createState() => _GamingState();
}

class _GamingState extends State<Gaming> {
  @override
  Widget build(BuildContext context) {

     bool isCast = true;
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
        ]
       ) ,
       body: SafeArea(
         child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
           child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  
                     Image.asset(
                      "assets/images/ytgaming1.png",
                      height: 90,
                      width: 90,
                  
                    
                    ),
           
                    SizedBox(width: 7,),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Text(
                        "Gaming",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22
                      
                        ),
                      
                      ),
                    ),
                
                ],
              ),
           
              
                 Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text(
                        "Featured",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16
                      
                        ),
                      
                      ),
                    ),

                    SizedBox(height: 12,),
                      Padding(
                        padding: const EdgeInsets.only(left:10),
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
                                        "https://i.ytimg.com/vi/Ua6C65IFQ_Y/hq720.jpg?sqp=-oaymwEnCNAFEJQDSFryq4qpAxkIARUAAIhCGAHYAQHiAQoIGBACGAY4AUAB&rs=AOn4CLC7c151QM1_uKy6emqWLA1sovvcfg",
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
                    "Zerox Truva  796k views . 10 days ago",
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
                                   "https://i.ytimg.com/vi/a6DS63Fh0es/hq720.jpg?sqp=-oaymwEnCNAFEJQDSFryq4qpAxkIARUAAIhCGAHYAQHiAQoIGBACGAY4AUAB&rs=AOn4CLD5juR_CA8W1NNAbZgFZhHVQu31gw",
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

          SizedBox(height: 24,),
          Padding(
            padding: const EdgeInsets.only(left: 13.5),
            child: Text(
              "Top Popular Games",
               style: TextStyle(
                    color: Colors.white,
                    fontSize: 15
                      ),
            ),
          ),

          SizedBox(height: 21,),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Stack(
                  children: [
                    Container(
                      height: 292,
                      width: 186,
                     // color: Colors.amber,
                    ),
                    Positioned(
                      left: 10,
                      child:  Container(
                        height: 245,
                        width: 165,
                        
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          color: Colors.amber,
                        ),
                                           child: ClipRRect(
                         borderRadius: BorderRadius.circular(25),
                         child: Image.network(
                          "https://dl.dir.freefiremobile.com/common/web_event/official2.ff.garena.all/202510/c2a8ca2ad7851717d6584e9cd1239bd0.jpg",
                           fit: BoxFit.fill
                         ),
                        ),
                     ),
                
                   
                    ),

                    Positioned(
                      top: 247,
                      left: 18,
                      child:
                        Text(
                          "Free Fire",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18
                          ),
                        ),
                    
                    ),
                       Positioned(
                      top: 271,
                      left: 18,
                      child:
                        Text(
                          "50k watching",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14
                          ),
                        ),
                    
                    ),

                  
                
                  ],
                ),

              



                Stack(
                  children: [
                    Container(
                      height: 292,
                      width: 186,
                   //   color: Colors.amber,
                    ),
                    Positioned(
                      left: 10,
                      child:  Container(
                        height: 245,
                        width: 165,
                        
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          color: Colors.amber,
                        ),
                                           child: ClipRRect(
                         borderRadius: BorderRadius.circular(25),
                         child: Image.network(
                          "https://img.redbull.com/images/c_crop,x_522,y_0,h_1080,w_810/c_fill,w_450,h_600/q_auto,f_auto/redbullcom/2022/3/1/fda3pk48b4x7rgir9xzj/minecraft",
                           fit: BoxFit.fill
                         ),
                        ),
                     ),
                
                   
                    ),

                    Positioned(
                      top: 247,
                      left: 18,
                      child:
                        Text(
                          "Minecrfat",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18
                          ),
                        ),
                    
                    ),
                       Positioned(
                      top: 271,
                      left: 18,
                      child:
                        Text(
                          "108k watching",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14
                          ),
                        ),
                    
                    ),

                  
                
                  ],
                ),


                 Stack(
                  children: [
                    Container(
                      height: 292,
                      width: 186,
                    //  color: Colors.amber,
                    ),
                    Positioned(
                      left: 10,
                      child:  Container(
                        height: 245,
                        width: 165,
                        
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          color: Colors.amber,
                        ),
                                           child: ClipRRect(
                         borderRadius: BorderRadius.circular(25),
                         child: Image.network(
                          "https://store-images.s-microsoft.com/image/apps.21507.13663857844271189.4c1de202-3961-4c40-a0aa-7f4f1388775a.20ed7782-0eda-4f9d-b421-4cc47492edc6",
                           fit: BoxFit.fill
                         ),
                        ),
                     ),
                
                   
                    ),

                    Positioned(
                      top: 247,
                      left: 18,
                      child:
                        Text(
                          "Valorant",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18
                          ),
                        ),
                    
                    ),
                       Positioned(
                      top: 271,
                      left: 18,
                      child:
                        Text(
                          "41k watching",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14
                          ),
                        ),
                    
                    ),

                  
                
                  ],
                ),



                
                 Stack(
                  children: [
                    Container(
                      height: 292,
                      width: 186,
                    //  color: Colors.amber,
                    ),
                    Positioned(
                      left: 10,
                      child:  Container(
                        height: 245,
                        width: 165,
                        
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          color: Colors.amber,
                        ),
                                           child: ClipRRect(
                         borderRadius: BorderRadius.circular(25),
                         child: Image.network(
                          "https://gamerspotstorage01.s3.ap-south-1.amazonaws.com/wp-content/uploads/2023/05/23134358/GTAV.jpg",
                           fit: BoxFit.fill
                         ),
                        ),
                     ),
                
                   
                    ),

                    Positioned(
                      top: 247,
                      left: 18,
                      child:
                        Text(
                          "Gta-5",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18
                          ),
                        ),
                    
                    ),
                       Positioned(
                      top: 271,
                      left: 18,
                      child:
                        Text(
                          "26k watching",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14
                          ),
                        ),
                    
                    ),

                  
                
                  ],
                ),

                 Stack(
                  children: [
                    Container(
                      height: 292,
                      width: 186,
                     // color: Colors.amber,
                    ),
                    Positioned(
                      left: 10,
                      child:  Container(
                        height: 245,
                        width: 165,
                        
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          color: Colors.amber,
                        ),
                                           child: ClipRRect(
                         borderRadius: BorderRadius.circular(25),
                         child: Image.network(
                          "https://m.media-amazon.com/images/M/MV5BNjg4ODBmOWEtYjlmNi00OTc2LTg0MWEtNmNlZjc0NzQ3OGI5XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg",
                           fit: BoxFit.fill
                         ),
                        ),
                     ),
                
                   
                    ),

                    Positioned(
                      top: 247,
                      left: 18,
                      child:
                        Text(
                          "Candy Crush",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18
                          ),
                        ),
                    
                    ),
                       Positioned(
                      top: 271,
                      left: 18,
                      child:
                        Text(
                          "18k watching",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14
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
                                   "https://mir-s3-cdn-cf.behance.net/project_modules/1400/50627a175474311.64b4b17cb24b3.jpg",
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
                                   "https://payhip.com/cdn-cgi/image/format=auto,width=1500/https://pe56d.s3.amazonaws.com/o_1hd1d8rbfgio12q61nrk1thpcq21c.png",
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
                                   "https://i.redd.it/technoblade-never-dies-part-2-animation-thumbnails-squared-v0-59bhusyuyjmd1.jpg?width=1920&format=pjpg&auto=webp&s=cd654a370fd6b4e9bf97b2b5301d9a317ac204aa",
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
                                   "https://indiater.com/wp-content/uploads/2021/06/free-fortnite-game-thumbnail-banner-design-psd-template.jpg",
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
                                   "https://i.ytimg.com/vi/tsx95odmMCw/maxresdefault.jpg",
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
          







           
           
            ],
           
           ),
         ),
       ),












      backgroundColor: Colors.black12,
    );
  }
}