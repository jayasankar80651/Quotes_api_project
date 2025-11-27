// To parse this JSON data, do
//
//     final quotesModelApi = quotesModelApiFromJson(jsonString);

import 'dart:convert';

QuotesModelApi quotesModelApiFromJson(String str) =>
    QuotesModelApi.fromJson(json.decode(str));

class QuotesModelApi {
  List<Quote> quotes;

  QuotesModelApi({required this.quotes});

  factory QuotesModelApi.fromJson(Map<String, dynamic> json) => QuotesModelApi(
    quotes: List<Quote>.from(json["quotes"].map((x) => Quote.fromJson(x))),
  );
}

class Quote {
  int id;
  String quote;
  String author;

  Quote({required this.id, required this.quote, required this.author});

  factory Quote.fromJson(Map<String, dynamic> json) =>
      Quote(id: json["id"], quote: json["quote"], author: json["author"]);
}
