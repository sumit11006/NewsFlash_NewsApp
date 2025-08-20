import 'dart:convert';
import 'package:daily_digest/models/show_category.dart';
import 'package:http/http.dart' as http;

class ShowCategoryNews {
  List<ShowCategoryModel> categories = [];

  Future<void> getCategoryNews(String category) async {
    for (var country in ['in', 'us', 'gb']) {
      String url = "https://gnews.io/api/v4/top-headlines?token=d15545bf2faf2b4736586d8a2031c948&country=$country&lang=en&topic=$category";

      var response = await http.get(Uri.parse(url));
      var jsonData = jsonDecode(response.body);

      if (jsonData['articles'] != null) {
        jsonData['articles'].forEach((element) {
          if (element["image"] != null && element["description"] != null) {
            ShowCategoryModel categoryModel = ShowCategoryModel(
              urlToImage: element["image"],
              desc: element["description"],
              title: element["title"],
              url: element["url"],
            );
            categories.add(categoryModel);
          }
        });
      } else {
        print("No articles found for country: $country");
      }
    }
  }
}
