/// A generic result wrapper for success/failure patterns.
/// Used throughout the app to avoid try-catch in UI layers.
sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

final class Failure<T> extends Result<T> {
  final String message;
  final Object? error;
  final int? statusCode;
  const Failure(this.message, {this.error, this.statusCode});
}
