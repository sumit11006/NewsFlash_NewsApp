import 'dart:convert';

import 'package:daily_digest/models/article_model.dart';
import 'package:http/http.dart' as http;

class NewsDataIo{
  List<ArticleModel> news1 = [];

  Future<void> getNews1() async {
    String url = "https://newsdata.io/api/1/latest?apikey=pub_ee03aaaae8a14c2880c79f0371a932b1&q=top%20headlines%20&country=in,gb,us,jp,au&language=en,hi";


    var response = await http.get(Uri.parse(url));

    var jsonData = jsonDecode(response.body);

    if (jsonData['status'] == 'success') {
      if (jsonData["results"] != null) {
        jsonData["results"].forEach((element) {
          if (element["image_url"] != null && element["description"] != null) {
            ArticleModel articleModel = ArticleModel(
              urlToImage: element["image_url"],
              desc: element["description"],
              title: element["title"],
              url: element["link"],
            );
            news1.add(articleModel);
          }
        });
      } else {
        print("No results found in NewsData.io response");
      }
    } else {
      print("API status not success: ${jsonData['status']}");
    }
  }
}
