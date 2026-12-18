import 'package:material_ui/material_ui.dart';
import 'package:teaching/models/category_item.dart';

class CategoryHeader extends StatelessWidget {
  const CategoryHeader({super.key, required this.categories});

  final List<CategoryItem> categories;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 96,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          spacing: 8.0,
          children: categories
              .map((category) => _CategoryHeaderItem(item: category))
              .toList(),
        ),
      ),
    );
  }
}

class _CategoryHeaderItem extends StatelessWidget {
  const _CategoryHeaderItem({required this.item});

  final CategoryItem item;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72.0,
      child: Column(
        spacing: 4.0,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(56),
            // A bundled file: no network, shows at once.
            child: Image.asset(
              item.image,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            item.text,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.0),
          ),
        ],
      ),
    );
  }
}
