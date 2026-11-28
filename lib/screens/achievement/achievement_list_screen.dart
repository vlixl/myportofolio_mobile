import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/achievement.dart';
import 'package:myportofolio_mobile/screens/achievement/achievement_detail_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/widgets/list_widgets.dart';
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
    try {
      await future;
    } on Object {
      // FutureBuilder already shows the error screen, so don't throw it again
    }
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
      child: const SingleChildScrollView(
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
          if (index == 0) {
            return const ListHeader(
              heading: 'My Achievements',
              subheading: 'Milestones and recognitions along the way.',
            );
          }

          return _buildCard(achievements[index - 1], index - 1);
        },
      ),
    );
  }

  Widget _buildCard(Achievement achievement, int index) {
    final color = ColorfulCard.colorFor(index);

    return ColorfulCard(
      icon: Icons.emoji_events,
      title: '${achievement.award} ${achievement.awardLabel}',
      label: achievement.category,
      description: achievement.description,
      color: color,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              AchievementDetailScreen(achievement: achievement, color: color),
        ),
      ),
    );
  }
}
