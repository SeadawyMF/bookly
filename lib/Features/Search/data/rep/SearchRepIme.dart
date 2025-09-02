// filepath: e:\Progicrs_flutter\Bookly\lib\Features\Search\data\rep\SearchRepIme.dart
import 'package:Bookly/Features/Home/data/models/book_volume.dart';
import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/Features/Search/data/rep/SearchRep.dart';
import 'package:Bookly/core/ultis/errors/Failuer.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class SearchRepositoryImplementation implements SearchRepository {
  final Dio _dio;

  SearchRepositoryImplementation(this._dio);

  @override
  Future<Either<Failure, List<BookModel>>> fetchSearchBooks({
    required String query,
  }) async {
    try {
      String endpoint = 'https://www.googleapis.com/books/v1/volumes?q=$query';
      var response = await _dio.get(endpoint);

      List<BookModel> books = [];
      var items = response.data['items'] as List<dynamic>;

      for (var item in items) {
        books.add(BookModel.fromJson(item));
      }

      return right(books);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure("Failed to fetch books"));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
