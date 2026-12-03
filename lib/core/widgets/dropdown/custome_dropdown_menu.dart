import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class CustomeDropdownMenu extends StatefulWidget {
  final bool isVisible;

  const CustomeDropdownMenu({
    super.key,
    required this.isVisible,
  });

  @override
  State<CustomeDropdownMenu> createState() => _CustomeDropdownMenuState();
}

class _CustomeDropdownMenuState extends State<CustomeDropdownMenu> {
  Color _boxColor = Colors.blue;

  void _onHover(Color color) {
    if (_boxColor == color) return;

    setState(() {
      _boxColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    final menuHeight = MediaQuery.sizeOf(context).height * 0.30;

    return Visibility(
      visible: widget.isVisible,
      child: Row(
        children: [
          Expanded(
            child: CategoryMenu(
              onHover: _onHover,
            ),
          ),
          Expanded(
            child: Container(
              color: const Color(0xFF222222),
              padding: const EdgeInsets.all(24),
              height: menuHeight,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  color: _boxColor,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryMenu extends StatelessWidget {
  final ValueChanged<Color> onHover;

  const CategoryMenu({
    super.key,
    required this.onHover,
  });

  static const _categories = [
    _MenuCategory(
      title: 'GAMES',
      color: Colors.red,
      subCategories: [
        'Flutter',
        'Kotlin',
        'Unity 2D',
        'Unity 3D',
        'Unity VR',
      ],
    ),
    _MenuCategory(
      title: 'ART & DESIGN',
      color: Colors.cyan,
      subCategories: [
        'Adobe Illustrator',
        'Adobe Photoshop',
        'Blender',
        'Figma',
        'Krita',
      ],
    ),
    _MenuCategory(
      title: 'WRITINGS',
      color: Colors.green,
      subCategories: [
        'Poetry',
        'Short Stories',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF222222),
      height: MediaQuery.sizeOf(context).height * 0.30,
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 1,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
        ),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          return _buildCategory(
            context,
            _categories[index],
          );
        },
      ),
    );
  }

  Widget _buildCategory(
    BuildContext context,
    _MenuCategory category,
  ) {
    return Column(
      key: ValueKey(category.title),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MouseRegion(
          onEnter: (_) => onHover(category.color),
          onExit: (_) => onHover(Colors.blue),
          child: Container(
            padding: const EdgeInsets.all(8),
            color: const Color(0xFF1F1F1F),
            child: Text(
              category.title,
              style: AppTextStyles.titleMedium(context).copyWith(
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...category.subCategories.map(
          (subCategory) => InkWell(
            onTap: () {
              debugPrint('$subCategory clicked');
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                vertical: 4,
                horizontal: 8,
              ),
              alignment: Alignment.centerLeft,
              child: Text(
                subCategory,
                style: AppTextStyles.bodySmall(context).copyWith(
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MenuCategory {
  final String title;
  final Color color;
  final List<String> subCategories;

  const _MenuCategory({
    required this.title,
    required this.color,
    required this.subCategories,
  });
}
