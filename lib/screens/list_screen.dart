import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─────────────────────────────────────────────
// Modelo de item
// ─────────────────────────────────────────────
class CategoryItem {
  final String name;
  final String description;
  final String detail;
  final String imageUrl; // URL de red  O  path local (ej: 'assets/images/manzana.jpg')
  final bool isLocal;    // true = imagen local assets/, false = imagen de internet

  const CategoryItem({
    required this.name,
    required this.description,
    required this.detail,
    required this.imageUrl,
    this.isLocal = false,
  });
}

// ─────────────────────────────────────────────
// 🍎 ALIMENTOS  →  fuente: Open Sans
// ─────────────────────────────────────────────
const List<CategoryItem> alimentos = [
  CategoryItem(
    name: 'Manzana',
    description: 'Fruta fresca y crujiente',
    detail: 'Rica en fibra y vitamina C',
    imageUrl:
        'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=300&q=80',
  ),
  CategoryItem(
    name: 'Pizza',
    description: 'Italiana con queso mozzarella',
    detail: 'Base de tomate e ingredientes variados',
    imageUrl:
        'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=300&q=80',
  ),
  CategoryItem(
    name: 'Sushi',
    description: 'Arte culinario japonés',
    detail: 'Arroz de sushi con mariscos frescos',
    imageUrl:
        'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=300&q=80',
  ),
  CategoryItem(
    name: 'Helado',
    description: 'Postre cremoso y frío',
    detail: 'Disponible en decenas de sabores',
    imageUrl:
        'https://images.unsplash.com/photo-1501443762994-82bd5dace89a?w=300&q=80',
  ),
  CategoryItem(
    name: 'Tacos',
    description: 'Tradición mexicana auténtica',
    detail: 'Tortilla de maíz con relleno variado',
    imageUrl:
        'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?w=300&q=80',
  ),
  // ── Imagen LOCAL: coloca 'burger.jpg' dentro de assets/images/ ──
  CategoryItem(
    name: 'Hamburguesa',
    description: 'Clásico de la comida rápida',
    detail: 'Con carne, lechuga, tomate y queso',
    imageUrl: 'assets/images/burger.jpg',
    isLocal: true,
  ),
];

// ─────────────────────────────────────────────
// 🐾 ANIMALES  →  fuente: Lato
// ─────────────────────────────────────────────
const List<CategoryItem> animales = [
  CategoryItem(
    name: 'León',
    description: 'El rey de la sabana',
    detail: 'Felino más grande de África',
    imageUrl:
        'https://images.unsplash.com/photo-1546182990-dffeafbe841d?w=300&q=80',
  ),
  CategoryItem(
    name: 'Delfín',
    description: 'Mamífero marino inteligente',
    detail: 'Vive en grupos llamados manadas',
    imageUrl:
        'https://images.unsplash.com/photo-1607153333879-c174d265f1d2?w=300&q=80',
  ),
  CategoryItem(
    name: 'Águila',
    description: 'Ave majestuosa del cielo',
    detail: 'Vista 5× más aguda que el humano',
    imageUrl:
        'https://images.unsplash.com/photo-1611689342806-0863700ce1e4?w=300&q=80',
  ),
  CategoryItem(
    name: 'Tigre',
    description: 'Felino de rayas poderoso',
    detail: 'El mayor felino del mundo',
    imageUrl:
        'https://images.unsplash.com/photo-1561731216-c3a4d99437d5?w=300&q=80',
  ),
  CategoryItem(
    name: 'Pingüino',
    description: 'Ave adorable de las nieves',
    detail: 'Excelente nadador, no puede volar',
    imageUrl:
        'https://images.unsplash.com/photo-1551986782-d0169b3f8fa7?w=300&q=80',
  ),
  // ── Imagen LOCAL: coloca 'panda.jpg' dentro de assets/images/ ──
  CategoryItem(
    name: 'Panda',
    description: 'Oso gigante de China',
    detail: 'Su dieta es casi 100% bambú',
    imageUrl: 'assets/images/panda.jpg',
    isLocal: true,
  ),
];

// ─────────────────────────────────────────────
// 🏛️ LUGARES  →  fuente: Ubuntu
// ─────────────────────────────────────────────
const List<CategoryItem> lugares = [
  CategoryItem(
    name: 'París',
    description: 'La ciudad de la luz',
    detail: 'Capital de Francia, hogar de la Torre Eiffel',
    imageUrl:
        'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=300&q=80',
  ),
  CategoryItem(
    name: 'Machu Picchu',
    description: 'Ciudadela inca en las nubes',
    detail: 'Patrimonio de la Humanidad — Perú',
    imageUrl:
        'https://images.unsplash.com/photo-1526392060635-9d6019884377?w=300&q=80',
  ),
  CategoryItem(
    name: 'Tokio',
    description: 'Metrópolis futurista de Japón',
    detail: 'Ciudad más poblada del mundo',
    imageUrl:
        'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=300&q=80',
  ),
  CategoryItem(
    name: 'Santorini',
    description: 'Isla griega de cúpulas azules',
    detail: 'Volcán activo en el mar Egeo',
    imageUrl:
        'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?w=300&q=80',
  ),
  CategoryItem(
    name: 'Amazonas',
    description: 'Selva tropical exuberante',
    detail: 'Pulmón verde del planeta Tierra',
    imageUrl:
        'https://images.unsplash.com/photo-1516026672322-bc52d61a55d5?w=300&q=80',
  ),
  // ── Imagen LOCAL: coloca 'cusco.jpg' dentro de assets/images/ ──
  CategoryItem(
    name: 'Cusco',
    description: 'Capital del Imperio Inca',
    detail: 'Ciudad histórica del Perú',
    imageUrl: 'assets/images/cusco.jpg',
    isLocal: true,
  ),
];

