import 'package:flutter/material.dart';
import 'package:daily_digest/service/show_category_news.dart';
import 'package:daily_digest/models/show_category.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:daily_digest/pages/article_view.dart';
// import 'package:lottie/lottie.dart';

class CategoryNews extends StatefulWidget {
  final String name;
  CategoryNews ({required this.name});

  @override
  State<CategoryNews> createState() => _CategoryNewsState();
}

class _CategoryNewsState extends State<CategoryNews> {
  List<ShowCategoryModel> categories = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    getNews();
  }

  Future<void> getNews() async {
    ShowCategoryNews showCategoryNews = ShowCategoryNews();
    await showCategoryNews.getCategoryNews(widget.name.toLowerCase());
    setState(() {
      categories = showCategoryNews.categories;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[400],

      body: Container(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top/1.7),

        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                    child: Text(
                      "${widget.name[0].toUpperCase()}${widget.name.substring(1).toLowerCase()}",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                  ),
                ],
              )

            ),
            SizedBox(height: 10),
            SizedBox(
              height: 15 // Constrain height of horizontal ListView

            ),

            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18),
                  ),
                  color: Colors.white,
                ),
                   child: loading
              ? Center(child: CircularProgressIndicator(color: Colors.white))
          : ListView.builder(
      scrollDirection: Axis.vertical,
   physics: BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: 10),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),

          child: Container(
            decoration: BoxDecoration(

              color: Colors.white12,
            ),
            child: CategoryTile(
              title: categories[index].title ?? '',
              desc: categories[index].desc??'',
              image: categories[index].urlToImage ?? '',
              url: categories[index].url ?? '',
            ),
          ),
        );

      },
    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryTile extends StatelessWidget {
  final String image, title, desc,url;

  const CategoryTile({
    super.key,
    required this.image,
    required this.title,
    required this.desc,
    required this.url
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context,MaterialPageRoute(builder: (context)=>ArticleView(blogUrl: url)));
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.grey[100],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                image,
                width: double.infinity,
                height: MediaQuery.of(context).size.height / 4,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Container(
                      height: MediaQuery.of(context).size.height / 4,
                      color: Colors.grey,
                      child: Icon(Icons.broken_image, size: 50),
                    ),
              ),
            ),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4),
            Text(
              desc,
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: Colors.black87,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
