import 'package:flutter/material.dart';
import '13_listtile_demo.dart';
import '14_sizedbox_demo.dart';
import '15_aspectratio_demo.dart';
import '16_table_demo.dart';

class WrapDemo extends StatelessWidget {

  String ImageSource = "https://images.unsplash.com/photo-1496181133206-80ce9b88a853";
  double ScreenWidth = 0.0;
  @override
  Widget build(BuildContext context) {
    ScreenWidth = MediaQuery.of(context).size.width;
      return MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            title: Text("Wrap Demo"),
          ),
          body: SizedBox(
            width: ScreenWidth,
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.spaceEvenly,
              children: [
                 MyImagePlaceHolder(),
                 MyImagePlaceHolder(),
                 MyImagePlaceHolder(),
                 MyImagePlaceHolder(),
                 MyImagePlaceHolder(),
                 MyImagePlaceHolder(),
                 MyImagePlaceHolder(),
                 MyImagePlaceHolder(),
                 MyImagePlaceHolder(),
              ],
            ),
          )
        ),
      );
  }

  Widget MyImagePlaceHolder() {
      return Card(
        elevation: 10,
        child: Padding(
            padding:EdgeInsets.all(10),
            child: SizedBox(
              height: 150,
              width: 150,
              child: Image.network(ImageSource)
            ),
      ));
  }
}


void main() {
  runApp(WrapDemo());
}