import 'package:flutter/material.dart';
import 'home_page.dart';
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: Colors.blue, // Màu chính cho app
      ),
      home: IntroductionPage(),
    );
  }
}

class IntroductionPage extends StatefulWidget {
  @override
  _IntroductionPageState createState() => _IntroductionPageState();
}

class _IntroductionPageState extends State<IntroductionPage> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPageIndex = 0;

  void _changePage(int index) {
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 500),
      curve: Curves.ease,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('App Introduction'),
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPageIndex = index;
                });
              },
              children: [
                FeaturePage(
                  'Feature 1',
                  'Description of feature 1',
                  '1.jpg', // URL hình ảnh của tính năng 1
                ),
                FeaturePage(
                  'Feature 2',
                  'Description of feature 2',
                  '2.jpg', // URL hình ảnh của tính năng 2
                ),
                FeaturePage(
                  'Feature 3',
                  'Description of feature 3',
                  '3.jpg', // URL hình ảnh của tính năng 3
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10), // Điều chỉnh margin ở đây
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              ),
              child: Text('Go to Home Page'),
            ),
          ),
          
        ],
      ),
    );
  }
}
class FeaturePage extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;

  FeaturePage(this.title, this.description, this.imagePath);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // Chỉnh để hình ảnh full width
      height: double.infinity, // Chỉnh để hình ảnh full height
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover, // Hiển thị hình ảnh full screen
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Text(
            description,
            style: TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

