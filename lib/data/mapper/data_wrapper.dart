


import '../exception/error_manager.dart';

/**
    /// [status]
    /// [data]
    /// [message]
    /// [errCode]
    /// [errSubStatusCode]
 */

enum Status{ init, loading, success, error }

class DataWrapper<T> {
  Status status;
  T? data;
  String message = "";
  int errCode = -1;

  DataWrapper.init(): status = Status.init;
  DataWrapper.loading({this.data}): status = Status.loading;
  DataWrapper.success(this.data): status = Status.success;
  DataWrapper.error({this.data, required this.message, this.errCode = ErrorManager.UNKNOWN_ERR_CODE,}): status = Status.error;

  @override
  String toString() => "Status: ${status.name} \n message: $message \n errorCode: $errCode \n data: $data";

}