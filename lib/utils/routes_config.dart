import 'package:flutter/material.dart';
import 'package:named_routes_example/pages/page_one.dart';
import 'package:named_routes_example/pages/page_two.dart';
import 'package:named_routes_example/pages/page_three.dart';

enum RoutesNames { FIRST, SECOND, THIRD }

const String FIRST = '/first';
const String SECOND = '/second';
const String THIRD = '/third';

Map<String, Widget Function(BuildContext)> routes = {
  FIRST: (context) => const PageOne(),
  SECOND: (context) => const PageTwo(),
  THIRD: (context) => const PageThree(),
};