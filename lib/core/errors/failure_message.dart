import 'package:baqalaty/core/errors/failure.dart';
import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:flutter/widgets.dart';

/// Turns a [Failure] into a translated sentence.
///
/// No backend code, no English exception text and no stack trace ever reaches
/// a screen through this function.
String failureMessage(BuildContext context, Failure failure) {
  final l10n = context.l10n;
  return switch (failure) {
    NetworkFailure() => l10n.errorNetwork,
    ConfigurationFailure() => l10n.errorConfiguration,
    ValidationFailure() => l10n.errorUnexpected,
    NotFoundFailure() => l10n.pageNotFound,
    ServerFailure() => l10n.errorUnexpected,
    UnexpectedFailure() => l10n.errorUnexpected,
  };
}
