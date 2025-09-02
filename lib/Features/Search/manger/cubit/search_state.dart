part of 'search_cubit.dart';

@immutable
sealed class SearchState {}

final class SearchInitial extends SearchState {}

final class SearchSuccess extends SearchState {
  final List<BookVolume> books;
  SearchSuccess(this.books);
}

final class SearchFailure extends SearchState {
  final String errMessage;
  SearchFailure(this.errMessage);
}
class SearchLoading extends SearchState {}
