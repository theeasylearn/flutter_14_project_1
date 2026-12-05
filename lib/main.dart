import 'package:flutter/material.dart';

class ListTileDemo extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: Card(
            child: ListTile(
              contentPadding: EdgeInsets.all(10),
              leading: Image.asset("images/flag.png"),
              title: Text(
                "India",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Divider(
                    color: Colors.grey,
                    thickness: 1,
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("New Delhi"),
                      Row(
                        children: [
                          Image.asset(
                            "images/edit.png",
                            width: 28,
                            height: 28,
                          ),
                          SizedBox(width: 5),
                          Image.asset(
                            "images/delete.png",
                            width: 28,
                            height: 28,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(ListTileDemo());
}