import 'package:flutter/material.dart';


class YtMusic extends StatefulWidget {
  const YtMusic({super.key});

  @override
  State<YtMusic> createState() => _YtMusicState();
}

class _YtMusicState extends State<YtMusic> {
  @override
  Widget build(BuildContext context) {
       return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white, size: 25,),
        ),
        title: Text("YouTube Music", style: TextStyle(color: Colors.white, fontSize: 18),),

      ),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/music1.png", height: 50, width: 50,),
            SizedBox(height: 20,),
            Text("Open YouTube Music App" , style: TextStyle(color: Colors.white, fontSize: 15),),
            SizedBox(height: 3,),
            Text("Please download YouTube Music App on google play store." , style: TextStyle(color: Colors.grey, fontSize: 11),)
          ],
        ),

      ),     
      backgroundColor: Colors.black,
    );
  }
}