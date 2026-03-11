class Result<T> {
  final ResultStatus status;
  final String message;
  final T? data;

  bool get isSuccess => status == ResultStatus.success;

  bool get isPending => status == ResultStatus.pending;

  Result({required this.status, required this.message, this.data});

  factory Result.success(String message, T? data) {
    return Result<T>(status: ResultStatus.success, message: message, data: data);
  }

  factory Result.error(String message, T? data) {
    return Result<T>(status: ResultStatus.error, message: message, data: data);
  }

  factory Result.pending(String message, T? data) {
    return Result<T>(status: ResultStatus.pending, message: message, data: data);
  }
}

enum ResultStatus { success, pending, error }
