import 'package:flutter/material.dart';
import 'package:news_app/features/home/domain/entites/news_model_entity.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});
  static const routeName = 'DetailsScreen';

  @override
  Widget build(BuildContext context) {
    final artical = ModalRoute.of(context)!.settings.arguments as ArticlesEntity;
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: AppBar(
        backgroundColor: Color(0xff1877F2),
        centerTitle: true,
        title: Text(
          'Details Screen',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          width: double.infinity,

          child: Column(
            mainAxisAlignment: .center,
            children: [
              Image.network(artical.urlToImage ),
              Text(
                artical.title ,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffE4E6EB),
                ),
              ),
              Text(
                maxLines: 1,
                artical.description,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 14, color: Color(0xffB0B3B8)),
              ),
              Text(
                artical.content ,
                maxLines: 3,
                style: TextStyle(fontSize: 16, color: Color(0xffB0B3B8)),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String dummyImage =
    'https://images.theconversation.com/files/651621/original/file-20250226-32-jxjhmy.jpg?ixlib=rb-4.1.0&rect=0%2C0%2C5991%2C3997&q=20&auto=format&w=320&fit=clip&dpr=2&usm=12&cs=strip';
