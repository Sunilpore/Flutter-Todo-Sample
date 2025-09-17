import 'dart:ui';

import 'package:flutter/material.dart';

class AppColor {
  static const colorPrimary = _AppColorContrast.primary;
  static const white = _AppColorContrast.white;

  //black
  static const black600 = _AppColorContrast.black600;

  //grey
  static const grey100 = _AppColorContrast.grey100;
  static const grey300 = _AppColorContrast.grey300;
  static const grey400 = _AppColorContrast.grey400;
  static const grey500 = _AppColorContrast.grey500;
  static const grey600 = _AppColorContrast.grey600;
  static const grey700 = _AppColorContrast.grey700;
  static const grey800 = _AppColorContrast.grey800;
  static const grey900 = _AppColorContrast.grey900;

  //blueGrey
  static const blueGrey50 = _AppColorContrast.blueGrey50;
  static const blueGrey100 = _AppColorContrast.blueGrey100;
  static const blueGrey200 = _AppColorContrast.blueGrey200;
  static const blueGrey800 = _AppColorContrast.blueGrey800;
  static const blueGrey900 = _AppColorContrast.blueGrey900;

  //Red
  static const red50 = _AppColorContrast.red50;
  static const red200 = _AppColorContrast.red200;
  static const red400 = _AppColorContrast.red400;
  static const red600 = _AppColorContrast.red600;
  static const red800 = _AppColorContrast.red800;

  ///Green
  static const green600 = _AppColorContrast.green600;
  static const green900 = _AppColorContrast.green900;

  ///Purple
  static const purplePrimary = _AppColorContrast.purplePrimary;

  static const defaultTextColor = Color(0xFF1F1C57);

}

class _AppColorContrast {
  static const transparent = Color(0x00000000);
  static const primary = Color(0xFF7574B5);

  static const white = Colors.white;

  ///Black
  static const black = Colors.black;
  static const black600 = Color(0xFF707070);
  static const black900 = Color(0xFF313131);

  static const grey100 = Color(0xffD3D3D3);
  static const grey300 = Color(0xFFDEDEDE);
  static const grey400 = Color(0xFFB1B1B2);
  static const grey450 = Color(0xffAFAFAF);
  static const grey500 = Color(0xFFA0A0A0);
  static const grey600 = Color(0xFF616161);
  static const grey700 = Color(0xFF55535A);
  static const grey800 = Color(0xFF424242);
  static const grey900 = Color(0xFF212121);

  static const blueGrey50 = Color(0x0000002E);
  static const blueGrey100 = Color(0xFFE1E2E8);
  static const blueGrey200 = Color(0xFFBEC2D0);
  static const blueGrey800 = Color(0xFF3A344E);
  static const blueGrey900 = Color(0xFF312D40);

  static const red50 = Color(0xFFFFEBEE);
  static const red100 = Color(0xFFFFCDD2);
  static const red200 = Color(0xFFEF9A9A);
  static const red400 = Color(0xFFEF5350);
  static const red600 = Color(0xFFE53935);
  static const red800 = Color(0xFFC62828);

  ///Purple
  static const purplePrimary = Color(0xFF673AB7);

  ///Green
  static const green600 = Color(0xFF43A047);
  static const green900 = Color(0xFF1B5E20);


}