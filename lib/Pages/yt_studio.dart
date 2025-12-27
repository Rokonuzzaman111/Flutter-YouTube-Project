import 'package:flutter/material.dart';

class YtStudio extends StatefulWidget {
  const YtStudio({super.key});

  @override
  State<YtStudio> createState() => _YtStudioState();
}

class _YtStudioState extends State<YtStudio> {
  @override
  Widget build(BuildContext context) {
        return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white, size: 25,),
        ),
        title: Text("YouTube Studio", style: TextStyle(color: Colors.white, fontSize: 18),),

      ),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/studio.png", height: 50, width: 50,),
            SizedBox(height: 20,),
            Text("Open YouTube Studio App" , style: TextStyle(color: Colors.white, fontSize: 15),),
            SizedBox(height: 3,),
            Text("Please download YouTube Studio App on google play store." , style: TextStyle(color: Colors.grey, fontSize: 11),)
          ],
        ),

      ),     
      backgroundColor: Colors.black,
    );
  }
}