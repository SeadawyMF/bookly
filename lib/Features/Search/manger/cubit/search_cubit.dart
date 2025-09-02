import 'package:Bookly/Features/Home/data/models/book_volume.dart';
import 'package:Bookly/Features/Search/data/rep/SearchRep.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchRepository searchRepository;

  SearchCubit({required this.searchRepository}) : super(SearchInitial());

  Future<void> fetchSearchBooks({required String query}) async {
    emit(SearchLoading());

    var result = await searchRepository.fetchSearchBooks(query: query);

    result.fold(
      (failure) => emit(SearchFailure(failure.errMessage)),
      (books) => emit(SearchSuccess(books))
    );
  }
}
