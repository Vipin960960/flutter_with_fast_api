
class ApiResponse<T> {
  final Status status;
  final T? data;
  final String? error;

  ApiResponse.loading() : status = Status.LOADING, data = null, error = null;
  ApiResponse.success(this.data) : status = Status.SUCCESS, error = null;
  ApiResponse.error(this.error) : status = Status.ERROR, data = null;

  bool get isLoading => status == Status.LOADING;
  bool get isSuccess => status == Status.SUCCESS;
  bool get isError => status == Status.ERROR;
}

enum Status { LOADING, SUCCESS, ERROR }
