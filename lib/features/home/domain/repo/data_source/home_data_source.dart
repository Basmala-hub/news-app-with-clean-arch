
import 'package:news_app/core/network/news_api.dart';
import 'package:news_app/features/home/data/repo/data_source/home_data_source_imp.dart';
import 'package:news_app/features/home/domain/entites/news_model_entity.dart';
import 'package:news_app/features/home/data/models/result_model.dart';

abstract interface class HomeDataSource{
  Future<ResultModel<NewsEntity>> getNews();
}
HomeDataSource homeDataSourceInjectable()=>HomeDataSourceImp(NewsApi());