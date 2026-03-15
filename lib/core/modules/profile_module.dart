import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:modulepractice1/core/modules/app_module.dart';
import 'package:modulepractice1/features/profile/edit_profile_screen.dart';
import 'package:modulepractice1/features/profile/profile_screen.dart';

class ProfileModule extends AppModule {
  @override
  // TODO: implement icon
  IconData get icon => Icons.person;

  @override
  // TODO: implement label
  String get label => "Profile";

  @override
  // TODO: implement route
  String get route => "/profile";

  @override
  // TODO: implement routes
  List<RouteBase> get routes => [
    GoRoute(
      path: route,
      builder: (context, state) => ProfileScreen(),
      routes: [
        GoRoute(path: "edit", builder: (context, state) => EditProfileScreen()),
      ],
    ),
  ];

  @override
  // TODO: implement slug
  String get slug => "profile";
}
