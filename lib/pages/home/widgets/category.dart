import 'package:flutter/material.dart';
import 'package:kesher_mobile/pages/home/widgets/newest.dart';
import 'package:kesher_mobile/pages/home/widgets/popular.dart';

class CategorySection extends StatelessWidget {
  CategorySection({super.key});

  final categories = [
    {
      'icon': Icons.track_changes_outlined,
      'color': const Color.fromARGB(255, 255, 165, 0),
      'title': 'Arcade',
    },
    {
      'icon': Icons.sports_motorsports_outlined,
      'color': const Color.fromARGB(255, 128, 0, 128),
      'title': 'Racing',
    },
    {
      'icon': Icons.casino_outlined,
      'color': const Color.fromARGB(255, 0, 0, 255),
      'title': 'Strategy',
    },
    {
      'icon': Icons.sports_esports_outlined,
      'color': const Color.fromARGB(255, 0, 255, 0),
      'title': 'More',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
          bottomLeft: Radius.elliptical(30, 30),
          bottomRight: Radius.elliptical(30, 30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 120,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => Column(
                children: [
                  const SizedBox(height: 25),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: categories[index]['color'] as Color,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      categories[index]['icon'] as IconData,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    categories[index]['title'] as String,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              separatorBuilder: ((context, index) => const SizedBox(width: 30)),
              itemCount: categories.length,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: const Text(
              'Popular Games',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 175, child: PopularGame()),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: const Text(
              'Newest Games',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          NewestGame(),
        ],
      ),
    );
  }
}
