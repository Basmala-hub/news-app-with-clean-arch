import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home/domain/use_case/get_news_use_case.dart';
import 'package:news_app/features/home/presantation/view/screens/details_screen.dart';
import 'package:news_app/features/home/presantation/view/widget/image_item_widget.dart';
import 'package:news_app/features/home/presantation/view_model/home_cubit.dart';
import 'package:news_app/features/home/presantation/view_model/news_state.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const routeName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeCubit _homeCubit;
  @override
  void initState() {
   _homeCubit=HomeCubit(getNewsUseCase: getNewsUseCaseInjetable());
   _homeCubit.getNews();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: AppBar(
        backgroundColor: Color(0xff1877F2),
        title: Text('News App', style: Theme.of(context).textTheme.bodyLarge),
        centerTitle: true,
      ),
      body: BlocBuilder<HomeCubit,NewsState>(
        bloc: _homeCubit,
        builder: (context, state) {
          if(state is LoadingState){
            return Center(child: CircularProgressIndicator(),);
          }
          if(state is ScussessState){
            return ListView.builder(
          itemBuilder: (context, index) {
            return ImageItemWidget(
              image:state.newsList[index].urlToImage,
              title:state.newsList[index].title,
              
              onTap: () {
                Navigator.of(context).pushNamed(DetailsScreen.routeName,arguments:state.newsList[index] );
              },
            );
          },
          itemCount: 30,
        );
          }
          if(state is ErrorState){
            return Center(child: Text(state.errorMessage),);
          }
          return SizedBox.shrink();
        },
        
      ),
    );
  }
}

String dummyImage =
    'https://images.theconversation.com/files/651621/original/file-20250226-32-jxjhmy.jpg?ixlib=rb-4.1.0&rect=0%2C0%2C5991%2C3997&q=20&auto=format&w=320&fit=clip&dpr=2&usm=12&cs=strip';