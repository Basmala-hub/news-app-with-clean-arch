
import 'package:news_app/features/home/domain/entites/news_model_entity.dart';

abstract class NewsState {}
class InitialState extends NewsState {}
class LoadingState extends NewsState {}
class ScussessState extends NewsState {
  List<ArticlesEntity> newsList;
  ScussessState({required this.newsList});
}
class ErrorState extends NewsState {
  final String errorMessage;
  ErrorState(this.errorMessage);
}