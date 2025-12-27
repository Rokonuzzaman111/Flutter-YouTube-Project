import 'package:flutter/material.dart';
import 'package:youtube_project/Pages/default_data.dart';
import 'package:youtube_project/Pages/music_playlist.dart';
import 'package:youtube_project/Pages/yt_music.dart';

class Music extends StatefulWidget {
  const Music({super.key});

  @override
  State<Music> createState() => _MusicState();
}

class _MusicState extends State<Music> {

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
   ButtonStyle get buttonStyle1 => ElevatedButton.styleFrom(
     
      backgroundColor:  const Color.fromARGB(63, 36, 35, 35),

     
      fixedSize: Size(210, 20),
      
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20))
      ),
    );



String? activeButton;


















  @override
  Widget build(BuildContext context) {

    bool isDots = true;
    bool isSearch = true;
    








    return Scaffold(

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.black,
        toolbarHeight: 50,
        title: Text("Music", style: TextStyle(color: Colors.white, fontSize: 21),),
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
        child: DefaultTabController(
          length: 2,
          child: Column(
            children: [
              TabBar(
                isScrollable: true,
                labelColor: Colors.white,
                indicatorColor: Colors.white,
                dividerColor: const Color.fromARGB(255, 32, 32, 32),
                labelPadding: EdgeInsetsGeometry.only(right: 30),
                unselectedLabelColor: Colors.grey,
                tabs: const [
                  Tab(text: "Home"),
                  Tab(text: "Posts"),
                ],
              ),

              Expanded(
                child: TabBarView(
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
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
                            },
                            child: Stack(
                              children: [
                            
                              
                                Container(
                                  height: 430,
                            width: double.infinity,
                            color: const Color.fromARGB(255, 0, 0, 0),
                            child: Image.network(
                              "https://img.freepik.com/premium-psd/night-party-social-media-post-template_574474-488.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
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
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
                            },
                      child: Stack(
                              children: [
                      
                              
                                Container(
                                  height: 430,
                            width: double.infinity,
                            color: const Color.fromARGB(255, 0, 0, 0),
                            child: Image.network(
                              "https://img.freepik.com/premium-psd/music-artist-promotional-post_1259336-985.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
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
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
                            },
                      child: Stack(
                              children: [
                      
                              
                                Container(
                                  height: 430,
                            width: double.infinity,
                            color: const Color.fromARGB(255, 0, 0, 0),
                            child: Image.network(
                              "https://img.freepik.com/premium-vector/modern-music-social-media-banner-template_635529-1032.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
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
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
                            },
                      child: Stack(
                              children: [
                      
                              
                                Container(
                                  height: 430,
                            width: double.infinity,
                            color: const Color.fromARGB(255, 0, 0, 0),
                            child: Image.network(
                              "https://img.freepik.com/premium-psd/music-night-party-flyer-social-media-banner-instagram-post-template_612040-240.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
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







          
        ],
      ),
    ),



           SizedBox(height: 10,),

             Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Container(
                    height: 65,
                    width:65,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      shape: BoxShape.circle
                    ),
                    child: Image.asset(
                      "assets/images/ytmusic.png",
                    fit: BoxFit.fill,
                    
                    ),
                  ),
                ),

                SizedBox(width: 13,),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 13, right: 70),
                      child: Text(
                        "Music",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold
                        ),
                      
                      ),
                    ),
                
              



                   SizedBox(width: 13,),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20, right: 20),
                  child: Text(
                    "125M subscribers",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                      fontWeight: FontWeight.bold
                    ),
                  
                  ),
                ),

                ],
                ),


              ],


             ),

             SizedBox(height: 16,),

             Row(
              children: [
                 Padding(
                   padding: const EdgeInsets.only(left: 10),
                   child: ElevatedButton(
                        style: buttonStyle,
                        onPressed: (){
                          setState(() {
                             isSubscribed = !isSubscribed;
                          });
                   
                        }, 
                       
                      child: Text(
                        
                        isSubscribed ? "Subscribed" : "Subscribe",
                   
                        style: TextStyle(
                          fontSize: 15
                        ),
                      )
                      ),
                 ),

                 SizedBox(width: 15,),



                 
                  
                   
                 
                   OutlinedButton(
                          style: buttonStyle1,
                          onPressed: (){
                             Navigator.push(context, MaterialPageRoute(builder: (context)=>YtMusic()));
                          
                           
                          }, 
                         
                        child: Row(
                          children: [
                            Image.asset(
                              "assets/images/music1.png",
                              height: 23,
                              width: 23,
                            ),
                            SizedBox(width: 12,),
                            Text(
                              "YouTube Music",
                              style: TextStyle(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                fontSize: 15,
                              ),
                            
                            )
                   
                          ],
                         )
                        ),
                 




              ],
             ),


             SizedBox(height: 18,),

             Padding(
               padding: const EdgeInsets.only(left: 12),
               child: Text(
                "Today's Biggest Hits",
               
                  style: TextStyle(
                        color: const Color.fromARGB(255, 255, 255, 255),
                         fontSize: 18,
                       ),
               
               ),
             ),

             SizedBox(height: 23,),

             InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
              },
               child: Row(
                children: [
                  SizedBox(width: 10,),
                  Container(
                    height: 183,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(22)
                    ),
               
                    child: ClipRRect(
                       borderRadius: BorderRadius.circular(22),
                      child: Image.network(
                        "https://img.freepik.com/premium-psd/night-music-saturday-event-flyer-square-web-banner_995965-82.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                          fit: BoxFit.fill,
                      ),
                    ),
               
               
                  ),
               
               
               
                 SizedBox(width: 13,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 13, right: 70),
                          child: Text(
                            "The Hit List",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold
                            ),
                          
                          ),
                        ),
               
                    
                                  
                    
                    
                    
                       SizedBox(width: 13,),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20, right: 20),
                      child: Text(
                        "Featuring today's reggae and dancehall hits, listen to the freshest sounds from across the Caribbean spectrum.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.bold
                        ),
                      
                      ),
                    ),
                    
                    ],
                    ),
                  ),
               
               
                ],
               ),
             ),

             SizedBox(height: 22,),

             InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
              },
               child: Row(
                children: [
                  SizedBox(width: 10,),
                  Container(
                    height: 183,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(22)
                    ),
               
                    child: ClipRRect(
                       borderRadius: BorderRadius.circular(22),
                      child: Image.network(
                        "https://img.freepik.com/premium-psd/music-concept-flyer-square-template_169869-770.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                          fit: BoxFit.fill,
                      ),
                    ),
               
               
                  ),
               
               
               
                 SizedBox(width: 13,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 13, right: 70),
                          child: Text(
                            "The Hit List",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold
                            ),
                          
                          ),
                        ),
               
                    
                                  
                    
                    
                    
                       SizedBox(width: 13,),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20, right: 20),
                      child: Text(
                        "Featuring today's reggae and dancehall hits, listen to the freshest sounds from across the Caribbean spectrum.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.bold
                        ),
                      
                      ),
                    ),
                    
                    ],
                    ),
                  ),
               
               
                ],
               ),
             ),





              SizedBox(height: 22,),

             InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
              },
               child: Row(
                children: [
                  SizedBox(width: 10,),
                  Container(
                    height: 183,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(22)
                    ),
               
                    child: ClipRRect(
                       borderRadius: BorderRadius.circular(22),
                      child: Image.network(
                        "https://img.freepik.com/premium-psd/dj-party-social-media-template_428731-455.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                          fit: BoxFit.fill,
                      ),
                    ),
               
               
                  ),
               
               
               
                 SizedBox(width: 13,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 13, right: 70),
                          child: Text(
                            "The Hit List",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold
                            ),
                          
                          ),
                        ),
               
                    
                                  
                    
                    
                    
                       SizedBox(width: 13,),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20, right: 20),
                      child: Text(
                        "Featuring today's reggae and dancehall hits, listen to the freshest sounds from across the Caribbean spectrum.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.bold
                        ),
                      
                      ),
                    ),
                    
                    ],
                    ),
                  ),
               
               
                ],
               ),
             ),




              SizedBox(height: 22,),

             InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
              },
               child: Row(
                children: [
                  SizedBox(width: 10,),
                  Container(
                    height: 183,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(22)
                    ),
               
                    child: ClipRRect(
                       borderRadius: BorderRadius.circular(22),
                      child: Image.network(
                        "https://img.freepik.com/premium-psd/club-dj-party-flyer-social-media-post_449480-1552.jpg",
                          fit: BoxFit.fill,
                      ),
                    ),
               
               
                  ),
               
               
               
                 SizedBox(width: 13,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 13, right: 70),
                          child: Text(
                            "The Hit List",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold
                            ),
                          
                          ),
                        ),
               
                    
                                  
                    
                    
                    
                       SizedBox(width: 13,),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20, right: 20),
                      child: Text(
                        "Featuring today's reggae and dancehall hits, listen to the freshest sounds from across the Caribbean spectrum.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.bold
                        ),
                      
                      ),
                    ),
                    
                    ],
                    ),
                  ),
               
               
                ],
               ),
             ),



             SizedBox(height: 25,),
             Padding(
               padding: const EdgeInsets.only(left: 15),
               child: Text("Top Listed Songs", style: TextStyle(color: Colors.white, fontSize: 17, ),),
             ),

              SizedBox(height: 22,),

             InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
              },
               child: Row(
                children: [
                  SizedBox(width: 10,),
                  Container(
                    height: 183,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(22)
                    ),
               
                    child: ClipRRect(
                       borderRadius: BorderRadius.circular(22),
                      child: Image.network(
                        "https://img.freepik.com/premium-psd/club-music-party-instagram-flyer-design_788212-729.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
                          fit: BoxFit.fill,
                      ),
                    ),
               
               
                  ),
               
               
               
                 SizedBox(width: 13,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 13, right: 70),
                          child: Text(
                            "The Hit List",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold
                            ),
                          
                          ),
                        ),
               
                    
                                  
                    
                    
                    
                       SizedBox(width: 13,),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20, right: 20),
                      child: Text(
                        "Featuring today's reggae and dancehall hits, listen to the freshest sounds from across the Caribbean spectrum.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.bold
                        ),
                      
                      ),
                    ),
                    
                    ],
                    ),
                  ),
               
               
                ],
               ),
             ),



              SizedBox(height: 22,),

             InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
              },
               child: Row(
                children: [
                  SizedBox(width: 10,),
                  Container(
                    height: 183,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(22)
                    ),
               
                    child: ClipRRect(
                       borderRadius: BorderRadius.circular(22),
                      child: Image.network(
                        "https://img.freepik.com/premium-psd/dj-club-party-flyer-social-media-post-template-banner_497997-1093.jpg",
                          fit: BoxFit.fill,
                      ),
                    ),
               
               
                  ),
               
               
               
                 SizedBox(width: 13,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 13, right: 70),
                          child: Text(
                            "The Hit List",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold
                            ),
                          
                          ),
                        ),
               
                    
                                  
                    
                    
                    
                       SizedBox(width: 13,),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20, right: 20),
                      child: Text(
                        "Featuring today's reggae and dancehall hits, listen to the freshest sounds from across the Caribbean spectrum.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.bold
                        ),
                      
                      ),
                    ),
                    
                    ],
                    ),
                  ),
               
               
                ],
               ),
             ),



              SizedBox(height: 22,),

             InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
              },
               child: Row(
                children: [
                  SizedBox(width: 10,),
                  Container(
                    height: 183,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(22)
                    ),
               
                    child: ClipRRect(
                       borderRadius: BorderRadius.circular(22),
                      child: Image.network(
                        "https://img.freepik.com/premium-psd/urban-night-party-flyer-template_225558-3.jpg",
                          fit: BoxFit.fill,
                      ),
                    ),
               
               
                  ),
               
               
               
                 SizedBox(width: 13,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 13, right: 70),
                          child: Text(
                            "The Hit List",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold
                            ),
                          
                          ),
                        ),
               
                    
                                  
                    
                    
                    
                       SizedBox(width: 13,),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20, right: 20),
                      child: Text(
                        "Featuring today's reggae and dancehall hits, listen to the freshest sounds from across the Caribbean spectrum.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.bold
                        ),
                      
                      ),
                    ),
                    
                    ],
                    ),
                  ),
               
               
                ],
               ),
             ),




              SizedBox(height: 22,),

             InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MusicPlaylist()));
              },
               child: Row(
                children: [
                  SizedBox(width: 10,),
                  Container(
                    height: 183,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(22)
                    ),
               
                    child: ClipRRect(
                       borderRadius: BorderRadius.circular(22),
                      child: Image.network(
                        "https://img.freepik.com/premium-psd/dj-club-night-party-flyer-social-media-web-banner-template_160623-1202.jpg",
                          fit: BoxFit.fill,
                      ),
                    ),
               
               
                  ),
               
               
               
                 SizedBox(width: 13,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 13, right: 70),
                          child: Text(
                            "The Hit List",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold
                            ),
                          
                          ),
                        ),
               
                    
                                  
                    
                    
                    
                       SizedBox(width: 13,),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20, right: 20),
                      child: Text(
                        "Featuring today's reggae and dancehall hits, listen to the freshest sounds from across the Caribbean spectrum.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.bold
                        ),
                      
                      ),
                    ),
                    
                    ],
                    ),
                  ),
               
               
                ],
               ),
             ),


















                         ],
                       ),
                      ), 
                  

                    // Posts

                    ListView(
              children: [
                SizedBox(height: 12,),

                //1
                ListTile(
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/ytmusic.png",  ),
                    
                  ),
                  title:Text("Getox Gamer", 
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,

                  ),
                  ) ,
                  subtitle: Text("2 years ago", 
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
                    "Your one stop shop for today's biggest Tamil hits ", 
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
                    "https://img.freepik.com/premium-psd/night-club-party-social-media-flyer-template_449480-1544.jpg",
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
                        "760k ",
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
                    backgroundImage: AssetImage("assets/images/ytmusic.png",  ),
                    
                  ),
                  title:Text("Getox Gamer", 
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,

                  ),
                  ) ,
                  subtitle: Text("4 years ago", 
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
                    "The Next World Class Songs || Happy Ending!  ", 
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
                    "https://img.freepik.com/premium-psd/church-conference-flyer-social-media-post-web-banner_450161-107.jpg",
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
                        "108k ",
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
                    backgroundImage: AssetImage("assets/images/ytmusic.png",  ),
                    
                  ),
                  title:Text("Getox Gamer", 
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,

                  ),
                  ) ,
                  subtitle: Text("8 months ago", 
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
                    "Songs Of the Year! (2025)  ", 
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
                    "https://img.freepik.com/premium-psd/poster-night-club-with-woman-cover_218271-123.jpg",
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
                        "500k ",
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
                    backgroundImage: AssetImage("assets/images/ytmusic.png",  ),
                    
                  ),
                  title:Text("Getox Gamer", 
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,

                  ),
                  ) ,
                  subtitle: Text("1 years ago", 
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
                    "Hit List of The World 🌏 ", 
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
                    "https://img.freepik.com/premium-psd/dj-party-flyer-social-media-post_69506-6629.jpg",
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
                        "426k ",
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
                    backgroundImage: AssetImage("assets/images/ytmusic.png",  ),
                    
                  ),
                  title:Text("Getox Gamer", 
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,

                  ),
                  ) ,
                  subtitle: Text("3 years ago", 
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
                    "Explore The World By Song ", 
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
                    "https://img.freepik.com/premium-psd/music-class-flyer-poster-social-media-template_452208-335.jpg?ga=GA1.1.1707467310.1760538819&semt=ais_hybrid&w=740&q=80",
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
                        "150k ",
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












   backgroundColor: Colors.black,

    );
  }
}