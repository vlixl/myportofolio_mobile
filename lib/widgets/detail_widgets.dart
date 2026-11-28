import 'package:material_ui/material_ui.dart';

/// Light tint for background
Color _pastel(BuildContext context, Color color) =>
    Color.lerp(Theme.of(context).colorScheme.surface, color, 0.10)!;

/// Darker shade for icons and highlighted text.
Color _accent(BuildContext context, Color color) =>
    Color.lerp(color, Theme.of(context).colorScheme.onSurface, 0.4)!;

/// The page around a detail screen: app bar, scrolling, and a max width.
class DetailLayout extends StatelessWidget {
  const DetailLayout({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              spacing: 24,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

/// The big colored card at the top
class DetailHero extends StatelessWidget {
  const DetailHero({
    super.key,
    required this.icon,
    required this.title,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String title;

  /// Text in the chip under the title.
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: _pastel(context, color),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: color,
              foregroundColor: Colors.white,
              child: Icon(icon, size: 32),
            ),
            Text(
              title,
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Chip(
              label: Text(
                label,
                style: TextStyle(color: _accent(context, color)),
              ),
              backgroundColor: color.withValues(alpha: 0.2),
              shape: const StadiumBorder(),
              side: BorderSide.none,
            ),
          ],
        ),
      ),
    );
  }
}

/// A heading with a paragraph under it
class DetailDescription extends StatelessWidget {
  const DetailDescription({
    super.key,
    required this.heading,
    required this.text,
  });

  final String heading;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(text, style: theme.textTheme.bodyLarge?.copyWith(height: 1.6)),
        ],
      ),
    );
  }
}

/// A small card with an icon, a label, and a value, e.g. "Date: March 2025".
class DetailInfoCard extends StatelessWidget {
  const DetailInfoCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final accent = _accent(context, color);

    return Card(
      elevation: 0,
      color: _pastel(context, color),
      child: ListTile(
        contentPadding: const EdgeInsets.all(20),
        leading: Icon(icon, color: accent),
        title: Text(label),
        subtitle: SelectableText(value, style: TextStyle(color: accent)),
      ),
    );
  }
}
