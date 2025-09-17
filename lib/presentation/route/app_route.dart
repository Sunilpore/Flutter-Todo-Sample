

import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:todo_sample/presentation/route/pages/home_route.dart';

class AppRoutes {
  AppRoutes._();

  static final routes = <GetPage<dynamic>>[
    ...HomeRoutes.routes,
  ];
}




class AppRouteKeys {
  static const initialRoute = '/';

  ///Home Route Module
  static const homeRoute = '/home';
  static const formDetails = '/formDetails';

}



abstract class RouteArgKeys {

  static const String id = "id";
  static const String isNewTodo = "newTodo";
  static const String todoMdl = "todoMdl";
}