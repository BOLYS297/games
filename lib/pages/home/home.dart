import 'package:flutter/material.dart';
import 'package:kesher_mobile/pages/home/widgets/category.dart';
import 'package:kesher_mobile/pages/home/widgets/header.dart';
import 'package:kesher_mobile/pages/home/widgets/search.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 72, 53, 241),
      body: SingleChildScrollView(
        child: Column(
          children: [HeaderSection(), SearchSection(), CategorySection()],
        ),
      ),

      bottomNavigationBar: NavigationBar(),
    );
  }
}

Widget NavigationBar() {
  return Container(
    child: Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            blurRadius: 10,
            spreadRadius: 5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: BottomNavigationBar(
          selectedItemColor: const Color.fromARGB(255, 65, 109, 231),
          selectedFontSize: 15,
          unselectedFontSize: 12,
          unselectedItemColor: const Color.fromARGB(255, 154, 161, 182),
          type: BottomNavigationBarType.fixed,
          items: [
            const BottomNavigationBarItem(
              label: 'Home',
              icon: Icon(Icons.home_rounded, size: 50),
            ),
            const BottomNavigationBarItem(
              label: 'Applications',
              icon: Icon(Icons.apps_rounded, size: 50),
            ),
            const BottomNavigationBarItem(
              label: 'Films',
              icon: Icon(Icons.movie),
            ),
            const BottomNavigationBarItem(
              label: 'Books',
              icon: Icon(Icons.book_online_rounded),
            ),
          ],
        ),
      ),
    ),
  );
}
