import 'package:flutter/material.dart';

import '../models/etudiant.dart';

class ContactsPage extends StatefulWidget {
  const ContactsPage({super.key});

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  final List<Etudiant> etudiants = [
    Etudiant(prenom: 'Sara', nom: 'El Amrani', email: 'sara.elamrani@mundiapolis.ma',
        telephone: '+212 6 11 22 33 44', photoUrl: 'https://i.pravatar.cc/150?img=47'),
    Etudiant(prenom: 'Youssef', nom: 'Benali', email: 'youssef.benali@mundiapolis.ma',
        telephone: '+212 6 22 33 44 55', photoUrl: 'https://i.pravatar.cc/150?img=12'),
    Etudiant(prenom: 'Imane', nom: 'Tazi', email: 'imane.tazi@mundiapolis.ma',
        telephone: '+212 6 33 44 55 66'),
    Etudiant(prenom: 'Omar', nom: 'Alaoui', email: 'omar.alaoui@mundiapolis.ma',
        telephone: '+212 6 44 55 66 77', photoUrl: 'https://i.pravatar.cc/150?img=15'),
    Etudiant(prenom: 'Khadija', nom: 'Idrissi', email: 'khadija.idrissi@mundiapolis.ma',
        telephone: '+212 6 55 66 77 88'),
    Etudiant(prenom: 'Mehdi', nom: 'Chraibi', email: 'mehdi.chraibi@mundiapolis.ma',
        telephone: '+212 6 66 77 88 99'),
    Etudiant(prenom: 'Salma', nom: 'Bennani', email: 'salma.bennani@mundiapolis.ma',
        telephone: '+212 6 77 88 99 00', photoUrl: 'https://i.pravatar.cc/150?img=32'),
    Etudiant(prenom: 'Anas', nom: 'Berrada', email: 'anas.berrada@mundiapolis.ma',
        telephone: '+212 6 88 99 00 11'),
  ];

  String recherche = '';

  Widget _avatar(Etudiant e, {double radius = 20}) {
    final index = e.nom.hashCode.abs() % Colors.primaries.length;
    if (e.photoUrl != null && e.photoUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: Colors.primaries[index],
        foregroundColor: Colors.white,
        backgroundImage: NetworkImage(e.photoUrl!),
        onBackgroundImageError: (_, __) {},
        child: null,
      );
    }
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.primaries[index],
      foregroundColor: Colors.white,
      child: Text(e.initiales, style: TextStyle(fontSize: radius * 0.7)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nbFavoris = etudiants.where((e) => e.favori).length;
    final visibles = etudiants
        .where((e) => e.nomComplet.toLowerCase().contains(recherche.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Annuaire 2ACINFO ($nbFavoris ★)'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: SearchBar(
              hintText: 'Rechercher par nom',
              leading: const Icon(Icons.search),
              onChanged: (v) => setState(() => recherche = v),
            ),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: visibles.length,
        itemBuilder: (context, i) {
          final e = visibles[i];
          return Dismissible(
            key: ValueKey(e.email),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 24),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) {
              setState(() => etudiants.remove(e));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${e.nomComplet} supprimé')),
              );
            },
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: _avatar(e),
                title: Text(e.nomComplet),
                subtitle: Text(e.email),
                trailing: IconButton(
                  icon: Icon(e.favori ? Icons.star : Icons.star_border,
                      color: e.favori ? Colors.amber : null),
                  onPressed: () => setState(() => e.favori = !e.favori),
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(etudiant: e, avatar: _avatar(e, radius: 60)),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Etudiant etudiant;
  final Widget avatar;
  const DetailPage({super.key, required this.etudiant, required this.avatar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(etudiant.nomComplet)),
      body: ListView(
        children: [
          const SizedBox(height: 24),
          Center(child: avatar), // CircleAvatar de rayon 60
          const SizedBox(height: 12),
          Center(
            child: Text(etudiant.nomComplet,
                style: Theme.of(context).textTheme.headlineSmall),
          ),
          const SizedBox(height: 24),
          ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email'),
              subtitle: Text(etudiant.email)),
          ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Téléphone'),
              subtitle: Text(etudiant.telephone)),
          ListTile(
              leading: const Icon(Icons.school),
              title: const Text('Filière'),
              subtitle: Text(etudiant.filiere)),
        ],
      ),
    );
  }
}
