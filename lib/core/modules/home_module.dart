import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modulepractice1/core/modules/app_module.dart';
import 'package:modulepractice1/features/product/home_screen.dart';
import 'package:modulepractice1/features/product/product_detail_screen.dart';

class HomeModule extends AppModule {
  @override
  // TODO: implement icon
  IconData get icon => Icons.home;

  @override
  // TODO: implement label
  String get label => "Home";

  @override
  // TODO: implement route
  String get route => "/home";

  @override
  // TODO: implement routes
  List<RouteBase> get routes => [
    GoRoute(
      path: route,
      builder: (context, state) => HomeScreen(),
      routes: [
        GoRoute(
          path: 'product',
          builder: (context, state) => ProductDetailScreen(),
        ),
      ],
    ),
  ];

  @override
  // TODO: implement slug
  String get slug => "home";
}
