import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modulepractice1/core/modules/app_module.dart';
import 'package:modulepractice1/features/chat/chat_room_screen.dart';
import 'package:modulepractice1/features/chat/chat_screen.dart';

class ChatModule extends AppModule {
  @override
  // TODO: implement icon
  IconData get icon => Icons.chat;

  @override
  // TODO: implement label
  String get label => "Chat";

  @override
  // TODO: implement route
  String get route => "/chat";

  @override
  // TODO: implement routes
  List<RouteBase> get routes => [
    GoRoute(
      path: route,
      builder: (context, state) => ChatScreen(),
      routes: [
        GoRoute(path: "room", builder: (context, state) => ChatRoomScreen()),
      ],
    ),
  ];

  @override
  // TODO: implement slug
  String get slug => "chat";
}
