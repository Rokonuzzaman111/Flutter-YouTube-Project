import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter/cupertino.dart';
import 'package:youtube_project/Pages/channel_page.dart';



class AllVideoPage extends StatefulWidget {
  final String videoUrl;
  const AllVideoPage({super.key, required this.videoUrl});

  @override
  State<AllVideoPage> createState() => _AllVideoPageState();
}

class _AllVideoPageState extends State<AllVideoPage> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    // ignore: deprecated_member_use
    _controller = VideoPlayerController.asset("assets/Videos/video1.mp4")
    ..initialize().then((_){
      setState(() {
        _controller.play();
      });

    }
    );

  }

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }


  void skipForward(){
    final currentPosition = _controller.value.position;
    final duration = _controller.value.duration;

    Duration newPosition = currentPosition + Duration(seconds: 10);

    if(newPosition > duration){
      newPosition = duration;

    }
     _controller.seekTo(newPosition);


  }



  void skipBackward() {
    final currentPosition = _controller.value.position;
    Duration newPosition = currentPosition - const Duration(seconds: 10);
    if (newPosition < Duration.zero) {
      newPosition = Duration.zero;
    }
    _controller.seekTo(newPosition);
  }







 //like
 String? activeButton;

 bool isLiked = false;
 bool isUnLiked = false;
  
  //ElevetedButton
  
   ButtonStyle get buttonStyle => ElevatedButton.styleFrom(
     
      backgroundColor: isSubscribed ? Colors.grey : const Color.fromARGB(255, 255, 255, 255),

      foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      fixedSize: Size.fromHeight(2),
      textStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20))
      ),
    );

    bool isSubscribed = false;






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      body:
      SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child:
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
               Container(
                  margin: EdgeInsets.only(top: 30,),
                  height: 265,
                  width: 1080,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(0)
                  ),
                  child: Hero(
                    tag: 'videoHero',
                    
                  
                      
                      child: Stack(
                        children: [ 
                                            GestureDetector(
                    onDoubleTap: skipForward, // ডাবল ক্লিক করলে ফরোয়ার্ড
                    child: AspectRatio(
                      aspectRatio: MediaQuery.of(context).size.width/265,
                      child: VideoPlayer(_controller),
                    ),
                  ),


                  Positioned.fill(
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onDoubleTap: skipBackward,
                            behavior: HitTestBehavior.translucent,
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onDoubleTap: skipForward,
                            behavior: HitTestBehavior.translucent,
                          ),
                        ),
                      ],
                    ),
                  ),


                        ]
                      ),
                  
                    
                  ),
          
              
              ),
               
          
              //Back Button
              Positioned(
          top: 25,
          left: 2,
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30,),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
              ),
          
           
          Positioned(
            top: 126,
            left: 192,
          
                child: AnimatedOpacity(
                       opacity: _controller.value.isPlaying ? 0.0 : 1.0,
                           duration: const Duration(milliseconds: 300),
           child:
                   IconButton(
                  iconSize: 60,
                  color: Colors.white,
                  icon: Icon(
                    _controller.value.isPlaying
                        ? Icons.pause_circle
                        : Icons.play_circle,
                  ),
                  onPressed: () {
                    setState(() {
                      
                   
                    _controller.value.isPlaying
                        ? _controller.pause()
                        : _controller.play();
                        }); 
                  },
                
          
                
              ),
              ),
              ),
          
             
             Positioned(
              child: Container(
          
              )
             )
              
            ],
           ),


           SizedBox(height: 1,),


           SingleChildScrollView(
            scrollDirection: Axis.vertical,
             child: Container(
              height: 130,
              width: double.infinity,
              color:   const Color.fromARGB(255, 26, 24, 24),
              child: Column(
               
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8, top: 10),
                    child: Wrap(
                      children: [
             
                    
                    Text(
                      "How to Build a YouTube Style Video Streaming App in Flutter from Scratch | Step by Step Guide",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15
                      ),
                    ),
                     ],
                    ), 
                  ),
                  SizedBox(height: 4,),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text(
                      "@Codex  5.7M views  2 month ago   #Flutter #Codex",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 10
                      ),
                    
                    ),
                  ),
                  SizedBox(height: 10,),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                  
                 child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: CircleAvatar(
                       child: InkWell(
                         onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                  },
                        child: Image.asset("assets/images/p4.png", height: 50, width: 50,)),
                        ),
                        
                      ),
             
                      
             
                      SizedBox(width: 10,),
                      ElevatedButton(
                        style: buttonStyle,
                        onPressed: (){
                          setState(() {
                             isSubscribed = !isSubscribed;
                          });
             
                        }, 
                       
                      child: Text(
                        
                        isSubscribed ? "Subscribed" : "Subscribe",
             
                        style: TextStyle(
                          fontSize: 10
                        ),
                      )
                      ),
             
             
             SizedBox(width: 8,),
             
             
                      Container(
                        
                        height: 30,
                        width: 125,
                        //color: Colors.amber,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color.fromARGB(147, 121, 117, 105),
                        ),
                        child: Row(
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
                          size: 15,
                        ),
                        
                        ),
                        Text(
                          "12k |",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11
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
                        size: 15,
                      ),
                      ),
                       ],
                     )            
                  ),
             
                  SizedBox(width: 5,),
             
             
                       Container(
                        
                        height: 30,
                        width: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color.fromARGB(147, 121, 117, 105),
                        ),
                         child: Center(
                           child: IconButton( onPressed: () {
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
             
                      icon: 
                         Icon(
                          Icons.share_sharp,
                             size: 16,
                              color: Colors.grey,
                            )
                             ),
                         )
                 ),
             
             
                 SizedBox(width: 8,),
                  Container(
                    padding: EdgeInsets.only(bottom: 0, left: 8),
                        
                        height: 30,
                        width: 75,
                        //color: Colors.amber,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color.fromARGB(147, 121, 117, 105),
                        ),
                        child: Row(
                    children: [
                      Icon(Icons.save, color: Colors.grey, size: 20,),
             
                       SizedBox(width: 6,),
                      Text("Save",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13
                      ),
                      ),
             
                       ],
                     )            
                  ),
             
             
             
             
                  SizedBox(width: 8,),
                  Container(
                    padding: EdgeInsets.only(bottom: 0, left: 8),
                        
                        height: 30,
                        width: 105,
                        //color: Colors.amber,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color.fromARGB(147, 121, 117, 105),
                        ),
                        child: Row(
                    children: [
                      Icon(Icons.download, color: Colors.grey, size: 20,),
             
                       SizedBox(width: 6,),
                      Text("Download",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13
                      ),
                      ),
             
                       ],
                     )            
                  ),
             
             
                  SizedBox(width: 8,),
                  Container(
                    padding: EdgeInsets.only(bottom: 0, left: 8),
                        
                        height: 30,
                        width: 75,
                        //color: Colors.amber,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color.fromARGB(147, 121, 117, 105),
                        ),
                        child: Row(
                    children: [
                      Icon(CupertinoIcons.scissors, color: Colors.grey, size: 20,),
             
                       SizedBox(width: 6,),
                      Text("Clip",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13
                      ),
                      ),
             
             
                      
             
             
                       ],
                     )            
                  ),
             
             
             
                  SizedBox(width: 8,),
                  Container(
                    padding: EdgeInsets.only(bottom: 0, left: 8),
                        
                        height: 30,
                        width: 75,
                        //color: Colors.amber,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color.fromARGB(147, 121, 117, 105),
                        ),
                        child: Row(
                    children: [
                      Icon(CupertinoIcons.flag, color: Colors.grey, size: 20,),
             
                       SizedBox(width: 6,),
                      Text("report",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13
                      ),
                      ),
             
             
                      
             
             
                       ],
                     )            
                  ),
             
             
             
             
             
             
                    ],
                  )
                 ), 

                 
             
                 
             
                ],
              ),
             ),
           ),



               

               SizedBox(height:14,),

                Padding(
                  padding: const EdgeInsets.only(left: 8.5),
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
                  "https://scontent.fdac183-1.fna.fbcdn.net/v/t39.30808-6/505995365_122176919972317508_7095469746876200483_n.jpg?_nc_cat=111&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeFhkd1knT285WAmxmLWAmo2p0u21I2tEXSnS7bUja0RdKzAm3Yl-o_U8tbjLhlhvCPAZE2leZnh9l6orB8dWC4u&_nc_ohc=GgilGboXLNUQ7kNvwGqhrG1&_nc_oc=AdlqarIItKVLHATEB96NXAT8X9RHb8qLfti2-IqRwYYQ3CQavc2rfs10PBsFMbc3KYw&_nc_zt=23&_nc_ht=scontent.fdac183-1.fna&_nc_gid=RozBm2z8N204hywU9XGx5g&oh=00_Afld3T9kQMp-Ou3jQRh7RXSNJx-UL2niRgJvLm_WkNlKAg&oe=694F156F",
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
                 
            
           
          ),


          SizedBox(height: 12,),
                 







        ],
      ) ,

       
      )

    );
  }
}


