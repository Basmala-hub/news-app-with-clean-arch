
import 'package:news_app/core/network/news_api.dart';
import 'package:news_app/features/home/data/models/news_model.dart';
import 'package:news_app/features/home/data/models/result_model.dart';
import 'package:news_app/features/home/domain/entites/news_model_entity.dart';

import 'package:news_app/features/home/domain/repo/data_source/home_data_source.dart';


class HomeDataSourceImp implements HomeDataSource{
  HomeDataSourceImp(this._api);
  final NewsApi _api;

  @override
  Future<ResultModel<NewsEntity>> getNews() async{
  final result =await _api.getNews();
  switch(result){
    case Scuss<NewsModelDto>():
    final newsDto=result.data;
    return Scuss<NewsEntity>(newsDto.toEntity());
    case Error<NewsModelDto>():
    return Error<NewsEntity>(result.errorMessage);
  }
  }
 
  

}