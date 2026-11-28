import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/project.dart';
import 'package:myportofolio_mobile/widgets/detail_widgets.dart';

class ProjectDetailScreen extends StatelessWidget {
  final Project project;
  final Color color;

  const ProjectDetailScreen({
    super.key,
    required this.project,
    this.color = Colors.indigo,
  });

  @override
  Widget build(BuildContext context) {
    return DetailLayout(
      title: 'Project Details',
      children: [
        DetailHero(
          icon: Icons.code,
          title: project.title,
          label: project.techStack,
          color: color,
        ),
        if (project.projectImageUrl.isNotEmpty)
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(project.projectImageUrl),
          ),
        DetailDescription(
          heading: 'About this project',
          text: project.description,
        ),
        if (project.projectUrl.isNotEmpty)
          DetailInfoCard(
            icon: Icons.link,
            label: 'Project URL',
            value: project.projectUrl,
            color: color,
          ),
      ],
    );
  }
}
