import 'package:flutter/material.dart';


class Movies extends StatefulWidget {
  const Movies({super.key});

  @override
  State<Movies> createState() => _MoviesState();
}

class _MoviesState extends State<Movies> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white, size: 25,),
        ),
        title: Text("Movies", style: TextStyle(color: Colors.white, fontSize: 18),),

      ),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/clapperboard.png", height: 100, width: 100,),
            SizedBox(height: 10,),
            Text("You don't have any purchases" , style: TextStyle(color: Colors.white, fontSize: 15),),
            Text("Movies adn shows you rent or buy will appear here" , style: TextStyle(color: Colors.grey, fontSize: 11),)
          ],
        ),

      ),     
      backgroundColor: Colors.black,
    );
  }
}