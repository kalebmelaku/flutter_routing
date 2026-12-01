import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const new({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          children: [
            Text("Home Page", style: TextStyle(fontSize: 50),),
            ElevatedButton(onPressed: ()=>{
              Navigator.pushNamed(context, "/about", arguments: (
                username: "Admin", 
                location: "JJU"
                )
                )
            }, child: Text("About"
            )),
          ],
        ),
      ),
    );
  }
}

