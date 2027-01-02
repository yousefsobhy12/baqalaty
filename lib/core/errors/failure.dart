// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

/// Every error the UI can show is one of these.
///
/// Repositories return `Either<Failure, T>` and never throw towards the UI;
/// `guard` is the single place that converts a thrown error into a Failure.
/// Raw backend messages never reach a screen.
sealed class Failure {
  const Failure([this.debugMessage]);

  /// For logs only. Never rendered.
  final String? debugMessage;
}

/// Anything unexpected that is not worth its own type.
final class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.debugMessage]);
}

/// The device could not reach the server.
final class NetworkFailure extends Failure {
  const NetworkFailure([super.debugMessage]);
}

/// The app was started without its required configuration (dart-defines).
final class ConfigurationFailure extends Failure {
  const ConfigurationFailure([super.debugMessage]);
}

/// The server rejected the request with a known reason.
final class ServerFailure extends Failure {
  const ServerFailure([super.debugMessage]);
}

/// A field the user filled does not satisfy the rule.
final class ValidationFailure extends Failure {
  const ValidationFailure(this.field, [super.debugMessage]);

  final String field;
}

/// The thing being read no longer exists.
final class NotFoundFailure extends Failure {
  const NotFoundFailure([super.debugMessage]);
}
