import 'package:flutter/material.dart';
import 'package:youtube_project/Pages/home.dart';

main(){
  runApp(const MyApp());


}


class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyApp();
}

class _MyApp extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
         home: HomePage(),
         theme: ThemeData(primaryColor: Colors.black38),
         debugShowCheckedModeBanner: false,
    );
  }
}