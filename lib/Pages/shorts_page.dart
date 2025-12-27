import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_project/Pages/channel_page.dart';
import 'package:youtube_project/Pages/default_data.dart';

// ignore: must_be_immutable
class ShortsPage extends StatefulWidget {
  


  
  const ShortsPage({super.key,});

  @override
  State<ShortsPage> createState() => _ShortsPage();
}

class _ShortsPage extends State<ShortsPage> {

  

final List<String> videoUrls = [
    'assets/Videos/v2.mp4',
    'assets/Videos/v3.mp4',
     'assets/Videos/v4.mp4',
    'assets/Videos/v1.mp4',
];


 late List<VideoPlayerController> controllers;
int currentIndex = 0;



@override
void initState() {
  super.initState();

  controllers = videoUrls.map((url) {
    final controller =
        VideoPlayerController.asset(url);

    controller.initialize().then((_) {
      setState(() {});
    });

    controller.setLooping(true);
    return controller;
  }).toList();

  controllers[0].play(); // first video auto play
}


@override
void dispose() {
  for (var controller in controllers) {
    controller.dispose();
  }
  super.dispose();
}

//like

 String? activeButton;

 bool isLiked = false;
 bool isUnLiked = false;



  int currentindex = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        backgroundColor: Colors.black,
        title: ListTile(
          leading: Image.asset(
            "assets/images/shorts2.png",
             height: 50,
             width: 50,
          ),
          title: Text("Shorts", style: TextStyle(color: Colors.white, fontSize: 20),  ),

        ),
        actions: [
          IconButton(onPressed: (){
            showSearch(
          context: context, 
          delegate: CustomDelegateSearch()
          );
            

          }, icon: Icon(Icons.search),
          color: Colors.white,
          iconSize: 30,
          ),
         
        ],
      ),
      bottomNavigationBar: DefaultBottomNavBar(context, currentindex),
      body: PageView.builder(
  scrollDirection: Axis.vertical,
  itemCount: controllers.length,

  onPageChanged: (index) {
    controllers[currentIndex].pause();
    controllers[index].play();
    currentIndex = index;
  },

  itemBuilder: (context, index) {
    final controller = controllers[index];

    return Stack(
      children: [

        ///  VIDEO
        Container(
          color: Colors.black,
          //height: double.infinity,
          child: controller.value.isInitialized
              ? Center(
                  child: AspectRatio(
                    aspectRatio: 9/16,
                    child: VideoPlayer(controller),
                  ),
                )
              : const Center(child: CircularProgressIndicator()),
        ),

        ///  Back Button
        Positioned(
          top: 5,
          left: 2,
          child: IconButton(
            icon: const Icon(Icons.arrow_back,
                color: Colors.white, size: 30),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),

        /// Play / Pause Button
        Center(
          child: AnimatedOpacity(
            opacity: controller.value.isPlaying ? 0.0 : 1.0,
            duration: const Duration(milliseconds: 300),
            child: IconButton(
              iconSize: 60,
              color: Colors.white,
              icon: Icon(
                controller.value.isPlaying
                    ? Icons.pause_circle
                    : Icons.play_circle,
              ),
              onPressed: () {
                setState(() {
                  controller.value.isPlaying
                      ? controller.pause()
                      : controller.play();
                });
              },
            ),
          ),
        ),

        //reacts

        Positioned(
          top: 720,
          left: 10,


          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                      child: InkWell(
                         onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChannelPage()));
                  },
                        child: Image.asset("assets/images/p2.png",))
                  ),
                  SizedBox(width: 10,),
                  Text(
                    "@Codex345",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                     fontWeight: FontWeight.bold
              
                  ),
                  )
              
              
                ],
              ),

              SizedBox(height: 6,),
              Wrap(
                children: [
              Text(  
                "How to Build a YouTube Style Video Streaming App in Flutter.. ",
               style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold
              
                  ),
              )


                 ],
              )
            ],
          )
        ),



        Positioned(
          top: 480,
          right: 15,
          child: 
           Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [

              SizedBox(
                width: 31,
                height: 30,
                child: IconButton(onPressed: (){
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
                          color: activeButton =='like' ? Colors.blue : Colors.white,
                          size: 20,
                        ),
                        
                        ),
              ),

              



                Text(
                    "Like",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                     fontWeight: FontWeight.bold
              
                  ),
                  ),
                  SizedBox(height: 10,),

                   SizedBox(
                width: 33,
                height: 30,
                child: IconButton(onPressed: (){
                          setState(() {
                           if(activeButton == 'dislike'){
                            activeButton = null;
                        
                           }
                           else { 
                            activeButton = 'dislike';
                            }
                            
                          });
                        
                        }, 
                        
                        icon: Icon(
                          Icons.thumb_down,
                          color: activeButton =='dislike' ? Colors.blue : Colors.white,
                          size: 20,
                        ),
                        
                        ),
              ),

              



                Text(
                    "Dislike",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                     fontWeight: FontWeight.bold
              
                  ),
                  ),

                  SizedBox(height: 10,),

                   SizedBox(
                width: 32,
                height: 30,
                child: IconButton(onPressed: (){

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
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Divider(
                    thickness: 1.5,
                    color: Colors.white,
                  ),
                  SizedBox(height: 440,),


 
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
        width: 380,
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






                          
                        }, 
                        
                        icon: Icon(
                          Icons.comment,
                          color: Colors.white,
                          size: 20,
                        ),
                        
                        ),
              ),



                Padding(
                  padding: const EdgeInsets.only(right:6),
                  child: Text(
                      "34",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                       fontWeight: FontWeight.bold
                                
                    ),
                    ),
                ),


                  SizedBox(height: 10,),

                   SizedBox(
                width: 33,
                height: 30,
                child: IconButton(onPressed: (){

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
                          color:  Colors.white,
                          size: 20,
                        ),
                        
                        ),
              ),

              



                Text(
                    "Share",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                     fontWeight: FontWeight.bold
              
                  ),
                  ),

                  

              
            ],
           )
        )



      ],
    );
  },
),

    );
  }
}