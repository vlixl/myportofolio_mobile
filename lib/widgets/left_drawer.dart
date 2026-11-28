import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/menu.dart';
import 'package:myportofolio_mobile/screens/project/project_form.dart';
import 'package:myportofolio_mobile/screens/achievement/achievement_form.dart';
import 'package:myportofolio_mobile/screens/achievement/achievement_list_screen.dart';
import 'package:myportofolio_mobile/screens/project/project_list_screen.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/screens/account/login_screen.dart';
import 'package:myportofolio_mobile/screens/account/register_screen.dart';

class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key});

  Widget _buildHeader(BuildContext context) {
    return DrawerHeader(
      decoration: const BoxDecoration(color: Colors.indigo),
      // Space between the header text and its edges
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Portfolio',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Explore personal projects and experiences!',
            style: TextStyle(fontSize: 15, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthSection(BuildContext context) {
    if (context.watch<AuthState>().isLoggedIn) {
      return ListTile(
        leading: const Icon(Icons.logout),
        title: const Text('Logout'),
        onTap: () => context.read<AuthState>().logout(),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          leading: const Icon(Icons.login),
          title: const Text('Login'),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.person_add),
          title: const Text('Register'),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const RegisterScreen()),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final navigation = ListView(
      children: [
        _buildHeader(context),

        ListTile(
          leading: const Icon(Icons.home_outlined),
          title: const Text('Home'),
          // Navigasi ke halaman utama portofolio
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => MyHomePage()),
            );
          },
        ),

        ListTile(
          leading: const Icon(Icons.folder_outlined),
          title: const Text('View Projects'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProjectListScreen(),
              ),
            );
          },
        ),

        ListTile(
          leading: const Icon(Icons.emoji_events_outlined),
          title: const Text('View Achievements'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AchievementListScreen(),
              ),
            );
          },
        ),

        ListTile(
          leading: const Icon(Icons.add_circle_outline),
          title: const Text('Add Project'),
          // Navigasi ke halaman tambah proyek
          onTap: () async {
            if (!await ensureLoggedIn(context)) return;
            if (!context.mounted) return;
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProjectFormPage()),
            );
          },
        ),

        ListTile(
          leading: const Icon(Icons.add_circle_outline),
          title: const Text('Add Achievement'),
          // Navigasi ke halaman tambah achievement
          onTap: () async {
            if (!await ensureLoggedIn(context)) return;
            if (!context.mounted) return;
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AchievementFormPage(),
              ),
            );
          },
        ),
      ],
    );

    return Drawer(
      // Moves every item in the drawer in from the left edge,
      // in line with the header text
      child: ListTileTheme(
        contentPadding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          children: [
            Expanded(child: navigation),
            const Divider(),
            SafeArea(
              top: false,
              minimum: const EdgeInsets.only(bottom: 12),
              child: _buildAuthSection(context),
            ),
          ],
        ),
      ),
    );
  }
}
