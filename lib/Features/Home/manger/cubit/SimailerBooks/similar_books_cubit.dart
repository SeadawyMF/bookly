import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/Features/Home/data/repos/home_rep.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'similar_books_state.dart';

class SimilarBooksCubit extends Cubit<SimilarBooksState> {
  SimilarBooksCubit(this.homeRep) : super(SimilarBooksInitial());

  final HomeRep homeRep;

  Future<void> fetchSimilarBooks({required String category}) async {
    emit(SimilarBookLoading());
    var result = await homeRep.fetchSimilarBooks(
      category: category,
    );
    result.fold(
      (failure) {
        emit(SimilarBookFailure(failure.errMessage));
      },
      (books) {
        emit(SimilarBookSuccess(books));
      },
    );
  }
}
