import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/achievement.dart';
import 'package:myportofolio_mobile/screens/achievement/achievement_detail_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

class AchievementListScreen extends StatefulWidget {
  const AchievementListScreen({super.key});

  @override
  State<AchievementListScreen> createState() => _AchievementListScreenState();
}

class _AchievementListScreenState extends State<AchievementListScreen> {
  late Future<List<Achievement>> _achievementsFuture;

  @override
  void initState() {
    super.initState();
    _achievementsFuture = context.read<ApiClient>().getAchievements();
  }

  Future<void> _reload() async {
    final future = context.read<ApiClient>().getAchievements();
    setState(() {
      _achievementsFuture = future;
    });
    await future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Achievements')),
      drawer: const LeftDrawer(),
      body: FutureBuilder<List<Achievement>>(
        future: _achievementsFuture,
        builder: _screenBuilder,
      ),
    );
  }

  Widget _screenBuilder(
    BuildContext context,
    AsyncSnapshot<List<Achievement>> snapshot,
  ) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }
    if (snapshot.hasError) {
      return _buildErrorScreen(snapshot);
    }
    final achievements = snapshot.data ?? const <Achievement>[];

    if (achievements.isEmpty) {
      return _buildEmptyScreen();
    }

    return _buildListScreen(achievements);
  }

  Widget _buildErrorScreen(AsyncSnapshot<List<Achievement>> snapshot) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Failed to load achievements: ${snapshot.error}',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _reload,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyScreen() {
    return RefreshIndicator(
      onRefresh: _reload,
      child: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Center(child: Text('No achievements found.')),
      ),
    );
  }

  Widget _buildListScreen(List<Achievement> achievements) {
    return RefreshIndicator(
      onRefresh: _reload,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: achievements.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) return _buildHeader();

          return buildColorfulCard(achievements[index - 1], index - 1);
        },
      ),
    );
  }

  Widget _buildHeader() {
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
            'My Achievements',
            style: theme.textTheme.displayMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Milestones and recognitions along the way.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Color getCardColor(int index) {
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

  Widget buildColorfulCard(Achievement achievement, int index) {
    final theme = Theme.of(context);
    final color = getCardColor(index);

    final icon = CircleAvatar(
      radius: 24,
      backgroundColor: color,
      foregroundColor: Colors.white,
      child: const Icon(Icons.emoji_events),
    );

    final title = Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Text(
        '${achievement.award} ${achievement.awardLabel}',
        style: theme.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: Color.lerp(color, Colors.black, 0.2),
        ),
      ),
    );

    final subtitle = Column(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Chip(
          label: Text(
            achievement.category,
            style: TextStyle(color: Color.lerp(color, Colors.black, 0.2)),
          ),
          backgroundColor: color.withValues(alpha: 0.2),
          shape: const StadiumBorder(),
          side: BorderSide.none,
        ),
        Text(
          achievement.description,
          style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
        ),
      ],
    );

    return Card(
      elevation: 5,
      color: Color.lerp(theme.colorScheme.surface, color, 0.08),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: ListTile(
        contentPadding: const EdgeInsets.all(24),
        horizontalTitleGap: 20,
        leading: icon,
        title: title,
        subtitle: subtitle,
        trailing: Icon(Icons.chevron_right_rounded, color: color),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                AchievementDetailScreen(achievement: achievement, color: color),
          ),
        ),
      ),
    );
  }
}
