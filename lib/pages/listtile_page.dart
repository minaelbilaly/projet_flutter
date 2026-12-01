import 'package:flutter/material.dart';

class ListTilePage extends StatefulWidget {
  const ListTilePage({super.key});

  @override
  State<ListTilePage> createState() => _ListTilePageState();
}

class _ListTilePageState extends State<ListTilePage> {
  bool modeSombre = false;
  bool recevoirEmails = true;
  int? selectedIndex; // une seule ligne sélectionnée à la fois

  final List<Map<String, Object>> lignes = [
    {'icon': Icons.person, 'titre': 'Compte', 'sous': 'Profil et mot de passe'},
    {
      'icon': Icons.notifications,
      'titre': 'Notifications',
      'sous':
          'Choisissez les alertes que vous souhaitez recevoir : notes, emploi du temps, annonces de l\'administration et rappels de rendus de TP.'
    },
    {'icon': Icons.language, 'titre': 'Langue', 'sous': 'Français'},
    {'icon': Icons.lock, 'titre': 'Confidentialité', 'sous': 'Données et permissions'},
    {'icon': Icons.help, 'titre': 'Aide', 'sous': 'FAQ et contact'},
  ];

  Future<void> _confirmerDeconnexion() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Déconnexion'),
        content: const Text('Voulez-vous vraiment vous déconnecter ?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Annuler')),
          FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Se déconnecter')),
        ],
      ),
    );
    if (ok == true && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Déconnecté')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tuiles = <Widget>[
      for (int i = 0; i < lignes.length; i++)
        ListTile(
          leading: Icon(lignes[i]['icon'] as IconData),
          title: Text(lignes[i]['titre'] as String),
          subtitle: Text(lignes[i]['sous'] as String),
          // Partie 4.4 : sous-titre long sur deux lignes
          isThreeLine: (lignes[i]['sous'] as String).length > 60,
          trailing: const Icon(Icons.chevron_right),
          selected: selectedIndex == i,
          selectedTileColor:
              Theme.of(context).colorScheme.primaryContainer.withOpacity(0.4),
          onTap: () => setState(() => selectedIndex = i),
        ),
      SwitchListTile(
        secondary: const Icon(Icons.dark_mode),
        title: const Text('Mode sombre'),
        value: modeSombre,
        onChanged: (v) => setState(() => modeSombre = v),
      ),
      CheckboxListTile(
        secondary: const Icon(Icons.email),
        title: const Text('Recevoir les emails'),
        value: recevoirEmails,
        onChanged: (v) => setState(() => recevoirEmails = v ?? false),
      ),
      ListTile(
        leading: const Icon(Icons.logout, color: Colors.red),
        title: const Text('Déconnexion', style: TextStyle(color: Colors.red)),
        onTap: _confirmerDeconnexion,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Partie 4 – ListTile')),
      body: ListView(
        children: ListTile.divideTiles(context: context, tiles: tuiles).toList(),
      ),
    );
  }
}
