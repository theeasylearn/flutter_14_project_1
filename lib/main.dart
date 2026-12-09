import 'package:flutter/material.dart';
import '13_listtile_demo.dart';
import '14_sizedbox_demo.dart';
import '15_aspectratio_demo.dart';

class TableDemo extends StatelessWidget {
  double oneThird = 100;
  Widget MyButton() {
    return SizedBox(height:oneThird,child:  MaterialButton(onPressed: () {},
        child: Text("-",style: TextStyle(fontSize: 60))));
  }
  @override
  Widget build(BuildContext context) {
    double fullWidth = MediaQuery.of(context).size.width ;
    double fullHeight = MediaQuery.of(context).size.height;
    oneThird = fullHeight/3;
     return MaterialApp(
       home: Scaffold(
         appBar: AppBar(
           title: Text("Tic tac "),
         ),
         body: Material(
            child: SizedBox(
                width: fullWidth,
                height: fullHeight,
                child: Table(
                  border: TableBorder.all(),
                  columnWidths: {
                      0: FractionColumnWidth(0.33),
                      1: FractionColumnWidth(0.33),
                      2: FractionColumnWidth(0.33),
                  },
                  children: [
                    TableRow(children: [
                      MyButton(),
                      MyButton(),
                      MyButton(),
                    ]),
                    TableRow(children: [
                      MyButton(),
                      MyButton(),
                      MyButton(),
                    ],

                    ),
                    TableRow(children: [
                      MyButton(),
                      MyButton(),
                      MyButton(),
                    ]),
                  ],
                ),
            ),
         ),
       )
     );
  }



}
void main() {
  runApp(TableDemo());
}