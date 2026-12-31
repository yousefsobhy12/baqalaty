import 'package:baqalaty/core/errors/failure.dart';
import 'package:fpdart/fpdart.dart';

/// Runs [action] and turns whatever it throws into a [Failure].
///
/// This is the only place in the app that catches. Data sources may throw;
/// everything above them speaks `Either`.
Future<Either<Failure, T>> guard<T>(Future<T> Function() action) async {
  try {
    return Right<Failure, T>(await action());
  } on Failure catch (failure) {
    return Left<Failure, T>(failure);
  } on Exception catch (error) {
    return Left<Failure, T>(UnexpectedFailure(error.toString()));
  }
}

/// Synchronous twin of [guard] for pure code paths.
Either<Failure, T> guardSync<T>(T Function() action) {
  try {
    return Right<Failure, T>(action());
  } on Failure catch (failure) {
    return Left<Failure, T>(failure);
  } on Exception catch (error) {
    return Left<Failure, T>(UnexpectedFailure(error.toString()));
  }
}
