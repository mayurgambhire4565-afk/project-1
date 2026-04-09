import 'package:flutter/material.dart';
import 'package:vyapo_app/features/view/vyapo_secondscreen.dart';

class firstscreen extends StatelessWidget {
  const firstscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(padding: EdgeInsets.only(top: 100)),
          Center(
            child: Image.asset(
              "assets/images/vyapo1.png",
              fit: BoxFit.cover,
              height: 280,
              width: 280,
            ),
          ),
          Text(
            "VYAPO",
            style: TextStyle(
              color: Colors.amberAccent,
              fontSize: 45,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text("Discover Top Products", style: TextStyle(fontSize: 15)),
          Text("From Best Near By Sellers", style: TextStyle(fontSize: 15)),
          Text("At discounted Price", style: TextStyle(fontSize: 15)),
          SizedBox(height: 50),
          SizedBox(
            height: 45,
            width: 300,
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => secondscreen()),
                );
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.amberAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                "Let's get started",
                style: TextStyle(color: Colors.black, fontSize: 15),
              ),
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "I already have an account",
                style: TextStyle(color: Colors.black, fontSize: 15),
              ),
              SizedBox(width: 10),
              IconButton(
                iconSize: 18,
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(minHeight: 30, minWidth: 30),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => secondscreen()),
                  );
                },
                style: IconButton.styleFrom(backgroundColor: Colors.brown),
                icon: Icon(Icons.arrow_forward_rounded, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
