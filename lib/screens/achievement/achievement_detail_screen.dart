import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/achievement.dart';
import 'package:myportofolio_mobile/widgets/detail_widgets.dart';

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
    final date = '${_months[achievement.month - 1]} ${achievement.year}';

    return DetailLayout(
      title: 'Achievement Details',
      children: [
        DetailHero(
          icon: Icons.emoji_events,
          title: '${achievement.award} ${achievement.awardLabel}',
          label: achievement.category,
          color: color,
        ),
        DetailDescription(
          heading: 'About this achievement',
          text: achievement.description,
        ),
        DetailInfoCard(
          icon: Icons.calendar_month,
          label: 'Date',
          value: date,
          color: color,
        ),
        if (achievement.event.isNotEmpty)
          DetailInfoCard(
            icon: Icons.event,
            label: 'Event',
            value: achievement.event,
            color: color,
          ),
        if (achievement.organization.isNotEmpty)
          DetailInfoCard(
            icon: Icons.apartment,
            label: 'Organization',
            value: achievement.organization,
            color: color,
          ),
      ],
    );
  }
}
