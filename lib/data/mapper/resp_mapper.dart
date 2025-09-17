
import 'package:dartz/dartz.dart';
import '../../core/logger/logger.dart';
import '../exception/base_error.dart';



extension ApiUtils<T> on Future<Either<BaseError, T>> {
  onResponse(
      {required Function(T) success, required Function(BaseError) error}) {
    then(
            (result) => {
          result.fold((errorCallback) => error(errorCallback),
                  (resultCallback) => success(resultCallback))
        }, onError: (e) {
      // throw e;
      LogUtils.d(e.toString(), tag: "ApiUtils onError");
    }).catchError((e, stackTrace) {
      // throw e;

      LogUtils.d(e.toString(), tag: "ApiUtils onResponse");
      error(UnknowError(message: e.toString()));
    });
  }
}