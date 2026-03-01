import 'package:flutter/material.dart';
import 'dart:developer' as developer;

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text("Bahloul fares"),
            accountEmail: Text("bahloulfares3@gmail.com"),
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 30, 175, 124),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage(
                'https://cdn-icons-png.flaticon.com/512/6858/6858504.png',
              ),
            ),
          ),
          ...choices.map((Choice choice) {
            return ListTile(
              leading: Icon(choice.icon, color: Colors.blueGrey),
              textColor: Colors.blueGrey,
              title: Text(choice.title),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () {
                developer.log('Drawer choice: ${choice.title}',
                    name: 'MyDrawer');
                Navigator.pop(context);
                Navigator.pushNamed(context, choice.route);
              },
            );
          }),
          const AboutListTile(
            icon: Icon(
              Icons.info,
              color: Colors.redAccent,
            ),
            applicationIcon: Icon(
              Icons.local_play,
            ),
            applicationName: 'isetsfax',
            applicationVersion: '13.11.25',
            applicationLegalese: '© 2024 Company',
            child: Text('About app'),
          ),
        ],
      ),
    );
  }
}

class Choice {
  const Choice({required this.title, required this.icon, required this.route});
  final String title;
  final IconData icon;
  final String route;
}

const List<Choice> choices = <Choice>[
  Choice(title: 'Accueil', icon: Icons.home, route: '/'),
  Choice(title: 'Catégories', icon: Icons.category, route: '/Categories'),
  Choice(title: 'Produits', icon: Icons.shopping_bag, route: '/Products'),
  Choice(title: 'Panier', icon: Icons.shopping_cart, route: '/shopping'),
  Choice(title: 'Inscription', icon: Icons.person_add, route: '/Subscribe'),
  Choice(title: 'Paramètres', icon: Icons.settings, route: '/settingsDetails'),
  Choice(title: 'Connexion', icon: Icons.login, route: '/Settings'),
];
