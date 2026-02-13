import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gmail Drawer',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const GmailHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GmailHomePage extends StatelessWidget {
  const GmailHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black87),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          'Gmail',
          style: TextStyle(
            color: Colors.red,
            fontSize: 22,
            fontWeight: FontWeight.w400,
          ),
        ),
        actions: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.teal.shade700,
            child: const Text(
              'U',
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      drawer: const GmailDrawer(),
      body: const Center(child: Text('Contenu principal de Gmail')),
    );
  }
}

class GmailDrawer extends StatelessWidget {
  const GmailDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Header avec Gmail en rouge
          Container(
            padding: const EdgeInsets.fromLTRB(28, 50, 16, 20),
            child: const Text(
              'Gmail',
              style: TextStyle(
                color: Colors.red,
                fontSize: 22,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          // ========== PREMIÈRE PARTIE : CATÉGORIES PRINCIPALES ==========

          // Principale avec fond beige et badge
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE4C4),
              borderRadius: BorderRadius.circular(25),
            ),
            child: ListTile(
              leading: const Icon(Icons.inbox, size: 24),
              title: const Text(
                'Principale',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              trailing: const Text(
                '119',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
              onTap: () => Navigator.pop(context),
            ),
          ),

          // Promotions avec badge vert
          _buildCategoryItem(
            icon: Icons.local_offer_outlined,
            label: 'Promotions',
            badgeText: '18 nouv',
            badgeColor: Colors.green.shade300,
            context: context,
          ),

          // Réseaux sociaux avec badge bleu
          _buildCategoryItem(
            icon: Icons.people_outline,
            label: 'Réseaux sociaux',
            badgeText: '43 nouv',
            badgeColor: Colors.blue.shade300,
            context: context,
          ),

          // Notifications avec badge orange
          _buildCategoryItem(
            icon: Icons.info_outline,
            label: 'Notifications',
            badgeText: '12 nouv',
            badgeColor: Colors.orange.shade300,
            context: context,
          ),

          // Séparateur avec texte
          const Padding(
            padding: EdgeInsets.fromLTRB(28, 16, 16, 8),
            child: Text(
              'Tous les libellés',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // Messages suivis
          _buildDrawerItem(
            icon: Icons.star_outline,
            label: 'Messages suivis',
            context: context,
          ),

          // ========== DEUXIÈME PARTIE : DOSSIERS STANDARDS ==========
          _buildDrawerItem(
            icon: Icons.schedule_outlined,
            label: 'En attente',
            context: context,
          ),
          _buildDrawerItem(
            icon: Icons.label_important_outline,
            label: 'Important',
            count: 13,
            context: context,
          ),
          _buildDrawerItem(
            icon: Icons.shopping_bag_outlined,
            label: 'Achats',
            count: 1,
            context: context,
          ),
          _buildDrawerItem(
            icon: Icons.send_outlined,
            label: 'Envoyés',
            context: context,
          ),
          _buildDrawerItem(
            icon: Icons.schedule_send_outlined,
            label: 'Planifié',
            context: context,
          ),
          _buildDrawerItem(
            icon: Icons.outbox_outlined,
            label: 'Boîte d\'envoi',
            context: context,
          ),
          _buildDrawerItem(
            icon: Icons.drafts_outlined,
            label: 'Brouillons',
            count: 4,
            context: context,
          ),
          _buildDrawerItem(
            icon: Icons.mail_outline,
            label: 'Tous les messages',
            count: 282,
            context: context,
          ),
          _buildDrawerItem(
            icon: Icons.report_gmailerrorred_outlined,
            label: 'Spam',
            count: 2,
            context: context,
          ),
          _buildDrawerItem(
            icon: Icons.delete_outline,
            label: 'Corbeille',
            context: context,
          ),

          // Gérer les abonnements avec badge
          ListTile(
            leading: const Icon(Icons.unsubscribe_outlined),
            title: const Text('Gérer les\nabonnements'),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Nouveau',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            onTap: () {},
          ),

          const Divider(height: 20),

          // Applications Google
          const Padding(
            padding: EdgeInsets.fromLTRB(28, 8, 16, 8),
            child: Text(
              'Applications Google',
              style: TextStyle(
                fontSize: 13,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          _buildDrawerItem(
            icon: Icons.calendar_today_outlined,
            label: 'Agenda',
            context: context,
          ),
          _buildDrawerItem(
            icon: Icons.contacts_outlined,
            label: 'Contacts',
            context: context,
          ),

          const Divider(height: 20),

          // Paramètres et aide
          _buildDrawerItem(
            icon: Icons.settings_outlined,
            label: 'Paramètres',
            context: context,
          ),
          _buildDrawerItem(
            icon: Icons.help_outline,
            label: 'Aide et commentaires',
            context: context,
          ),
        ],
      ),
    );
  }

  // Widget pour les catégories avec badges colorés
  Widget _buildCategoryItem({
    required IconData icon,
    required String label,
    required String badgeText,
    required Color badgeColor,
    required BuildContext context,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 4),
      leading: Icon(icon, size: 24),
      title: Text(label, style: const TextStyle(fontSize: 14)),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: badgeColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          badgeText,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      onTap: () => Navigator.pop(context),
    );
  }

  // Widget pour les éléments standards du drawer
  Widget _buildDrawerItem({
    required IconData icon,
    required String label,
    int? count,
    required BuildContext context,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 4),
      leading: Icon(icon, size: 24),
      title: Text(label, style: const TextStyle(fontSize: 14)),
      trailing: count != null
          ? Text(
              count.toString(),
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            )
          : null,
      onTap: () {
        Navigator.pop(context);
      },
    );
  }
}
