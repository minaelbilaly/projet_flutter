import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class IconPage extends StatelessWidget {
  const IconPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 8 services d'une application universitaire
    final services = <Map<String, Object>>[
      {'icon': Icons.calendar_month, 'label': 'Emploi du temps'},
      {'icon': Icons.grade, 'label': 'Notes'},
      {'icon': Icons.local_library, 'label': 'Bibliothèque'},
      {'icon': Icons.mail, 'label': 'Messagerie'},
      {'icon': Icons.restaurant, 'label': 'Cafétéria'},
      {'icon': Icons.payments, 'label': 'Scolarité'},
      {'icon': Icons.event, 'label': 'Événements'},
      {'icon': Icons.support_agent, 'label': 'Support'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Partie 1 – Icon')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('1. Trois icônes (24, 40, 64)',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.home, size: 24, color: Colors.indigo),
              Icon(Icons.favorite,
                  size: 40, color: Colors.red, semanticLabel: 'Favori'),
              Icon(Icons.school, size: 64, color: Colors.green),
            ],
          ),
          const Divider(height: 32),
          const Text('2. Services universitaires (avec semanticLabel)',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            children: services.map((s) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    s['icon'] as IconData,
                    size: 36,
                    color: Theme.of(context).colorScheme.primary,
                    semanticLabel: s['label'] as String,
                  ),
                  const SizedBox(height: 6),
                  Text(s['label'] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 12)),
                ],
              );
            }).toList(),
          ),
          const Divider(height: 32),
          const Text('3. Icônes Cupertino',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(CupertinoIcons.heart_fill, size: 40, color: Colors.pink),
              Icon(CupertinoIcons.person_2, size: 40),
              Icon(CupertinoIcons.settings, size: 40),
            ],
          ),
          const Divider(height: 32),
          const Text('4. Icône cliquable (IconButton)',
              style: TextStyle(fontWeight: FontWeight.bold)),
          Center(
            child: IconButton(
              iconSize: 48,
              color: Colors.orange,
              tooltip: 'Cliquez-moi',
              icon: const Icon(Icons.touch_app),
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Icône cliquée')),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
