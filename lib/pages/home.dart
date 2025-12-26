import 'package:firstapp/pages/detail.dart';
import 'package:flutter/material.dart';
import 'dart:convert';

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
        child: FutureBuilder(
          future: DefaultAssetBundle.of(context).loadString('assets/data.json'),
          builder: (context, snapshot) {
            // Check if the future has completed successfully
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }

            // Check for errors
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            // Check if data is null
            if (!snapshot.hasData || snapshot.data == null) {
              return Center(child: Text('No data available'));
            }

            var data = json.decode(snapshot.data.toString());

            return ListView.builder(
              itemBuilder: (BuildContext context, int index) {
                return MyBox(
                  data[index]['title'],
                  data[index]['subtitle'],
                  data[index]['image_url'],
                  data[index]['detail']
                );
              },
              itemCount: data.length,
            );
          },
        ),
      ),
    );
  }

  Widget MyBox(String title, String subtitle, String imageURL, String detail) {
    var v1, v2, v3, v4;
    v1 = title;
    v2 = subtitle;
    v3 = imageURL;
    v4 = detail;
    return Container(
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.only(bottom: 10), // Added spacing between items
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
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DetailsPage(v1: v1, v2: v2, v3: v3, v4: v4,)),
              );
            },
            child: Text("read more"),
          ),
        ],
      ),
    );
  }
}