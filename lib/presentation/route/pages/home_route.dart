
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:todo_sample/presentation/features/home/home_screen.dart';

import '../../features/form_details/form_details_binding.dart';
import '../../features/form_details/form_details_screen.dart';
import '../../features/home/home_screen_binding.dart';
import '../app_route.dart';

class HomeRoutes {
  HomeRoutes._();

  static final routes = [

    GetPage(
      name: AppRouteKeys.homeRoute,
      page: HomeScreen.new,
      binding: HomeBinding(),
      title: "Home Screen",
    ),

    GetPage(
      name: AppRouteKeys.formDetails,
      page: FormDetailScreen.new,
      binding: FormDetailsBinding(),
      title: "Form Details",
    ),

  ];
}