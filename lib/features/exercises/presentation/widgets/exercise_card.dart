import 'package:fitness_tracker/app/theme/app_text_styles.dart';
import 'package:fitness_tracker/features/workout_editor/presentation/workout_editor.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ExerciseCard extends StatelessWidget {
  final String title;
  final int id;
  final String description;

  const ExerciseCard({
    super.key,
    required this.title,
    required this.description,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            final session = await showSetsDialog(context, title, id);
            if (session == null || !context.mounted) {
              return;
            }
            context.pop(session);
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.itemTitle),
                Text(description, style: AppTextStyles.bodyHint),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
