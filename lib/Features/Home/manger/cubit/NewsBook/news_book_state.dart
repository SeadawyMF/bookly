part of 'news_book_cubit.dart';

@immutable
sealed class NewsBookState {}

class NewsBookInitial extends NewsBookState {}

class NewsBookLoading extends NewsBookState {}

class NewsBookSuccess extends NewsBookState {
  final List<BookModel> books;
  NewsBookSuccess(this.books);
}

class NewsBookFailure extends NewsBookState {
  final String errMessage;
  NewsBookFailure(this.errMessage);
}
