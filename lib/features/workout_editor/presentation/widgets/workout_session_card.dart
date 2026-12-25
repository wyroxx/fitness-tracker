import 'package:fitness_tracker/app/theme/app_colors.dart';
import 'package:fitness_tracker/app/theme/app_text_styles.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_session.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_set.dart';
import 'package:material_ui/material_ui.dart';

class WorkoutSessionSummaryCard extends StatelessWidget {
  final WorkoutSession session;

  const WorkoutSessionSummaryCard({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE1E1E1), width: 1.6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${session.exerciseTitle} x${session.sets.length}',
            style: AppTextStyles.itemTitlePrimary,
          ),
          const SizedBox(height: 4),
          for (int i = 0; i < session.sets.length; i++)
            Padding(
              padding: EdgeInsets.only(top: i == 0 ? 0 : 4),
              child: Text(
                'Set ${session.sets[i].setNumber ?? i + 1}: ${_formatSet(session.sets[i])}',
                style: AppTextStyles.captionHint,
              ),
            ),
        ],
      ),
    );
  }

  String _formatSet(WorkoutSet set) {
    final parts = <String>[];

    if (set.weight != null) {
      final weight = set.weight.toString().replaceFirst(RegExp(r'\.0$'), '');
      parts.add('${weight}kg');
    }
    if (set.reps != null) {
      parts.add('${set.reps}');
    }

    return parts.isEmpty ? 'No metrics' : parts.join(' x ');
  }
}
