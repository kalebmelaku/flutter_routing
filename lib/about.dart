import 'package:flutter/material.dart';

class About extends StatefulWidget {
  const new({super.key});

  @override
  State<About> createState() => _AboutState();
}

class _AboutState extends State<About> {
  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)?.settings.arguments as ({String username, String location});

    final username = data.username;
    final location = data.location;

    return Scaffold(
      appBar: AppBar(title: Text("About Page"), 
      backgroundColor: Colors.blue),
      body: Column(
        children: [
          Text("Hello $username. Welcome to $location", style: TextStyle(fontSize: 50)),
          Center(
            child: ElevatedButton(
              onPressed: () => {Navigator.pushNamed(context, "/")},
              child: Text("Home"),
            ),
          ),
        ],
      ),
    );
  }
}
