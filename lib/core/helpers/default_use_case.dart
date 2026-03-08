import 'package:dartz/dartz.dart';
import 'package:weather_app/core/errors/failure.dart';

abstract class UseCase<type, Params> {
  Future<Either<Failure, type>> call([Params params]);
}

class NoParams {}
