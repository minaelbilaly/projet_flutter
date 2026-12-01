import 'package:flutter/material.dart';

class CardPage extends StatelessWidget {
  const CardPage({super.key});

  static const List<Map<String, String>> cours = [
    {
      'titre': 'Développement Mobile',
      'desc': 'Flutter & Dart, Material 3',
      'image': 'https://picsum.photos/seed/mobile/400/150',
    },
    {
      'titre': 'Bases de données',
      'desc': 'SQL, modélisation et optimisation',
      'image': 'https://picsum.photos/seed/db/400/150',
    },
    {
      'titre': 'Réseaux',
      'desc': 'TCP/IP, routage et sécurité',
      'image': 'https://picsum.photos/seed/net/400/150',
    },
    {
      'titre': 'Génie logiciel',
      'desc': 'UML, Agile et tests',
      'image': 'https://picsum.photos/seed/gl/400/150',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Partie 3 – Card')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          const _Titre('1. Card / Card.filled / Card.outlined'),
          Card(
            elevation: 4,
            margin: const EdgeInsets.all(16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => debugPrint('Carte cliquée'),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Card (élévation 4)',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('Module de 2ACINFO – Flutter & Dart'),
                  ],
                ),
              ),
            ),
          ),
          const Card.filled(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Card.filled – fond teinté, sans ombre'),
            ),
          ),
          const Card.outlined(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Card.outlined – contour, sans ombre'),
            ),
          ),
          const _Titre('2-3. Carte « cours » avec image (clipBehavior)'),
          _CarteCours(cours: cours.first),
          const _Titre('4-5. Liste de cours (ListView.builder)'),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: cours.length,
            itemBuilder: (context, i) => _CarteCours(cours: cours[i]),
          ),
        ],
      ),
    );
  }
}

class _CarteCours extends StatelessWidget {
  final Map<String, String> cours;
  const _CarteCours({required this.cours});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias, // arrondit aussi les coins de l'image
      child: InkWell(
        // InkWell DANS la Card : l'effet d'ondulation suit la forme et le clip
        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(cours['titre']!)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              cours['image']!,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 150,
                color: Colors.grey.shade300,
                child: const Center(child: Icon(Icons.broken_image, size: 48)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Text(cours['titre']!,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Text(cours['desc']!),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(onPressed: () {}, child: const Text('Détails')),
                  const SizedBox(width: 8),
                  FilledButton(
                      onPressed: () {}, child: const Text("S'inscrire")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Titre extends StatelessWidget {
  final String texte;
  const _Titre(this.texte);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Text(texte, style: const TextStyle(fontWeight: FontWeight.bold)),
      );
}
