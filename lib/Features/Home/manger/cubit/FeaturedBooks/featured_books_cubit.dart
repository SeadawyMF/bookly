import 'package:Bookly/Features/Home/data/models/access_info.dart';
import 'package:Bookly/Features/Home/data/repos/home_rep.dart';
import 'package:bloc/bloc.dart';
import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:meta/meta.dart';
part 'featured_books_state.dart';

class FeaturedBooksCubit extends Cubit<FeaturedBooksState> {
  FeaturedBooksCubit(this.homeRep) : super(FeaturedBooksInitial());
  final HomeRep homeRep;

  Future<void> fetchFeaturedBooks() async {
    emit(FeaturedBooksLoading());
    var result = await homeRep.fetchFeaturedBooks();
    result.fold(
      (failure) {
        emit(FeaturedBooksFailure(failure.errMessage));
      },
      (books) {
        emit(FeaturedBooksSuccess(books));
      },
    );
  }
}
