import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/achievement.dart';

class AchievementDetailScreen extends StatelessWidget {
  final Achievement achievement;
  final Color color;

  const AchievementDetailScreen({
    super.key,
    required this.achievement,
    this.color = Colors.indigo,
  });

  static const _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pastel = Color.lerp(theme.colorScheme.surface, color, 0.10);
    final accent = Color.lerp(color, theme.colorScheme.onSurface, 0.4);

    final icon = CircleAvatar(
      radius: 32,
      backgroundColor: color,
      foregroundColor: Colors.white,
      child: const Icon(Icons.emoji_events, size: 32),
    );

    final title = Text(
      '${achievement.award} ${achievement.awardLabel}',
      style: theme.textTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.bold,
      ),
    );

    final category = Chip(
      label: Text(achievement.category, style: TextStyle(color: accent)),
      backgroundColor: color.withValues(alpha: 0.12),
      shape: const StadiumBorder(),
      side: BorderSide.none,
    );

    final hero = Card(
      elevation: 0,
      color: pastel,
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [icon, title, category],
        ),
      ),
    );

    final description = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About this achievement',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            achievement.description,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
          ),
        ],
      ),
    );

    // Same card style as the project URL card, reused for each detail
    Widget infoCard(IconData iconData, String label, String value) {
      return Card(
        elevation: 0,
        color: pastel,
        child: ListTile(
          contentPadding: const EdgeInsets.all(20),
          leading: Icon(iconData, color: accent),
          title: Text(label),
          subtitle: SelectableText(value, style: TextStyle(color: accent)),
        ),
      );
    }

    final date = '${_months[achievement.month - 1]} ${achievement.year}';

    return Scaffold(
      appBar: AppBar(title: const Text('Achievement Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              spacing: 24,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                hero,
                description,
                infoCard(Icons.calendar_month, 'Date', date),
                if (achievement.event.isNotEmpty)
                  infoCard(Icons.event, 'Event', achievement.event),
                if (achievement.organization.isNotEmpty)
                  infoCard(
                    Icons.apartment,
                    'Organization',
                    achievement.organization,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
