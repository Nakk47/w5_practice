import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        
        // body: Center(
        //   child: Container(
        //     width: 250,
        //     padding: EdgeInsets.all(16),
        //     decoration: BoxDecoration(
        //       color: Colors.green,
        //       borderRadius: BorderRadius.circular(12),
        //     ),
        //     child: Row(
        //       children: [
        //         Icon(Icons.travel_explore, color: Colors.white),
        //         SizedBox(width: 10),
        //         Text(
        //           'Travelling',
        //           style: TextStyle(color: Colors.white, fontSize: 18),
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HobbyCard(
                title: 'Travelling',
                icon: Icons.travel_explore,
                color: Colors.green,
              ),
              SizedBox(height: 10),
              HobbyCard(title: 'Reading', icon: Icons.book),
              SizedBox(height: 10),
              HobbyCard(
                title: 'Skating',
                icon: Icons.skateboarding,
                color: Colors.orange,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class HobbyCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

 const HobbyCard({
    super.key,
    required this.title,
    required this.icon,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          SizedBox(width: 10),
          Text(title, style: TextStyle(color: Colors.white, fontSize: 18)),
        ],
      ),
    );
  }
}
