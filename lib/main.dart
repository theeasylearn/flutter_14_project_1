import 'package:flutter/material.dart';
import '13_listtile_demo.dart';
import '14_sizedbox_demo.dart';
import '15_aspectratio_demo.dart';
import '16_table_demo.dart';
import '17_wrap_demo.dart';
import '18_listview_demo.dart';
import '19_gridview_demo_1.dart';
import 'package:flutter/gestures.dart';
class List_grid_view_demo extends StatelessWidget {
  List<Map<String, String>> countries = [
    {
      "name": "India",
      "capital": "New Delhi",
      "currency": "Indian Rupee (INR)",
      "flag": "https://flagcdn.com/w320/in.png"
    },
    {
      "name": "United States",
      "capital": "Washington, D.C.",
      "currency": "US Dollar (USD)",
      "flag": "https://flagcdn.com/w320/us.png"
    },
    {
      "name": "United Kingdom",
      "capital": "London",
      "currency": "British Pound (GBP)",
      "flag": "https://flagcdn.com/w320/gb.png"
    },
    {
      "name": "Canada",
      "capital": "Ottawa",
      "currency": "Canadian Dollar (CAD)",
      "flag": "https://flagcdn.com/w320/ca.png"
    },
    {
      "name": "Australia",
      "capital": "Canberra",
      "currency": "Australian Dollar (AUD)",
      "flag": "https://flagcdn.com/w320/au.png"
    },
    {
      "name": "Japan",
      "capital": "Tokyo",
      "currency": "Japanese Yen (JPY)",
      "flag": "https://flagcdn.com/w320/jp.png"
    },
    {
      "name": "China",
      "capital": "Beijing",
      "currency": "Chinese Yuan (CNY)",
      "flag": "https://flagcdn.com/w320/cn.png"
    },
    {
      "name": "Russia",
      "capital": "Moscow",
      "currency": "Russian Ruble (RUB)",
      "flag": "https://flagcdn.com/w320/ru.png"
    },
    {
      "name": "Germany",
      "capital": "Berlin",
      "currency": "Euro (EUR)",
      "flag": "https://flagcdn.com/w320/de.png"
    },
    {
      "name": "France",
      "capital": "Paris",
      "currency": "Euro (EUR)",
      "flag": "https://flagcdn.com/w320/fr.png"
    },
    {
      "name": "Italy",
      "capital": "Rome",
      "currency": "Euro (EUR)",
      "flag": "https://flagcdn.com/w320/it.png"
    },
    {
      "name": "Spain",
      "capital": "Madrid",
      "currency": "Euro (EUR)",
      "flag": "https://flagcdn.com/w320/es.png"
    },
    {
      "name": "Brazil",
      "capital": "Brasilia",
      "currency": "Brazilian Real (BRL)",
      "flag": "https://flagcdn.com/w320/br.png"
    },
    {
      "name": "Argentina",
      "capital": "Buenos Aires",
      "currency": "Argentine Peso (ARS)",
      "flag": "https://flagcdn.com/w320/ar.png"
    },
    {
      "name": "Mexico",
      "capital": "Mexico City",
      "currency": "Mexican Peso (MXN)",
      "flag": "https://flagcdn.com/w320/mx.png"
    },
    {
      "name": "Saudi Arabia",
      "capital": "Riyadh",
      "currency": "Saudi Riyal (SAR)",
      "flag": "https://flagcdn.com/w320/sa.png"
    },
    {
      "name": "United Arab Emirates",
      "capital": "Abu Dhabi",
      "currency": "UAE Dirham (AED)",
      "flag": "https://flagcdn.com/w320/ae.png"
    },
    {
      "name": "Singapore",
      "capital": "Singapore",
      "currency": "Singapore Dollar (SGD)",
      "flag": "https://flagcdn.com/w320/sg.png"
    },
    {
      "name": "Malaysia",
      "capital": "Kuala Lumpur",
      "currency": "Malaysian Ringgit (MYR)",
      "flag": "https://flagcdn.com/w320/my.png"
    },
    {
      "name": "Thailand",
      "capital": "Bangkok",
      "currency": "Thai Baht (THB)",
      "flag": "https://flagcdn.com/w320/th.png"
    },
    {
      "name": "South Korea",
      "capital": "Seoul",
      "currency": "South Korean Won (KRW)",
      "flag": "https://flagcdn.com/w320/kr.png"
    },
    {
      "name": "Nepal",
      "capital": "Kathmandu",
      "currency": "Nepalese Rupee (NPR)",
      "flag": "https://flagcdn.com/w320/np.png"
    },
    {
      "name": "Bhutan",
      "capital": "Thimphu",
      "currency": "Bhutanese Ngultrum (BTN)",
      "flag": "https://flagcdn.com/w320/bt.png"
    },
    {
      "name": "Bangladesh",
      "capital": "Dhaka",
      "currency": "Bangladeshi Taka (BDT)",
      "flag": "https://flagcdn.com/w320/bd.png"
    },
    {
      "name": "Pakistan",
      "capital": "Islamabad",
      "currency": "Pakistani Rupee (PKR)",
      "flag": "https://flagcdn.com/w320/pk.png"
    },
    {
      "name": "New Zealand",
      "capital": "Wellington",
      "currency": "New Zealand Dollar (NZD)",
      "flag": "https://flagcdn.com/w320/nz.png"
    },
    {
      "name": "Switzerland",
      "capital": "Bern",
      "currency": "Swiss Franc (CHF)",
      "flag": "https://flagcdn.com/w320/ch.png"
    },
    {
      "name": "Sweden",
      "capital": "Stockholm",
      "currency": "Swedish Krona (SEK)",
      "flag": "https://flagcdn.com/w320/se.png"
    },
    {
      "name": "Norway",
      "capital": "Oslo",
      "currency": "Norwegian Krone (NOK)",
      "flag": "https://flagcdn.com/w320/no.png"
    },
    {
      "name": "Egypt",
      "capital": "Cairo",
      "currency": "Egyptian Pound (EGP)",
      "flag": "https://flagcdn.com/w320/eg.png"
    }
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      scrollBehavior: MaterialScrollBehavior().copyWith(
        dragDevices: {
          PointerDeviceKind.touch,
          PointerDeviceKind.mouse,
        },
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text("Column Example"),
          backgroundColor: Colors.blue,
        ),
        body: Column(
          children: [
            Expanded(
              flex: 1,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: countries.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 300,
                    margin: EdgeInsets.all(5),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          countries[index]['flag']!,
                          fit: BoxFit.cover,
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.all(10),
                            color: Colors.black54,
                            child: Text(
                              countries[index]['name']!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                child: GridView.builder(
                  padding: EdgeInsets.all(10),
                  itemCount: countries.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    mainAxisExtent: 260,
                  ),
                  itemBuilder: (ctx, index) {
                    return Card(
                      elevation: 5,
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: Column(
                          children: [
                            // First line - Country name
                            Text(
                              countries[index]['name']!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                            SizedBox(height: 10),
                            // Second line - Country flag
                            Expanded(
                              child: Image.network(
                                countries[index]['flag']!,
                                width: double.infinity,
                                fit: BoxFit.contain,
                              ),
                            ),
                            Divider(),
                            // Third line - Capital and Currency
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Capital"),
                                      Text(
                                        countries[index]['capital']!,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 5),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text("Currency"),
                                      Text(
                                        countries[index]['currency']!,
                                        textAlign: TextAlign.right,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(List_grid_view_demo());
}