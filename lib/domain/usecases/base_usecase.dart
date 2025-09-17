import 'package:dartz/dartz.dart';
import '../../core/logger/logger.dart';
import '../../data/exception/base_error.dart';

mixin BaseUseCase <T,R> {

  Future<Either<BaseError,T>> build(R params);

  Future<Either<BaseError,K>> handleMapperData <T,K>( {required Future<Either<BaseError,T>> response, required K Function(T dataType) callback}){
    return response.then((dataValue) =>
        dataValue.fold(
                (l) => Left(l),
                (r) => Right(callback(r))),

        onError: (e) {
          LogUtils.d(e.toString(), tag: "BaseUC handleMapperData");
          UnknowError(message:e.toString());
        });
  }

}