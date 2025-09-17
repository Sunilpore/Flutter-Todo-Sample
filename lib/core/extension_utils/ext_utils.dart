import '../logger/logger.dart';


extension StringExt on String? {

  bool get isNullOrEmpty {
    var input = (this??"").trim();
    return ((input).isEmpty);
  }

  String get last4Chars {
    String input = (this??"").trim();
    int from = input.length - 4;
    return (from.isNegative) ? "" : input.substring(from);
  }

  bool equals(String? input, { bool ignoreCase = false}){
    return ignoreCase ? (toString().toLowerCase() == input?.toLowerCase()) : this == input;
  }

  String? withFallback(String? fallback) {
    return (this != null && this!.isNotEmpty) ? this! : fallback;
  }

}



extension ObjectUtils<T> on T {

  R? let<R>({required R Function(T data) it}) {
    if(this!=null) {
      return it(this);
    } else {
      LogUtils.d("ObjectUtils_notNull: Object is null");
    }
  }

}



extension MapUtils on Map<String, dynamic> {

  removeNullParams() {
    removeWhere((key, value) {
      var result = (value.toString() == "null" || value.toString() == null);
      LogUtils.d("removeNullParams: result:$result");
      return result;
    });
  }
}