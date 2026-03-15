import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

abstract class AppModule {
  String get slug;
  String get route;
  IconData get icon;
  String get label;

  List<RouteBase> get routes;
}
