import 'package:flutter/material.dart';
import 'package:news_app/features/home/presantation/view/screens/details_screen.dart';
import 'package:news_app/features/home/presantation/view/screens/home_screen.dart';


void main() {
  runApp(NewsApp());
}
class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {HomeScreen.routeName: (context) => HomeScreen(),
      DetailsScreen.routeName: (context) => DetailsScreen()},
      initialRoute: HomeScreen.routeName,
      home: HomeScreen(),
    );
  }
}
