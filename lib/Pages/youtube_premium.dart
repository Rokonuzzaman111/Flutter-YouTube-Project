import 'package:flutter/material.dart';
import 'package:youtube_project/Pages/default_data.dart';
import 'package:youtube_project/Pages/yt_premium.dart';

class YoutubePremium extends StatefulWidget {
  const YoutubePremium({super.key});

  @override
  State<YoutubePremium> createState() => _YoutubePremiumState();
}

class _YoutubePremiumState extends State<YoutubePremium> {

//Elevated button
   ButtonStyle get buttonStyle => ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 47, 44, 212),
      foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      fixedSize: Size(200, 50),
    
      textStyle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10))
      ),
    );


    // outerline button

    ButtonStyle get buttonStyle1 => OutlinedButton.styleFrom(
      backgroundColor: const Color.fromARGB(169, 77, 76, 158),
      foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      fixedSize: Size(170, 50),
    
      textStyle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(40))
      ),
    );







  bool isCast = true;
  bool isDots = true;
  bool isSearch = true;

 

  //premium

 









  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(

          backgroundColor: Colors.black,
          leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white,), 
               onPressed: () {
                 Navigator.pop(context);
               },
              ),
          title: Padding(
            padding: const EdgeInsets.only(right: 80),
            child: Text(
              "Get YouTube Premium",
               style: TextStyle(
                color: Colors.white,
                fontSize: 16
               ),
               overflow: TextOverflow.visible,
            
            ),


          ),

          actions: [
      if(isCast)
            IconButton(
                    onPressed: (){
                      castBottomSheet(context);
                    }, 
                    icon: Icon(
                      Icons.cast,
                      color: Colors.white,
                      size: 24,
                    
                    )
                    ),
            

      SizedBox(width: 10,),

if(isSearch)
       IconButton(
               onPressed: (){
          showSearch(
          context: context, 
          delegate: CustomDelegateSearch()
          );
               }, 
               icon: Icon(
          Icons.search,
          color: Colors.white,
          size: 24,
               )
               ),
      

      SizedBox(width: 10,),

if(isDots)
       IconButton(
               onPressed: (){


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
               icon: Icon(
          Icons.more_vert,
          color: Colors.white,
          size: 24,
               )
               ),
       


    ],

        ),



        body: SafeArea(
          child: Center(
            
              child: Container(
                width: double.infinity,
                 height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient
                  (colors: [
                     Color(0xFF23074d),
                     Color(0xFFcc5333),
                    
                     
                  ],
                  begin: Alignment.topLeft,   
                  end: Alignment.bottomRight,
                  )
                ),

                child: Column(
                 // mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Padding(
                       padding: const EdgeInsets.only(top: 80),
                       child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                           Image.asset(
                                         "assets/images/youtube.png",
                                         height: 42,
                                         fit: BoxFit.contain,
                                      
                         ),
                          SizedBox(width: 6),
                       
                           Text(
                                 "YouTube Premium",
                                 style: TextStyle(
                                   color: Colors.white,
                                   fontSize: 26, 
                                   fontWeight: FontWeight.bold,
                                 ),
                               ),
                       
                        
                           ],
                          ),
                     ),
                    

                     SizedBox(height: 40,),
      Text(
        "All YouTube.",
         style: TextStyle(
            color: Colors.white,
            fontSize: 30, 
            fontWeight: FontWeight.bold,
          ),
      ),
      SizedBox(height: 2,),
      Text(
        "No interuptions.",
         style: TextStyle(
            color: Colors.white,
            fontSize: 30, 
            fontWeight: FontWeight.bold,
          ),
      ),
       
            SizedBox(height: 20,),


             Text(
        "YouTube and YouTube Music ad-free,",
         style: TextStyle(
            color: Colors.white,
            fontSize: 16, 
            fontWeight: FontWeight.bold,
          ),
      ),

         SizedBox(height: 3,),


             Text(
        "offline, and in the bbackground",
         style: TextStyle(
            color: Colors.white,
            fontSize: 16, 
            fontWeight: FontWeight.bold,
          ),
      ),


          

           SizedBox(height: 25,),


             Text(
        "1-month trial for BDT 0. then",
         style: TextStyle(
            color: Colors.white,
            fontSize: 16, 
            fontWeight: FontWeight.bold,
          ),
      ),

         SizedBox(height: 3,),


             Text(
        "BDT 239,00/month- Cancel anytime",
         style: TextStyle(
            color: Colors.white,
            fontSize: 16, 
            fontWeight: FontWeight.bold,
          ),
      ),

      SizedBox(height: 20,),









      SizedBox(height: 35,),
      ElevatedButton(
        style: buttonStyle,
        
        onPressed: (){
          setState(() {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>GetPremium()));
          });
          

      }, 
      child: Text(
        "Try 1 month for BDT 0",
        style: TextStyle(
            color: Colors.white,
            fontSize: 15, 
            fontWeight: FontWeight.bold,
          ),
      )
  )










              

              





                  ],
                ),





              ),

              
              
            



        )
        ),





     
       
    );
   
  }

}