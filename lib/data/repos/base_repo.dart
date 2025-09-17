
import 'package:dartz/dartz.dart';
import 'package:todo_sample/core/extension_utils/ext_utils.dart';
import '../exception/base_error.dart';

mixin BaseRepository {

  Either<BaseError, K> handleResponseCallback<T,K>({required dynamic inputType, required K Function(T successData) callback,
    bool Function(K resultParser)? onDbUpdate,
    String logTag = "handleResponseCallback"}) {

    if(inputType is BaseError){
      return Left(inputType);
    } else {
      onDbUpdate?.let(it: (it) => it(inputType));
      return Right(callback(inputType));
    }
  }

}