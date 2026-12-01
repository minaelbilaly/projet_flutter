import 'package:flutter/material.dart';

import 'pages/avatar_page.dart';
import 'pages/card_page.dart';
import 'pages/contacts_page.dart';
import 'pages/icon_page.dart';
import 'pages/listtile_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mina ELBILALY',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system, // bonus : thème sombre
      home: const MenuPage(),
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <_MenuItem>[
      _MenuItem('Partie pour – Icon', 'Icônes, tailles, couleurs, IconButton',
          Icons.emoji_symbols, const IconPage()),
      _MenuItem('Partie pour – CircleAvatar', 'Initiales, images, badge',
          Icons.account_circle, const AvatarPage()),
      _MenuItem('Partie pour – Card', 'Card, filled, outlined, cours',
          Icons.credit_card, const CardPage()),
      _MenuItem('Partie pour – ListTile', 'Écran Paramètres',
          Icons.list_alt, const ListTilePage()),
      _MenuItem('Partie pour – Annuaire 2ACINFO', 'Mini-projet de synthèse',
          Icons.contacts, const ContactsPage()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('TP Widgets – Menu')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 4),
        itemBuilder: (context, i) {
          final it = items[i];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(it.icon)),
              title: Text(it.title),
              subtitle: Text(it.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => it.page)),
            ),
          );
        },
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget page;
  _MenuItem(this.title, this.subtitle, this.icon, this.page);
}
