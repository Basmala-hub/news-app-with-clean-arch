import 'package:news_app/features/home/data/models/result_model.dart';
import 'package:news_app/features/home/domain/entites/news_model_entity.dart';
import 'package:news_app/features/home/domain/repo/repositry/home_repo.dart';

class GetNewsUseCase {
  final HomeRepo _repo;

  GetNewsUseCase(this._repo);
  Future<ResultModel<List<ArticlesEntity>>> invoke() => _repo.getNews();
  Future<ResultModel<List<ArticlesEntity>>> _removeNullImage() async {
    final result = await _repo.getNews();
    switch (result) {
      case Scuss<List<ArticlesEntity>>():
        final list = result.data;
        list.removeWhere((e) => e.urlToImage.isEmpty);
        return Scuss<List<ArticlesEntity>>(list);
      case Error<List<ArticlesEntity>>():
        return Error<List<ArticlesEntity>>(result.errorMessage);
    }
  }
}

GetNewsUseCase getNewsUseCaseInjetable() =>
    GetNewsUseCase(homeRepoInjectable());
