import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:quotes_api_project/quotes_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool Loading = true;
  QuotesModelApi? datafromapi;
  getData() async {
    try {
      String url = "https://dummyjson.com/quotes";
      http.Response res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        setState(() {
          datafromapi = QuotesModelApi.fromJson(jsonDecode(res.body));
          Loading = false;
        });
      }
    } catch (error) {
      print(error.toString());
    }
  }

  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink,
      appBar: AppBar(title: Text("Quotes App"), backgroundColor: Colors.green),
      body: Loading
          ? const Center(child: CircularProgressIndicator())
          : datafromapi == null
          ? const Center(child: Text("Failed to Load Data"))
          : ListView.builder(
              itemCount: datafromapi!.quotes.length,
              itemBuilder: (context, index) {
                final quotes = datafromapi!.quotes[index];
                return Container(
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Id:${quotes.id}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Quote:${quotes.quote}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Author:${quotes.author}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
