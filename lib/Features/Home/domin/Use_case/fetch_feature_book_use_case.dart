import 'package:Bookly/Features/Home/domin/entities/entities.dart';
import 'package:Bookly/Features/Home/domin/repo/HomeRep.dart';
import 'package:Bookly/core/ultis/errors/Failuer.dart';
import 'package:dartz/dartz.dart';

class FetchFeatureBookUseCase extends UseCase<List<BookEntity>, NoParams> {
  final HomeRep homeRep;

  FetchFeatureBookUseCase(this.homeRep);

  @override
  Future<Either<Failure, List<BookEntity>>> call([NoParams? params]) {
    //TODO: implement call
    //throw UnimplementedError();
    return homeRep.fetchFeaturedBooks();
  }
}

abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call([Params params]);
}

class NoParams {}
