import 'base_error.dart';


abstract class ErrorManager {

  static const successCode = 200;
  static const successAcceptedCode = 202;

  static const BAD_REQ_ERR_CODE = 400;
  static const AUTH_ERR_CODE = 401;
  static const PAYMENT_REQUIRED_ERR_CODE = 402;
  static const FORBIDDEN_ERR_CODE = 403;
  static const RESP_NOT_FOUND_ERR_CODE = 404;
  static const REQ_TIMEOUT_ERR_CODE = 404;
  static const SERVER_CONFLICT_ERR_CODE = 409;

  static const INTERNAL_SERVER_ERR_CODE = 500;
  static const BAD_GATEWAY_ERR_CODE = 502;
  static const SERVICE_UNAVAILABLE_ERR_CODE = 503;
  static const GATEWAY_TIMEOUT_ERR_CODE = 504;

  static const UNKNOWN_ERR_CODE = -1;
  static const AZURE_CUSTOM_HEAD_ERR_CODE = -2;

  static const  ERROR_CODE_102 = 102;
  static const  ERROR_CODE_103 = 103;
  static const  ERROR_CODE_104 = 104;
  static const  ERROR_CODE_105 = 105;
  static const  ERROR_CODE_106 = 106;
  static const  ERROR_CODE_107 = 107;
  static const  ERROR_CODE_108 = 108;

  static const NO_INTERNET_ERR_CODE = 10050;

  static const BAD_REQ_ERR_MSG = "BAD Request";
  static const AUTH_ERR_MSG = "Unauthorized Request";
  static const FORBIDDEN_ERR_MSG = "Forbidden Error";
  static const RESP_NOT_FOUND_ERR_MSG = "Response Not Found Error";
  static const REQ_TIMEOUT_ERR_MSG = "Request Time Out Error";
  static const SERVER_CONFLICT_ERR_MSG = "Server Conflict Error";

  static const INTERNAL_SERVER_ERR_MSG = "Internal Server Error";
  static const BAD_GATEWAY_ERR_MSG = "Service Unavailable Error";
  static const SERVICE_UNAVAILABLE_ERR_MSG = "Service Unavailable Error";
  static const GATEWAY_TIMEOUT_ERR_MSG = "Gateway Timeout Error";

  static const UNKOWN_ERR_MSG = "Something went wrong, please try again";
  static const AZURE_CUSTOM_HEAD_ERR_MSG = "Api fail, please try again";
  static const API_BODY_NULL_ERR_MSG = "Api fail, Body is null";
  static const API_HEAD_ERR_MSG = "Api fail, Head is null";

  static const  NO_INTERNET_ERR_MSG = "No internet connection";

  ///List of Api status code for faceMatch retry and bypass
  static const FACEMATCH_RETRY_API_STATUS_CODE_LIST = [INTERNAL_SERVER_ERR_CODE,SERVICE_UNAVAILABLE_ERR_CODE,GATEWAY_TIMEOUT_ERR_CODE];
  static const FACEMATCH_API_SUB_STATUS_CODE_LIST = [BAD_REQ_ERR_CODE,PAYMENT_REQUIRED_ERR_CODE,ERROR_CODE_102,ERROR_CODE_103,ERROR_CODE_104,ERROR_CODE_105,ERROR_CODE_106,ERROR_CODE_107,ERROR_CODE_108];





  static BaseError getError({required String? message, List<int> customErrorCodeList = const [], int errorCode = UNKNOWN_ERR_CODE, bool showDefaultError = false}) {

    /*bool Function(bool showCustomError, int errorCode, List<int> customErrorCodeList) isCustomErrorExist = (bool showCustomError, int errorCode, List<int> customErrorCodeList) {
      return showCustomError || customErrorCodeList.contains(errorCode);
    };*/

    var errMsg = message??"";

    _getCustomErrorType<T extends BaseError>(bool showDefaultError, String errMsg, List<int> customErrorCodeList, T errObj) {
      if(!showDefaultError && !customErrorCodeList.contains(errObj.code)){
        errObj.message = errMsg;
      }
      return errObj;
    }

    var errorClass = BaseError(code: errorCode, message: errMsg);
     switch (errorCode) {
        case BAD_REQ_ERR_CODE :
           errorClass =  BadRequestError();
           break;
        case AUTH_ERR_CODE:
          errorClass = AuthenticationError();
          break;
        case FORBIDDEN_ERR_CODE:
          errorClass = ForbiddenError();
          break;
        case RESP_NOT_FOUND_ERR_CODE:
          errorClass = UserNotFoundError();
          break;
        case REQ_TIMEOUT_ERR_CODE:
          errorClass = RequestTimeOutError();
          break;
        case SERVER_CONFLICT_ERR_CODE:
          errorClass = ServerConflictError();
          break;
       case INTERNAL_SERVER_ERR_CODE:
          errorClass = InternalServerError();
          break;
       case BAD_GATEWAY_ERR_CODE:
          errorClass = BadGatewayError();
          break;
       case SERVICE_UNAVAILABLE_ERR_CODE:
          errorClass = ServiceUnavailableError();
          break;
       case GATEWAY_TIMEOUT_ERR_CODE:
         errorClass = GatewayTimeoutError();
         break;
       case NO_INTERNET_ERR_CODE:
         errorClass = SocketError();
         showDefaultError = true;
         break;
      default :
        errorClass = UnknowError();
        break;
    }

    ///Assign Error code here
    errorClass
    ..code = errorCode;

    return  _getCustomErrorType(showDefaultError,errMsg, customErrorCodeList, errorClass);
  }

}