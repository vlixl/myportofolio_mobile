import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/project.dart';
import 'package:myportofolio_mobile/screens/project/project_detail_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/widgets/list_widgets.dart';
import 'package:provider/provider.dart';

class ProjectListScreen extends StatefulWidget {
  const ProjectListScreen({super.key});

  @override
  State<ProjectListScreen> createState() => _ProjectListScreenState();
}

class _ProjectListScreenState extends State<ProjectListScreen> {
  late Future<List<Project>> _projectsFuture;

  @override
  void initState() {
    super.initState();
    _projectsFuture = context.read<ApiClient>().getProjects();
  }

  Future<void> _reload() async {
    final future = context.read<ApiClient>().getProjects();
    setState(() {
      _projectsFuture = future;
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
      appBar: AppBar(title: const Text('Projects')),
      drawer: const LeftDrawer(),
      body: FutureBuilder<List<Project>>(
        future: _projectsFuture,
        builder: _screenBuilder,
      ),
    );
  }

  Widget _screenBuilder(
    BuildContext context,
    AsyncSnapshot<List<Project>> snapshot,
  ) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }
    if (snapshot.hasError) {
      return _buildErrorScreen(snapshot);
    }
    final projects = snapshot.data ?? const <Project>[];

    if (projects.isEmpty) {
      return _buildEmptyScreen();
    }

    return _buildListScreen(projects);
  }

  Widget _buildErrorScreen(AsyncSnapshot<List<Project>> snapshot) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Failed to load projects: ${snapshot.error}',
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
        child: Center(child: Text('No projects found.')),
      ),
    );
  }

  Widget _buildListScreen(List<Project> projects) {
    return RefreshIndicator(
      onRefresh: _reload,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: projects.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const ListHeader(
              heading: 'My Projects',
              subheading: 'A collection of ideas brought to life through code.',
            );
          }

          return _buildCard(projects[index - 1], index - 1);
        },
      ),
    );
  }

  Widget _buildCard(Project project, int index) {
    final color = ColorfulCard.colorFor(index);

    return ColorfulCard(
      icon: Icons.code,
      title: project.title,
      label: project.techStack,
      description: project.description,
      color: color,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ProjectDetailScreen(project: project, color: color),
        ),
      ),
    );
  }
}
