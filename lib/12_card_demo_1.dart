import 'package:flutter/material.dart';

class CardDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Center(
        child: Container(
            margin: EdgeInsets.all(40),
            child: Card(
              elevation: 10,
              color: Color(0xffEDE8E2),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Stack(
                  children: [
                    Positioned(
                      top: 0, left: 0, right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Ankit Patel"),
                          Icon(Icons.favorite,size: 32,)
                        ],
                      ),
                    ),
                    Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Image.asset("images/iphone.webp",height: 300,),
                          Text("Third Line"),
                          Text("Fourth Line"),
                        ]
                    ),
                    Positioned(
                        bottom: 0, left: 0, right: 0,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: ElevatedButton(onPressed: () {}, child: Text("Cart")),flex: 3,),
                              SizedBox(width: 5,),
                              Expanded(child: ElevatedButton(onPressed: () {}, child: Text("WishList")),flex: 2,)
                            ]
                        )
                    )
                  ],
                ),
              ),
            )
        ),
      ),
    );
  }
}
