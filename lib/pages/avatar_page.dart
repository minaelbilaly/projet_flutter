import 'package:flutter/material.dart';

/// "Sara El Amrani" -> "SE" (première lettre des deux premiers mots)
String initiales(String nomComplet) {
  final mots =
      nomComplet.trim().split(RegExp(r'\s+')).where((m) => m.isNotEmpty);
  return mots.take(2).map((m) => m[0].toUpperCase()).join();
}

class AvatarPage extends StatelessWidget {
  const AvatarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final noms = [
      'Sara El Amrani',
      'Youssef Benali',
      'Imane Tazi',
      'Omar Alaoui',
      'Khadija Idrissi',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Partie 2 – CircleAvatar')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _Titre('1. Trois variantes'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                child: Text('AB'),
              ),
              CircleAvatar(
                radius: 40,
                backgroundImage:
                    const NetworkImage('https://i.pravatar.cc/150?img=12'),
                onBackgroundImageError: (_, __) {},
              ),
              const CircleAvatar(radius: 30, child: Icon(Icons.person)),
            ],
          ),
          const _Titre('2. Image locale (AssetImage)'),
          const Center(
            child: CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage('assets/images/profil.png'),
            ),
          ),
          const _Titre('3-4. Initiales + couleurs Colors.primaries'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(noms.length, (i) {
              return Tooltip(
                message: noms[i],
                child: CircleAvatar(
                  radius: 26,
                  backgroundColor:
                      Colors.primaries[(i * 3) % Colors.primaries.length],
                  foregroundColor: Colors.white,
                  child: Text(initiales(noms[i])),
                ),
              );
            }),
          ),
          const _Titre('5. Avatar avec bordure'),
          const Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage('assets/images/profil.png'),
              ),
            ),
          ),
          const _Titre('6. Bonus : badge « en ligne » (Stack + Positioned)'),
          Center(
            child: Stack(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/images/profil.png'),
                ),
                Positioned(
                  right: 2,
                  bottom: 2,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const _Titre('Affichage de secours (URL invalide + child)'),
          const Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey,
              // Le child reste visible si l'image ne se charge pas
              foregroundImage: NetworkImage('https://url-invalide.test/x.png'),
              child: Icon(Icons.person, size: 40, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _Titre extends StatelessWidget {
  final String texte;
  const _Titre(this.texte);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 12),
        child: Text(texte, style: const TextStyle(fontWeight: FontWeight.bold)),
      );
}
