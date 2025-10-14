import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';


ValueNotifier<int> indexChangeNotifier = ValueNotifier(0);

class BottomNavigationWidget extends StatelessWidget {
  const BottomNavigationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: indexChangeNotifier,
      builder: (context, int newIndex, _) {
        return Container(
          height: 78,
          
          child: BottomNavigationBar(
            currentIndex: newIndex,
            onTap: (index) {
              indexChangeNotifier.value = index;
            },
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            //backgroundColor:const Color.fromARGB(255, 52, 50, 50),
                 //     backgroundColor:const Color.fromARGB(255, 160, 223, 138),
                    backgroundColor: const Color.fromARGB(255, 28, 163, 41), // Set background color to green

            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey,
            selectedIconTheme: const IconThemeData(
              color: Colors.white,
            ),
            unselectedIconTheme: const IconThemeData(
              color: Colors.grey,
            ),
            iconSize: 35,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.home_sharp,
                ),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.forum),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.add,
                ),
                label: "",
              ),
               BottomNavigationBarItem(
                icon: Icon(
                  Icons.groups,
                ),
                label: "",
              ),
            ],
          ),
        );
      },
    );
  }
}
