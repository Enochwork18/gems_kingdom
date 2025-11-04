import 'package:flutter/material.dart';

class GemScreen extends StatefulWidget {
  const GemScreen({Key? key}) : super(key: key);

  @override
  _GemScreenState createState() => _GemScreenState();
}

class _GemScreenState extends State<GemScreen> {
  List<Gem> _gems = [
    Gem(
      id: 1,
      name: 'Ruby',
      color: 'Red',
      rarity: 'Rare',
      description: 'A beautiful red gemstone.',
      imageUrl: 'https://via.placeholder.com/150',
    ),
    Gem(
      id: 2,
      name: 'Emerald',
      color: 'Green',
      rarity: 'Uncommon',
      description: 'A stunning green gemstone.',
      imageUrl: 'https://via.placeholder.com/150',
    ),
    Gem(
      id: 3,
      name: 'Sapphire',
      color: 'Blue',
      rarity: 'Rare',
      description: 'A captivating blue gemstone.',
      imageUrl: 'https://via.placeholder.com/150',
    ),
    Gem(
      id: 4,
      name: 'Topaz',
      color: 'Yellow',
      rarity: 'Common',
      description: 'A charming yellow gemstone.',
      imageUrl: 'https://via.placeholder.com/150',
    ),
    Gem(
      id: 5,
      name: 'Amethyst',
      color: 'Purple',
      rarity: 'Uncommon',
      description: 'A mesmerizing purple gemstone.',
      imageUrl: 'https://via.placeholder.com/150',
    ),
  ];
  List<Gem> _filteredGems = [];
  TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredGems = _gems;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterGems() {
    final searchText = _searchController.text.toLowerCase();
    setState(() {
      _filteredGems = _gems.where((gem) {
        return gem.name.toLowerCase().contains(searchText) ||
            gem.color.toLowerCase().contains(searchText) ||
            gem.rarity.toLowerCase().contains(searchText);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gem Gallery'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => _filterGems(),
              decoration: const InputDecoration(
                hintText: 'Search by name, color, or rarity',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: OrientationBuilder(
              builder: (context, orientation) {
                final crossAxisCount = orientation == Orientation.portrait ? 2 : 3;
                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: _filteredGems.length,
                  itemBuilder: (context, index) {
                    final gem = _filteredGems[index];
                    return GemCard(gem: gem);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Gem {
  final int id;
  final String name;
  final String color;
  final String rarity;
  final String description;
  final String imageUrl;

  Gem({
    required this.id,
    required this.name,
    required this.color,
    required this.rarity,
    required this.description,
    required this.imageUrl,
  });
}

class GemCard extends StatelessWidget {
  final Gem gem;

  const GemCard({Key? key, required this.gem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.network(
              gem.imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gem.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  gem.color,
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  gem.rarity,
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  gem.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: GemScreen(),
  ));
}
