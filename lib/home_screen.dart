import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gem Explorer'),
        backgroundColor: Colors.deepPurple,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;
          final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 1200;
          final isDesktop = constraints.maxWidth >= 1200;

          int crossAxisCount;
          double gemCardWidth;
          double gemCardHeight;

          if (isMobile) {
            crossAxisCount = 2;
            gemCardWidth = (constraints.maxWidth - 32) / 2;
            gemCardHeight = 220;
          } else if (isTablet) {
            crossAxisCount = 3;
            gemCardWidth = (constraints.maxWidth - 48) / 3;
            gemCardHeight = 240;
          } else {
            crossAxisCount = 4;
            gemCardWidth = (constraints.maxWidth - 64) / 4;
            gemCardHeight = 260;
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  child: Text(
                    'Explore the Wonders of Gems',
                    style: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 16.0,
                    crossAxisSpacing: 16.0,
                    children: [
                      _buildGemCard(
                        'Opal',
                        'assets/img/opal.png',
                        'The most valuable and sought-after gem. Opals are known for their mesmerizing play of color, where a single stone can display a kaleidoscope of hues that seem to dance and shift as the light hits them.',
                        gemCardWidth,
                        gemCardHeight,
                      ),
                      _buildGemCard(
                        'Ruby',
                        'assets/img/ruby.png',
                        'A vibrant red gemstone known for its beauty. Rubies are a variety of the mineral corundum, and their intense red color is caused by the presence of chromium. They are highly prized for their exceptional hardness, durability, and ability to retain their luster over time.',
                        gemCardWidth,
                        gemCardHeight,
                      ),
                      _buildGemCard(
                        'Emerald',
                        'assets/img/emerald.png',
                        'A stunning green gemstone with a rich history. Emeralds are a variety of the mineral beryl, and their rich, verdant color is typically caused by the presence of chromium and vanadium. They are known for their exceptional clarity and brilliance.',
                        gemCardWidth,
                        gemCardHeight,
                      ),
                      _buildGemCard(
                        'Sapphire',
                        'assets/img/sapphire.png',
                        'A captivating blue gemstone with a timeless appeal. Sapphires are a variety of the mineral corundum, and their striking blue color is typically caused by the presence of iron and titanium. They are known for their exceptional hardness, durability, and ability to retain their luster over time.',
                        gemCardWidth,
                        gemCardHeight,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGemCard(String title, String imagePath, String description, double width, double height) {
    return GestureDetector(
      onTap: () {
        // Navigate to gem details screen
      },
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8.0),
                  topRight: Radius.circular(8.0),
                ),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14.0,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}