import 'package:flutter/material.dart';
import 'package:youtube_project/Pages/all_video_page.dart';

class YourVideo extends StatefulWidget {
  const YourVideo({super.key});

  @override
  State<YourVideo> createState() => _YourVideoState();
}

class _YourVideoState extends State<YourVideo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white, size: 25,),
        ),
        title: Text("Your videos", style: TextStyle(color: Colors.white, fontSize: 18),),

      ),
      body:                ListView(
  children: [
    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),




    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),




    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),



    SizedBox(height: 10,),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 10),

        Container(
          height: 110,
          width: 190,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllVideoPage(
                    videoUrl:
                        "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "heroVideo",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://cdn.dribbble.com/userupload/8608724/file/original-e1605bc6b2d2e6acf9a1b204f1b04cea.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Creative youtube thumbnail design template | Free PSD",
                style: TextStyle(color: Colors.white, fontSize: 13.6),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6),
              Text(
                "1.5M views · 2 years ago",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),


    SizedBox(height: 7,),

    



  ],
),

      backgroundColor: Colors.black,
    );
  }
}