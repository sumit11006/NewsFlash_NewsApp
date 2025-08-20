import 'package:daily_digest/models/article_model.dart';
import 'package:daily_digest/models/category_model.dart';
import 'package:daily_digest/service/data.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:daily_digest/service/news.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:daily_digest/pages/category_news.dart';
import 'package:daily_digest/pages/article_view.dart';
import 'package:daily_digest/service/news_data_io.dart';
import 'package:daily_digest/widget/app_drawer.dart';
import 'package:daily_digest/main.dart';


class Home extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  const Home({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<CategoryModel> categories = [];
  List<ArticleModel> article = [];
  bool loading = true;

  List<ArticleModel> article1 = [];
  bool isLoading = true;


  @override
  void initState() {
    super.initState();
    categories = getCategories();
    getNews();
    fetchNewsDataIo();
  }

  getNews() async {
    News newsClass = News();
    await newsClass.getNews(context);
    article = newsClass.news;
    setState(() {
      loading = false;
    });
  }
  fetchNewsDataIo() async {
    NewsDataIo newsDataIo = NewsDataIo();
    await newsDataIo.getNews1();
    setState(() {
       article1 = newsDataIo.news1;
      isLoading = false;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      drawer: AppDrawer(
          themeMode: widget.themeMode,
          onToggleTheme: widget.onToggleTheme
      ),


      body: (loading||isLoading)
          ? Skeletonizer(
        enabled: true,
        child: _buildSkeletonContent(),
      )
          : SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: 40, left: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Builder(
                    builder: (context) => IconButton(
                      icon: Icon(Icons.menu, color: Colors.black),
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                    ),
                  ),

                  Text(
                    "NEWS",
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "FLASH",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  SizedBox(
                    height: 30,
                    width: 30,
                    child: Lottie.asset('assets/fire.json', repeat: true),
                  ),
                  SizedBox(width: 8),
                  Text(
                    "HOT NEWS",
                    style: TextStyle(
                      color: Colors.deepOrange,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 8),
              Container(
                height: MediaQuery.of(context).size.height / 2.6,
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: article.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(context,MaterialPageRoute(builder: (context)=>ArticleView(blogUrl:article[index].url??"")));
                      },
                      child: Container(
                        padding: EdgeInsets.all(10),
                        margin: EdgeInsets.only(bottom: 5, left: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Material(
                          elevation: 3.0,
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            color: Colors.grey[50],
                            width: MediaQuery.of(context).size.width / 1.8,
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: Image.network(
                                      article[index].urlToImage ??
                                          'https://via.placeholder.com/150',
                                      width: double.infinity,
                                      height: 150,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 7),
                                Text(
                                  article[index].title ?? 'No title',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 19,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 7),
                                Text(
                                  article[index].desc ?? '',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    color: Colors.black,
                                  ),

                                ),

                                Spacer(),

                                  Container(
                                    width: 80,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.amberAccent,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                      ),
                                    ),
                                    margin: EdgeInsets.only(left: 170),
                                    child: Lottie.asset(
                                      'assets/arrow.json',
                                      repeat: false,
                                      fit: BoxFit.contain,
                                    ),
                                  ),

                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 10),
              Text(
                "   Discover",
                style: TextStyle(
                  color: Colors.deepOrange,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 160,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return CategoryTile(
                      categoryname:
                      categories[index].categoryName ?? '',
                      lottiepath: categories[index].lottiePath ?? '',
                    );
                  },
                ),
              ),

              Text(
                "    Top News",
                style: TextStyle(
                  color: Colors.deepOrange,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Container(

                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  itemCount: article1.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {Navigator.push(context,MaterialPageRoute(builder: (context)=>ArticleView(blogUrl:article1[index].url??"")));}
    ,
                      child: Container(
                        margin: EdgeInsets.only(bottom: 10,right: 0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            bottomLeft: Radius.circular(20),
                          ),
                          color: Colors.grey[100],
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                bottomLeft: Radius.circular(20),
                              ),
                              child: Image.network(
                                article1[index].urlToImage??"",
                                height: 110,
                                width:
                                MediaQuery.of(context).size.width / 2.8,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 15),
                            Column(
                              children: [
                                Container(
                                  width:
                                  MediaQuery.of(context).size.width / 2.1,
                                  child: Center(
                                    child: Text(
                                      article1[index].title??" ",
                                     maxLines: 2,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                  ),

                                ),

                                SizedBox(height: 7),
                                Container(
                                  width:
                                  MediaQuery.of(context).size.width / 2.1,
                                  child: Text(
                                    article1[index].desc??" ",
                                    maxLines: 3,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      color: Colors.black,
                                    ),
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

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonContent() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(top: 40, left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Categories skeleton
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width: 60, height: 24, color: Colors.grey),
                SizedBox(width: 5),
                Container(width: 60, height: 24, color: Colors.grey),
              ],
            ),
            SizedBox(height: 20),

            // Hot News title skeleton
            Row(
              children: [
                Container(height: 30, width: 30, color: Colors.grey),
                SizedBox(width: 8),
                Container(width: 100, height: 21, color: Colors.grey),
              ],
            ),
            SizedBox(height: 8),

            // Hot News skeleton horizontal list
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Container(
                    width: 200,
                    margin: EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Container(height: 100, width: double.infinity, color: Colors.grey[300]),
                        SizedBox(height: 7),
                        Container(height: 20, width: double.infinity, color: Colors.grey[300]),
                        SizedBox(height: 7),
                        Container(height: 15, width: double.infinity, color: Colors.grey[300]),
                        Spacer(),
                        Container(height: 30, width: 80, color: Colors.grey[300]),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),

            // Discover title skeleton
            Container(width: 100, height: 24, color: Colors.grey),
            SizedBox(height: 10),

            // Discover horizontal skeleton
            SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(height: 5),
                        Container(width: 60, height: 10, color: Colors.grey),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),

            // Top News title skeleton
            Container(width: 100, height: 24, color: Colors.grey),
            SizedBox(height: 10),

            // Top News vertical list skeleton
            // Top News skeleton in row style
            ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                      // Thumbnail image skeleton
                      Container(
                        width: 100,
                        height: 80,
                        color: Colors.grey[300],
                      ),
                      SizedBox(width: 10),
                      // Title + description skeleton
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(height: 20, width: double.infinity, color: Colors.grey[300]),
                            SizedBox(height: 5),
                            Container(height: 15, width: double.infinity, color: Colors.grey[300]),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }

}

class CategoryTile extends StatelessWidget {
  final String categoryname;
  final String lottiepath;

  const CategoryTile({
    super.key,
    required this.categoryname,
    required this.lottiepath,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryNews(name: categoryname.toLowerCase()),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.all(10),
        child: Column(
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 7,
                    offset: Offset(2, 2),
                  )
                ],
              ),
              child: ClipOval(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Lottie.asset(
                    repeat: true,
                    lottiepath,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            SizedBox(height: 5),
            Text(
              categoryname,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
