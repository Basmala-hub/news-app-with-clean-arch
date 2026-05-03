
import 'package:news_app/features/home/data/repo/repository/home_repo_imp.dart';
import 'package:news_app/features/home/domain/entites/news_model_entity.dart';
import 'package:news_app/features/home/data/models/result_model.dart';
import 'package:news_app/features/home/domain/repo/data_source/home_data_source.dart';

abstract interface class HomeRepo{
  Future<ResultModel<List<ArticlesEntity>>> getNews();
}

HomeRepo homeRepoInjectable()=>HomeRepoImp(homeDataSourceInjectable());