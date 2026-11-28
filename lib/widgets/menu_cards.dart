import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/menu.dart';

class ItemCard extends StatelessWidget {
  final ItemHomepage item;

  const ItemCard(this.item, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pastel = Color.lerp(theme.colorScheme.surface, item.color, 0.10);

    final icon = CircleAvatar(
      radius: 28,
      backgroundColor: item.color,
      foregroundColor: Colors.white,
      child: Icon(item.icon, size: 28),
    );

    final title = Text(
      item.name,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      maxLines: 1,
    );

    final content = Column(
      spacing: 16,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [icon, title],
    );

    return Material(
      color: pastel,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text("You pressed the ${item.name} button!"),
                backgroundColor: item.color,
              ),
            );

          item.onTap(context);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: content,
        ),
      ),
    );
  }
}
