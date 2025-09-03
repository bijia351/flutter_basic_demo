/// A sealed class representing the result of an operation.
/// It can be either a [Success] or a [Failure].
sealed class Result<S, E extends Exception> {
  const Result();
}

/// Represents a successful result of an operation.
final class Success<S, E extends Exception> extends Result<S, E> {
  const Success(this.value);
  final S value;
}

/// Represents a failed result of an operation.
final class Failure<S, E extends Exception> extends Result<S, E> {
  const Failure(this.exception);
  final E exception;
}
