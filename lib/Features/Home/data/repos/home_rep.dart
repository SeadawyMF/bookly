import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/core/ultis/errors/Failuer.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRep {
   Future<Either<Failure,List<BookModel>>> fetchFeaturedBooks();
   Future<Either<Failure,List<BookModel>>> fetchNewSetBooks();
   Future<Either<Failure,List<BookModel>>> fetchSimilarBooks(
       {required String category}
       );
}