sealed class ResultModel<T> {
}
class Scuss < T > extends ResultModel<T> {
  final T data;
  Scuss(this.data);
}
class Error < T > extends ResultModel<T> {
  final String errorMessage;
  Error(this.errorMessage);
}