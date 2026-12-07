import 'package:flutter/material.dart';

class SizedBoxDemo extends StatelessWidget {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Center(
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: () {
              count++;
              print("Button Cllicked $count");
            }, child: Text("Click me ")),
          )
      ),
    );
  }
}

class  SizedBoxDemo_2 extends StatelessWidget {
  double half = 0.0;
  @override
  Widget build(BuildContext context) {
    //MediaQuery.of(context).size.height/2 return 50 height of screen
    half = MediaQuery.of(context).size.height/2;
    return MaterialApp(
      home: Stack(
          children: [
            Positioned(
                left: 0, top: 0, right: 0,
                child: Container(
                    height: half,
                    alignment: Alignment.center,
                    child: Image.asset('images/macbook.jpg',fit: BoxFit.cover,)))
            ,
            Positioned(
                left: 0, top: half,child: SizedBox(
                height: half,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(padding: EdgeInsets.all(10),
                          child: Text(
                              style: TextStyle(
                                fontSize: 16,
                              ),
                              "The latest Apple MacBook Pro, introduced in October 2026, combines exceptional performance, \n"
                                  "advanced technology, and a premium design. It is available in 14-inch and 16-inch models, \n"
                                  "featuring powerful M6, M5 Pro, or M5 Max processors, depending on the configuration. \n"
                                  "Premium models introduce a PROLED XDR touchscreen display, offering outstanding brightness, \ncolour accuracy, "
                                  "and smooth visuals. The MacBook Pro supports up to 128GB of unified memory and 16TB of SSD storage \n"
                                  "in selected configurations. It runs macOS 27 with advanced artificial intelligence features. \n "
                                  "Its impressive battery life, powerful graphics, and efficient processing make it ideal for programmers, \n"
                                  "designers, professionals, and students worldwide. \n")
                      )
                    ]
                )))
          ]
      ),
    );
  }
}
