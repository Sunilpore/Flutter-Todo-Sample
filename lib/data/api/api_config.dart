

enum MethodType { get, post }

Map<MethodType, String> methods = {
  MethodType.get: MethodType.get.name.toUpperCase(),
  MethodType.post: MethodType.post.name.toUpperCase()
};


const _base_url_prod = "https://prodjsonplaceholder.org//";
const _base_url_stage = "https://stagejsonplaceholder.org/";
const _BASE_URL_UAT = "https://jsonplaceholder.typicode.com/";

enum Env {

  prod(baseUrl: _base_url_prod),
  stage(baseUrl: _base_url_stage),
  uat(baseUrl: _BASE_URL_UAT);

  const Env({required this.baseUrl,});
  final String baseUrl;
}

class EnvValues {

  final String baseUrl;

  EnvValues({required this.baseUrl});
}

class EnvConfig {
  Env _flavor = Env.uat;
  String _name = Env.uat.toString();
  EnvValues _values = EnvValues(baseUrl: Env.uat.baseUrl);

  static final EnvConfig _instance = EnvConfig._internal();

  factory EnvConfig({
    required Env flavor,
    required EnvValues values}) {

    ///Assign values to variables
    _instance
      .._flavor = flavor
      .._name = flavor.name.toString()
      .._values = values;

    return _instance;
  }

  EnvConfig._internal();

  ///Define public access modifier getters
  static EnvConfig get instance { return _instance;}

  static bool isProduction() => _instance._flavor == Env.prod;

  static bool isStage() => _instance._flavor == Env.stage;

  static bool isUAT() => _instance._flavor == Env.uat;

  static Env get flavor => _instance._flavor;

  static String get flavorName => _instance._name;

  static EnvValues get flavorValues => _instance._values;

}


void setProjectEnvironment(Env flavor) {

  switch(flavor){

    case Env.prod:
      EnvConfig(flavor: Env.prod, values: EnvValues(baseUrl: Env.prod.baseUrl));
      break;
    case Env.stage:
      EnvConfig(flavor: Env.stage, values: EnvValues(baseUrl: Env.stage.baseUrl));
      break;
    case Env.uat:
      EnvConfig(flavor: Env.uat, values: EnvValues(baseUrl: Env.uat.baseUrl));
      break;

  }
}


