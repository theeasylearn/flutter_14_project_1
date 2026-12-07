import 'package:flutter/material.dart';

class AspectRatio_demo extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Center(
          child: Card(
              elevation: 10,
              margin: EdgeInsets.all(10),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 400,
                      child: AspectRatio(
                          aspectRatio: 4/3,
                          child: Ink.image(
                              fit: BoxFit.cover,
                              image: NetworkImage(
                                  "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=600&h=300&fit=crop"
                              )
                          )
                      ),
                    ),
                    Text("The latest Apple MacBook Pro")
                  ]
              )
          )
      ),
    );
  }
}
