
import 'package:news_app/features/home/domain/entites/news_model_entity.dart';
import 'package:news_app/features/home/domain/repo/data_source/home_data_source.dart';
import 'package:news_app/features/home/domain/repo/repositry/home_repo.dart';
import 'package:news_app/features/home/data/models/result_model.dart';

class HomeRepoImp implements HomeRepo {
  HomeDataSource homeDataSource;
  HomeRepoImp(this.homeDataSource);

  @override
  Future<ResultModel<List<ArticlesEntity>>> getNews() async{
    final result= await homeDataSource.getNews();
switch(result){
  case Scuss<NewsEntity>():
   final newsEntity=result.data;
   final listEntity=newsEntity.articles;
   return Scuss<List<ArticlesEntity>>(listEntity);
  case Error<NewsEntity>():
    return Error<List<ArticlesEntity>>(result.errorMessage);
}   }
 
 
}
HomeRepo homeRepoInjectable()=>HomeRepoImp(homeDataSourceInjectable());