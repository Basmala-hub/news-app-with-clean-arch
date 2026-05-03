import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home/data/models/result_model.dart';
import 'package:news_app/features/home/domain/entites/news_model_entity.dart';
import 'package:news_app/features/home/domain/use_case/get_news_use_case.dart';
import 'package:news_app/features/home/presantation/view_model/news_state.dart';

class HomeCubit extends Cubit<NewsState> {
  HomeCubit({this.getNewsUseCase}) : super(InitialState());

  final news = [];
  final GetNewsUseCase? getNewsUseCase;

  Future<void> getNews() async {
    emit(LoadingState());
    final result = await getNewsUseCase!.invoke();
    switch (result) {
      case Scuss<List<ArticlesEntity>>():
        emit(ScussessState(newsList: result.data));
      case Error<List<ArticlesEntity>>():
        emit(ErrorState(result.errorMessage));
    }
  }
}
