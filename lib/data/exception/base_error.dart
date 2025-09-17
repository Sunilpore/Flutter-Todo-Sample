import 'error_manager.dart';

class BaseError implements Exception {

  int code;
  String message;
  dynamic data;
  BaseError({ required this.code, this.message = "", this.data});

  BaseError get getErrorType => this;
}


class BadRequestError extends BaseError {
  BadRequestError({code = ErrorManager.BAD_GATEWAY_ERR_CODE,
    message = ErrorManager.BAD_REQ_ERR_MSG}) : super(code:code, message: message);
}

class AuthenticationError extends BaseError {
  AuthenticationError({code = ErrorManager.AUTH_ERR_CODE,
    message = ErrorManager.AUTH_ERR_MSG}) : super(code:code, message: message);
}

class ForbiddenError extends BaseError {
  ForbiddenError({code = ErrorManager.FORBIDDEN_ERR_CODE,
    message = ErrorManager.FORBIDDEN_ERR_MSG}) : super(code:code, message: message);
}

class UserNotFoundError extends BaseError {
  UserNotFoundError({code = ErrorManager.RESP_NOT_FOUND_ERR_CODE,
    message = ErrorManager.RESP_NOT_FOUND_ERR_MSG}) : super(code:code, message: message);
}

class RequestTimeOutError extends BaseError {
  RequestTimeOutError({code = ErrorManager.REQ_TIMEOUT_ERR_CODE,
    message= ErrorManager.REQ_TIMEOUT_ERR_MSG}) : super(code:code, message: message);
}

class ServerConflictError extends BaseError {
  ServerConflictError({code = ErrorManager.SERVER_CONFLICT_ERR_CODE,
    message = ErrorManager.SERVER_CONFLICT_ERR_MSG}) : super(code:code, message: message);
}

class InternalServerError extends BaseError {
  InternalServerError({code = ErrorManager.INTERNAL_SERVER_ERR_CODE,
    message =  ErrorManager.INTERNAL_SERVER_ERR_MSG}) : super(code:code, message: message);
}

class BadGatewayError extends BaseError {
  BadGatewayError({code = ErrorManager.BAD_GATEWAY_ERR_CODE,
    message = ErrorManager.BAD_GATEWAY_ERR_MSG}) : super(code:code, message: message);
}

class ServiceUnavailableError extends BaseError {
  ServiceUnavailableError({code = ErrorManager.SERVICE_UNAVAILABLE_ERR_CODE,
    message = ErrorManager.SERVICE_UNAVAILABLE_ERR_MSG}) : super(code:code, message: message);
}

class GatewayTimeoutError extends BaseError {
  GatewayTimeoutError({code = ErrorManager.GATEWAY_TIMEOUT_ERR_CODE,
    message = ErrorManager.GATEWAY_TIMEOUT_ERR_MSG}) : super(code:code, message: message);
}

class UnknowError extends BaseError {
  UnknowError({code = ErrorManager.UNKNOWN_ERR_CODE,
    message = ErrorManager.UNKOWN_ERR_MSG}) : super(code:code, message: message);
}


class DBError extends BaseError {
  DBError({code = ErrorManager.UNKNOWN_ERR_CODE,
    message = ErrorManager.UNKOWN_ERR_MSG}) : super(code:code, message: message);
}

class SocketError extends BaseError {

  SocketError({code = ErrorManager.NO_INTERNET_ERR_CODE,
    message = ErrorManager.NO_INTERNET_ERR_MSG,
    errData = ""}) : super(code:code, message: message, data: errData);
}















