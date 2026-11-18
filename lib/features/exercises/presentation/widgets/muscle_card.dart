import 'package:fitness_tracker/app/theme/app_text_styles.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_session.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MuscleCard extends StatelessWidget {
  final int id;
  final String title;
  final double size;

  const MuscleCard({
    super.key,
    required this.title,
    required this.size,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            final session = await context.push<WorkoutSession>(
              '/exercises/$id',
              extra: title,
            );
            if (session == null || !context.mounted) {
              return;
            }
            context.pop(session);
          },
          borderRadius: BorderRadius.circular(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/${title.toLowerCase()}.png',
                width: size * 0.55,
                height: size * 0.55,
              ),
              const SizedBox(height: 4),
              Text(title, style: AppTextStyles.sectionTitlePlain),
            ],
          ),
        ),
      ),
    );
  }
}
