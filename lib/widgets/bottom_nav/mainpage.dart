import 'package:flutter/material.dart';
import 'package:pawfect_app_dogcare/screens/chatbot/chatbot.dart';
import 'package:pawfect_app_dogcare/screens/community/community.dart';
import 'package:pawfect_app_dogcare/screens/home/home.dart';
import 'package:pawfect_app_dogcare/widgets/bottom_nav/bottomnav.dart';

class ScreenMainPage extends StatefulWidget {
  const ScreenMainPage({super.key});

  @override
  State<ScreenMainPage> createState() => _ScreenMainPageState();
}

class _ScreenMainPageState extends State<ScreenMainPage> {
  final _pages = [
   const ScreenHome(),
   const ScreenChatBot(),
         CreatePostScreen(),
               CommunityScreen(),

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: indexChangeNotifier,
        builder: (context, int index, _) {
          return _pages[index];
        },
      ),
      bottomNavigationBar:const BottomNavigationWidget(),
    );
  }
}
