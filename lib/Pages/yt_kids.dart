import 'package:flutter/material.dart';

class YtKids extends StatefulWidget {
  const YtKids({super.key});

  @override
  State<YtKids> createState() => _YtKidsState();
}

class _YtKidsState extends State<YtKids> {
  @override
  Widget build(BuildContext context) {
      return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white, size: 25,),
        ),
        title: Text("YouTube Kids", style: TextStyle(color: Colors.white, fontSize: 18),),

      ),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/kids.png", height: 50, width: 50,),
            SizedBox(height: 20,),
            Text("Open YouTube Kids App" , style: TextStyle(color: Colors.white, fontSize: 15),),
            SizedBox(height: 3,),
            Text("Please download YouTube Kids App on google play store." , style: TextStyle(color: Colors.grey, fontSize: 11),)
          ],
        ),

      ),     
      backgroundColor: Colors.black,
    );
  }
}