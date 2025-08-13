import 'package:dartz/dartz.dart';

sealed class Result<T, E extends Exception> {
  const Result();

  bool get isSuccess => this is Success<T, E>;
  bool get isFailure => this is Failure<T, E>;

  T? get data => this is Success<T, E> ? (this as Success<T, E>).value : null;
  E? get error => this is Failure<T, E> ? (this as Failure<T, E>).error : null;

  Either<E, T> toEither() {
    return this is Success<T, E>
        ? Right((this as Success<T, E>).value)
        : Left((this as Failure<T, E>).error);
  }

  static Result<T, E> fromEither<T, E extends Exception>(Either<E, T> either) {
    return either.fold(
          (error) => Failure<T, E>(error),
          (value) => Success<T, E>(value),
    );
  }
}

class Success<T, E extends Exception> extends Result<T, E> {
  final T value;
  const Success(this.value);
}

class Failure<T, E extends Exception> extends Result<T, E> {
  @override
  final E error;
  const Failure(this.error);
}
