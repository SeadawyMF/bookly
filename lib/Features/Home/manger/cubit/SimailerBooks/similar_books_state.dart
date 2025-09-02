part of 'similar_books_cubit.dart';

@immutable
sealed class SimilarBooksState {}

final class SimilarBooksInitial extends SimilarBooksState {}

class SimilarBookInitial extends SimilarBooksState {}

class SimilarBookLoading extends SimilarBooksState {}

class SimilarBookSuccess extends SimilarBooksState {
  final List<BookModel> books;
  SimilarBookSuccess(this.books);
}

class SimilarBookFailure extends SimilarBooksState {
  final String errMessage;
  SimilarBookFailure(this.errMessage);
}
