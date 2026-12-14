import 'package:flutter/material.dart';
import '13_listtile_demo.dart';
import '14_sizedbox_demo.dart';
import '15_aspectratio_demo.dart';
import '16_table_demo.dart';
import '17_wrap_demo.dart';
import '18_listview_demo.dart';

class GridViewDemo extends StatelessWidget {
  List<Map<String, String>> country = [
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
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("GridView Example"),
        ),
        body: GridView.builder(
          padding: EdgeInsets.all(10),
          itemCount: country.length,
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
                      country[index]['name']!,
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
                        country[index]['flag']!,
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
                                country[index]['capital']!,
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
                                country[index]['currency']!,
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
        ),
      ),
    );
  }
}

void main() {
  runApp(GridViewDemo());
}