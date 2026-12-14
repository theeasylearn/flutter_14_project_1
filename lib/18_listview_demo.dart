import 'package:flutter/material.dart';

class ListViewDemo extends StatelessWidget {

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
        home: Scaffold(
          appBar: AppBar(),
          body: ListView.builder(
              itemCount: 30,
              itemBuilder: (context, index){
                return Padding(
                  padding: const EdgeInsets.only(left: 10,right:10),
                  child: Card(
                    child: ListTile(
                      title: Text(countries[index]['name'].toString(),style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold
                      ),),
                      subtitle: Text(countries[index]['capital'].toString() + " - " + countries[index]['currency'].toString()),
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(countries[index]['flag'].toString()),
                      ),
                    ),
                  ),
                );
              }),
        ));
  }
}