// ─────────────────────────────────────────────
// Pantalla principal con 3 tabs
// ─────────────────────────────────────────────
class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F4F8),
        appBar: AppBar(
          title: const Text('Lista de Items',
              style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: const Color(0xFF1565C0),
          foregroundColor: Colors.white,
          elevation: 0,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            labelStyle:
                TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            tabs: [
              Tab(icon: Icon(Icons.restaurant_menu_rounded), text: 'Alimentos'),
              Tab(icon: Icon(Icons.pets_rounded), text: 'Animales'),
              Tab(icon: Icon(Icons.place_rounded), text: 'Lugares'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _CategoryView(
              items: alimentos,
              accentColor: Color(0xFF43A047),
              fontFamily: 'openSans',
              emptyIcon: Icons.restaurant_menu_rounded,
            ),
            _CategoryView(
              items: animales,
              accentColor: Color(0xFFE65100),
              fontFamily: 'lato',
              emptyIcon: Icons.pets_rounded,
            ),
            _CategoryView(
              items: lugares,
              accentColor: Color(0xFF7B1FA2),
              fontFamily: 'ubuntu',
              emptyIcon: Icons.place_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Vista de una categoría
// ─────────────────────────────────────────────
class _CategoryView extends StatelessWidget {
  final List<CategoryItem> items;
  final Color accentColor;
  final String fontFamily;
  final IconData emptyIcon;

  const _CategoryView({
    required this.items,
    required this.accentColor,
    required this.fontFamily,
    required this.emptyIcon,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
          child: Icon(emptyIcon, size: 60, color: Colors.grey.shade300));
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      itemCount: items.length,
      itemBuilder: (context, index) => _ItemCard(
        item: items[index],
        index: index,
        accentColor: accentColor,
        fontFamily: fontFamily,
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Card de un item
// ─────────────────────────────────────────────
class _ItemCard extends StatelessWidget {
  final CategoryItem item;
  final int index;
  final Color accentColor;
  final String fontFamily;

  const _ItemCard({
    required this.item,
    required this.index,
    required this.accentColor,
    required this.fontFamily,
  });

  // ── Fuente según categoría ──────────────────
  TextStyle _titleStyle() {
    switch (fontFamily) {
      case 'openSans':
        return GoogleFonts.openSans(
            fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black87);
      case 'lato':
        return GoogleFonts.lato(
            fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black87);
      default: // ubuntu
        return GoogleFonts.ubuntu(
            fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black87);
    }
  }

  TextStyle _subtitleStyle() {
    switch (fontFamily) {
      case 'openSans':
        return GoogleFonts.openSans(fontSize: 12, color: Colors.grey.shade600);
      case 'lato':
        return GoogleFonts.lato(fontSize: 12, color: Colors.grey.shade600);
      default:
        return GoogleFonts.ubuntu(fontSize: 12, color: Colors.grey.shade600);
    }
  }

  TextStyle _detailStyle() {
    switch (fontFamily) {
      case 'openSans':
        return GoogleFonts.openSans(fontSize: 11, color: Colors.grey.shade400);
      case 'lato':
        return GoogleFonts.lato(fontSize: 11, color: Colors.grey.shade400);
      default:
        return GoogleFonts.ubuntu(fontSize: 11, color: Colors.grey.shade400);
    }
  }

  String get _fontLabel {
    switch (fontFamily) {
      case 'openSans':
        return 'Open Sans';
      case 'lato':
        return 'Lato';
      default:
        return 'Ubuntu';
    }
  }

  // ── Imagen local o de red ──────────────────
  Widget _buildImage() {
    if (item.isLocal) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.asset(
          item.imageUrl,
          width: 90,
          height: 90,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _placeholder(),
        ),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Image.network(
        item.imageUrl,
        width: 90,
        height: 90,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return _loading(progress);
        },
        errorBuilder: (_, __, ___) => _placeholder(),
      ),
    );
  }

  Widget _loading(ImageChunkEvent progress) => Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          color: accentColor.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: accentColor,
            value: progress.expectedTotalBytes != null
                ? progress.cumulativeBytesLoaded /
                    progress.expectedTotalBytes!
                : null,
          ),
        ),
      );

  Widget _placeholder() => Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          color: accentColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(Icons.image_not_supported_outlined,
            color: accentColor, size: 32),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Número
              Container(
                width: 26,
                height: 26,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                    color: accentColor, shape: BoxShape.circle),
                child: Center(
                  child: Text('${index + 1}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold)),
                ),
              ),

              // Imagen
              _buildImage(),

              const SizedBox(width: 14),

              // Texto
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name, style: _titleStyle()),
                    const SizedBox(height: 3),
                    Text(item.description, style: _subtitleStyle()),
                    const SizedBox(height: 3),
                    Text(item.detail, style: _detailStyle()),
                    const SizedBox(height: 8),
                    // Badges: fuente + tipo de imagen
                    Row(
                      children: [
                        _Badge(
                          label: _fontLabel,
                          color: accentColor,
                          icon: Icons.font_download_outlined,
                        ),
                        const SizedBox(width: 6),
                        _Badge(
                          label: item.isLocal ? 'Local' : 'Web',
                          color: item.isLocal
                              ? Colors.deepPurple
                              : Colors.teal,
                          icon: item.isLocal
                              ? Icons.folder_outlined
                              : Icons.cloud_outlined,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Icon(Icons.chevron_right_rounded,
                  color: Colors.grey, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Badge reutilizable
// ─────────────────────────────────────────────
class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;

  const _Badge({required this.label, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: color),
          const SizedBox(width: 3),
          Text(label,
              style: TextStyle(
                  fontSize: 10,
                  color: color,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
