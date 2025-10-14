// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:pawfect_app_dogcare/screens/chatbot/chatbot.dart';
// import 'package:pawfect_app_dogcare/screens/community/community.dart';
// import 'package:pawfect_app_dogcare/screens/home/home.dart';
// import 'package:pawfect_app_dogcare/screens/vacines/vaccines.dart';
// import 'package:pawfect_app_dogcare/utils/colors.dart';

// class BottomNavigationWidget extends StatefulWidget {
//   const BottomNavigationWidget({super.key});

//   @override
//   _BottomNavigationWidgetState createState() => _BottomNavigationWidgetState();
// }

// class _BottomNavigationWidgetState extends State<BottomNavigationWidget>
//     with SingleTickerProviderStateMixin {
//   late int currentPage;
//   late TabController tabController;

//   @override
//   void initState() {
//     currentPage = 0;
//     tabController = TabController(length: 4, vsync: this);
//     super.initState();
//   }

//   void changePage(int newPage) {
//     setState(() {
//       currentPage = newPage;
//       tabController.index = newPage;
//     });
//   }

//   @override
//   void dispose() {
//     tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.primaryColor,
//       body: Stack(
//         children: [
//           TabBarView(
//             controller: tabController,
//             dragStartBehavior: DragStartBehavior.down,
//             physics: const BouncingScrollPhysics(),
//             children: [
//               const ScreenHome(),
//               const ScreenChatBot(),
//               CreatePostScreen(),
//               CommunityScreen(),
//             ],
//           ),
//           Positioned(
//             bottom: 0, // Fixed at the bottom
//             left: 0,
//             right: 0,
//             child: Container(
//               height: 70, // Height of the navigation bar
//               decoration: BoxDecoration(
//                 color: AppColors.kWhite, // Background color of the box
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   topRight: Radius.circular(20),
//                 ),
//               ),
//               child: BottomNavigationBar(
//                 currentIndex: currentPage,
//                 onTap: (index) {
//                   changePage(index);
//                 },
//                 items: [
//                   BottomNavigationBarItem(
//                     icon: Icon(Icons.home_sharp),
//                     label: '',
//                   ),
//                   BottomNavigationBarItem(
//                     icon: Icon(Icons.forum),
//                     label: '',
//                   ),
//                   BottomNavigationBarItem(
//                     icon: Icon(Icons.forum),
//                     label: '',
//                   ),
//                   BottomNavigationBarItem(
//                     icon: Icon(Icons.groups),
//                     label: '',
//                   ),
//                 ],
//                 backgroundColor: const Color.fromARGB(255, 123, 187, 91), // Set background to white
//                 selectedItemColor: AppColors.kWhite,
//                 unselectedItemColor: AppColors.kgrey,
//                 type: BottomNavigationBarType.fixed, // Use fixed type for multiple items
//                 showSelectedLabels: false, // Hide labels if needed
//                 showUnselectedLabels: false, // Hide labels if needed
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }