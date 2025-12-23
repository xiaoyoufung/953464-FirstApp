import 'package:firstapp/pages/detail.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Computer Knowledge")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            MyBox(
              "What is a computer?",
              "Computer is a things to calculate and do any other works",
              "https://cdn.pixabay.com/photo/2016/03/26/13/09/cup-of-coffee-1280537_1280.jpg",
            ),
            SizedBox(height: 20),
            MyBox(
              "What is Flutter?",
              "Flutter is a tool to create a mobile application",
              "https://cdn.pixabay.com/photo/2019/06/06/14/32/water-slide-4256112_1280.jpg",
            ),
            SizedBox(height: 20),
            MyBox(
              "What is Dart?",
              "Dart is the language used in Flutter",
              "https://cdn.pixabay.com/photo/2018/02/05/23/05/plant-3133501_1280.jpg",
            ),
          ],
        ),
      ),
    );
  }

  Widget MyBox(String title, String subtitle, String imageURL) {
    return Container(
      padding: EdgeInsets.all(20),
      height: 150,
      decoration: BoxDecoration(
        color: Colors.blue[200],
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(imageURL),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.5),
            BlendMode.darken,
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(subtitle, style: TextStyle(fontSize: 15, color: Colors.white)),
          SizedBox(height: 10),
          TextButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsPage()));
          }, child: Text("read more")),
        ],
      ),
    );
  }
}
