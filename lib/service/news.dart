import 'dart:convert';
import 'package:daily_digest/models/article_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';  // For showing snackbar

class News {
  List<ArticleModel> news = [];

  Future<void> getNews(BuildContext context) async {
    String url = "https://newsapi.org/v2/everything?q=general&apiKey=ddb82d1f795443c591a18b213e340f6a";

    try {
      var response = await http.get(Uri.parse(url));
      print("HTTP status: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        if (jsonData['status'] == 'ok') {
          if (jsonData["articles"] != null) {
            jsonData["articles"].forEach((element) {
              if (element["urlToImage"] != null && element["description"] != null) {
                news.add(ArticleModel(
                  urlToImage: element["urlToImage"],
                  desc: element["description"],
                  title: element["title"],
                  url: element["url"],
                ));
              }
            });
          } else {
            print("No articles found in API response");
            _showError(context, "No articles found");
          }
        } else {
          print("API status error: ${jsonData['status']}, message: ${jsonData['message']}");
          _showError(context, "API error: ${jsonData['message']}");
        }
      } else {
        print("HTTP error: ${response.statusCode}");
        _showError(context, "HTTP error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
      _showError(context, "Something went wrong: $e");
    }
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
