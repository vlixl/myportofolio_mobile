import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/account/login_screen.dart';
import 'package:myportofolio_mobile/screens/achievement/achievement_form.dart';
import 'package:myportofolio_mobile/screens/achievement/achievement_list_screen.dart';
import 'package:myportofolio_mobile/screens/project/project_form.dart';
import 'package:myportofolio_mobile/screens/project/project_list_screen.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/widgets/menu_cards.dart';
import 'package:provider/provider.dart';

class ItemHomepage {
  final String name;
  final IconData icon;
  final Color color;

  final void Function(BuildContext context) onTap;

  ItemHomepage(this.name, this.icon, this.color, this.onTap);
}

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});

  final String npm = "2506611856";
  final String nama = "Leow Vincent Vintizel";
  final String kelas = "PBP F";

  late final List<ItemHomepage> exploreItems = [
    ItemHomepage(
      "Projects",
      Icons.folder,
      Colors.purple.shade400,
      (BuildContext context) => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProjectListScreen()),
      ),
    ),

    ItemHomepage(
      "Achievements",
      Icons.emoji_events,
      Colors.amber.shade600,
      (BuildContext context) => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AchievementListScreen()),
      ),
    ),
  ];

  late final List<ItemHomepage> createItems = [
    ItemHomepage("Add Project", Icons.add_circle, Colors.blue, (
      BuildContext context,
    ) async {
      if (!await ensureLoggedIn(context)) return;
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProjectFormPage()),
      );
    }),

    ItemHomepage("Add Achievement", Icons.add_circle, Colors.green, (
      BuildContext context,
    ) async {
      if (!await ensureLoggedIn(context)) return;
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AchievementFormPage()),
      );
    }),
  ];

  late final ItemHomepage loginItem = ItemHomepage(
    "Login",
    Icons.login,
    Colors.green,
    (BuildContext context) => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    ),
  );

  late final ItemHomepage logoutItem = ItemHomepage(
    "Logout",
    Icons.logout,
    Colors.red,
    (BuildContext context) {
      context.read<AuthState>().logout();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Logout successful')));
    },
  );

  Widget _buildSection(
    BuildContext context,
    String title,
    List<ItemHomepage> items,
  ) {
    final heading = Text(
      title,
      style: Theme.of(context).textTheme.headlineLarge,
    );

    final grid = GridView.count(
      primary: false,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      mainAxisExtent: 180,
      crossAxisCount: MediaQuery.sizeOf(context).width > 600 ? 2 : 1,
      shrinkWrap: true,
      children: items.map((item) => ItemCard(item)).toList(),
    );

    return Column(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [heading, grid],
    );
  }

  // Big card at the top with the welcome text and my details
  Widget _buildHero(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: theme.colorScheme.primaryContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PERSONAL PORTFOLIO',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
                letterSpacing: 3,
              ),
            ),
            const SizedBox(height: 50),
            Text(
              'Welcome to MyPortfolio',
              style: theme.textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'A curious little CS student who loves mathematics, elegant code, and refactoring things that probably didn\'t need refactoring.',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const Divider(height: 60),
            _buildDetail(context, 'Name', nama),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildDetail(context, 'NPM', npm)),
                Expanded(child: _buildDetail(context, 'Class', kelas)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // A small grey label with a bold value under it
  Widget _buildDetail(BuildContext context, String label, String value) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // watch: rebuilds the page when the user logs in or out
    final isLoggedIn = context.watch<AuthState>().isLoggedIn;

    final content = Column(
      spacing: 32,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildHero(context),
        _buildSection(context, 'Explore', exploreItems),
        _buildSection(context, 'Create', createItems),
        _buildSection(context, 'Account', [
          isLoggedIn ? logoutItem : loginItem,
        ]),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('MyPortfolio'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
      ),
      drawer: const LeftDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: content,
          ),
        ),
      ),
    );
  }
}
