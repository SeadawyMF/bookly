import 'package:Bookly/Features/Home/data/models/access_info.dart';
import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/Features/Home/data/repos/home_rep.dart';
import 'package:bloc/bloc.dart';

import 'package:meta/meta.dart';

part 'news_book_state.dart';

class NewsBookCubit extends Cubit<NewsBookState> {
  NewsBookCubit(this.homeRep) : super(NewsBookInitial());
  final HomeRep homeRep;

  Future<void> fetchNewsBooks() async {
    emit(NewsBookLoading());
    var result = await homeRep.fetchNewSetBooks();
    result.fold(
          (failure) {
        emit(NewsBookFailure(failure.errMessage));
      },
          (books) {
        emit(NewsBookSuccess(books));
      },
    );
  }
}
