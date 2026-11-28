import 'package:material_ui/material_ui.dart';

/// The "PORTFOLIO / heading / subheading" block at the top of a list screen.
class ListHeader extends StatelessWidget {
  const ListHeader({
    super.key,
    required this.heading,
    required this.subheading,
  });

  final String heading;
  final String subheading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PORTFOLIO',
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            heading,
            style: theme.textTheme.displayMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subheading,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// One colorful card in a list screen.
class ColorfulCard extends StatelessWidget {
  const ColorfulCard({
    super.key,
    required this.icon,
    required this.title,
    required this.label,
    required this.description,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;

  /// Text in the small chip under the title.
  final String label;
  final String description;
  final Color color;
  final VoidCallback onTap;

  /// Picks the card's color from its position in the list.
  static Color colorFor(int index) {
    const colors = [
      Colors.red,
      Colors.orange,
      Colors.amber,
      Colors.teal,
      Colors.indigo,
      Colors.deepPurple,
    ];

    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final darker = Color.lerp(color, Colors.black, 0.2);

    final leading = CircleAvatar(
      radius: 24,
      backgroundColor: color,
      foregroundColor: Colors.white,
      child: Icon(icon),
    );

    final titleText = Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Text(
        title,
        style: theme.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: darker,
        ),
      ),
    );

    final subtitle = Column(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Chip(
          label: Text(label, style: TextStyle(color: darker)),
          backgroundColor: color.withValues(alpha: 0.2),
          shape: const StadiumBorder(),
          side: BorderSide.none,
        ),
        Text(
          description,
          style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
        ),
      ],
    );

    return Card(
      // Cuts the hover/tap highlight to the card's rounded corners
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      color: Color.lerp(theme.colorScheme.surface, color, 0.08),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: ListTile(
        contentPadding: const EdgeInsets.all(24),
        horizontalTitleGap: 20,
        leading: leading,
        title: titleText,
        subtitle: subtitle,
        trailing: Icon(Icons.chevron_right_rounded, color: color),
        onTap: onTap,
      ),
    );
  }
}
