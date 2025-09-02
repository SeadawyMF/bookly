import 'package:Bookly/Features/Home/domin/entities/entities.dart';
import 'package:Bookly/core/ultis/errors/Failuer.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRep {
  Future<Either<Failure, List<BookEntity>>> fetchFeaturedBooks();

  Future<Either<Failure, List<BookEntity>>> fetchNewSetBooks();

  Future<Either<Failure, List<BookEntity>>> fetchSimilarBooks({
    required String category,
  });
}
