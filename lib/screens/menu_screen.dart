import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {
        'title': 'Home',
        'subtitle': 'Pantalla principal',
        'icon': Icons.home_rounded,
        'color': const Color(0xFF42A5F5),
        'route': '/menu',
        'replace': false,
      },
      {
        'title': 'Lista de Items',
        'subtitle': 'Alimentos, Animales y Lugares',
        'icon': Icons.view_list_rounded,
        'color': const Color(0xFF4CAF50),
        'route': '/list',
        'replace': false,
      },
      {
        'title': 'Registro de Productos',
        'subtitle': 'Agrega nuevos productos',
        'icon': Icons.add_box_rounded,
        'color': const Color(0xFFFF7043),
        'route': '/registro',
        'replace': false,
      },
      {
        'title': 'Profile',
        'subtitle': 'Gestiona tu cuenta',
        'icon': Icons.person_rounded,
        'color': const Color(0xFFAB47BC),
        'route': null,
        'replace': false,
      },
      {
        'title': 'Settings',
        'subtitle': 'Preferencias de la app',
        'icon': Icons.settings_rounded,
        'color': const Color(0xFF78909C),
        'route': null,
        'replace': false,
      },
      {
        'title': 'Logout',
        'subtitle': 'Cerrar sesión',
        'icon': Icons.logout_rounded,
        'color': const Color(0xFFEF5350),
        'route': '/',
        'replace': true,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text(
          'MENU',
          style: TextStyle(
              fontWeight: FontWeight.bold, letterSpacing: 3, fontSize: 18),
        ),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleAvatar(
              backgroundColor: Colors.white.withOpacity(0.25),
              child: const Icon(Icons.person, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner superior
          Container(
            width: double.infinity,
            color: const Color(0xFF1565C0),
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Text(
              'Bienvenido, Azael',
              style: TextStyle(
                color: Colors.white.withOpacity(0.85),
                fontSize: 14,
              ),
            ),
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'NAVEGACIÓN',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.grey.shade500,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 8),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                final item = menuItems[index];
                final color = item['color'] as Color;

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(item['icon'] as IconData,
                          color: color, size: 26),
                    ),
                    title: Text(
                      item['title'] as String,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      item['subtitle'] as String,
                      style:
                          TextStyle(fontSize: 12, color: Colors.grey.shade500),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.chevron_right_rounded,
                          color: Colors.grey, size: 18),
                    ),
                    onTap: () {
                      final route = item['route'] as String?;
                      if (route != null) {
                        final replace = item['replace'] as bool;
                        if (replace) {
                          Navigator.pushReplacementNamed(context, route);
                        } else {
                          Navigator.pushNamed(context, route);
                        }
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
