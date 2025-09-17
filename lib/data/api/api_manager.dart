import 'dart:io';
import 'package:dio/dio.dart';
import 'package:todo_sample/core/extension_utils/ext_utils.dart';

import '../../core/logger/logger.dart';
import '../exception/error_manager.dart';
import 'api_config.dart';


class ApiManager {
  late Dio _dio;
  static ApiManager _instance = ApiManager._internal();

  final Duration dio_conn_time_out = const Duration(seconds: 120);
  final Duration dio_receive_time_out = const Duration(seconds: 120);
  final Duration dio_send_time_out = const Duration(seconds: 120);

  final EnvValues flavorConfig = EnvConfig.flavorValues;

  factory ApiManager() {
    return _instance;
  }

  ApiManager._internal() {
    _dio = initApiDio(flavorConfig.baseUrl);
    _dio.interceptors.add(HttpHandleInterceptor());
  }

  Dio initApiDio(String baseUrl) {
    return Dio(_createApiBaseOptionHeader());
  }

  BaseOptions _createApiBaseOptionHeader() {
   return BaseOptions(
        baseUrl: flavorConfig.baseUrl,
        receiveTimeout: dio_conn_time_out,
        connectTimeout: dio_receive_time_out,
        sendTimeout: dio_send_time_out,
        receiveDataWhenStatusError: true,
        responseType: ResponseType.json,
        contentType: "application/json",);
  }

  Future<dynamic> requestApi(
      {String? baseUrl,
      required MethodType method,
      required String endUrl,
      required Map<String, dynamic>? reqParams,
      Map<String, dynamic>? header,
      Map<String, dynamic>? queryParams,
      bool showDefaultError = false,
      List<int> customErrorCodeList = const [],
        List<int> customSuccessCodeList = const[]}) async {
    try {

      var response = await _dio.request(
        endUrl,
        data: reqParams,
        queryParameters: queryParams,
        options: Options(method: methods[method], headers: header),
      );

      if (response.statusCode == ErrorManager.successCode ||
          (customSuccessCodeList.isNotEmpty &&
              customSuccessCodeList.any((element) => element == response.statusCode))) {
        //LogUtils.d("${response.data}", tag: endUrl, logcatApilogs: true);
        LogUtils.d("requestApi: ${endUrl} success", tag: endUrl, logcatApilogs: true);
        return response.data;
      } else {
        final errMsg = response.statusMessage ?? ErrorManager.UNKOWN_ERR_MSG;
        final errCode = response.statusCode ?? ErrorManager.UNKNOWN_ERR_CODE;
        return ErrorManager.getError(
            message: errMsg,
            errorCode: errCode,
            showDefaultError: showDefaultError,
            customErrorCodeList: customErrorCodeList);
      }
    } catch (e) {
      LogUtils.d("requestApiOne: ${e.toString()}");
      if (e is DioException) {
        var errMsg = e.response?.statusMessage??ErrorManager.UNKOWN_ERR_MSG;
        var errCode = e.response?.statusCode ?? 0;
        LogUtils.d("requestApiOne22: errMsg:${errMsg} errCode:${errCode}");

        if(e.error is SocketException){
          errCode = ErrorManager.NO_INTERNET_ERR_CODE;
        }

        return ErrorManager.getError(
            message: errMsg,
            errorCode: errCode,
            showDefaultError: showDefaultError,
            customErrorCodeList: customErrorCodeList);
      } else {
        LogUtils.d("requestApiOne33: errMsg:${e.toString()}");
        return ErrorManager.getError(
            message: e.toString(),
            showDefaultError: showDefaultError,
            customErrorCodeList: customErrorCodeList);
      }
    }
  }

}

class HttpHandleInterceptor extends Interceptor {

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    LogUtils.d("RequestOptions....1");
    try{
      await InternetAddress.lookup('google.com', type: InternetAddressType.IPv4)

        .then((result) {

        if (result == null || result.isEmpty || result[0].rawAddress.isEmpty) {
          LogUtils.d(' not connected');
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.connectionError,
              error: SocketException("No Internet Connection"),
            ),
          );
        } else {
          handler.next(options);
        }
      });
    }catch(e){
      if(e is SocketException){
        LogUtils.d(' socketException : ${e.runtimeType}');
        return handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.connectionError,
            error: SocketException("No Internet Connection"),
          ),
        );
      }
      LogUtils.d(' not connected : ${e.runtimeType}');
    }

  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    handler.next(err);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    handler.next(response);
  }
}
