import 'package:flutter/material.dart';
import 'package:named_routes_example/pages/page_one.dart';
import 'package:named_routes_example/pages/page_three.dart';
import 'package:named_routes_example/pages/page_two.dart';

enum RouteNames {
  FIRST,
  SECOND,
  THIRD,
}

Map<String, Widget Function(BuildContext)> _routes = {
  RouteNames.FIRST.name: (context) => const PageOne(),
  RouteNames.SECOND.name: (context) => const PageTwo(),
  RouteNames.THIRD.name: (context) => const PageThree(),
};

Map<String, Widget Function(BuildContext)> get routes => _routes;