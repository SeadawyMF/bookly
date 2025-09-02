import 'package:Bookly/Features/Home/data/models/book_volume.dart';
import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/ultis/errors/Failuer.dart';

abstract class SearchRepository {
  Future<Either<Failure, List<BookModel>>> fetchSearchBooks({
    required String query,
  });
}
