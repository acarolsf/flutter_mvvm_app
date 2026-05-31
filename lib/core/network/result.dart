class Result<Success, Failure> {
  final Success? _success;
  final Failure? _failure;

  Result._({Success? success, Failure? failure})
      : _success = success,
        _failure = failure;
}
