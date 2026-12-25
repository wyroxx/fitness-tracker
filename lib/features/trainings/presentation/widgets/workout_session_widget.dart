import 'package:fitness_tracker/app/theme/app_colors.dart';
import 'package:fitness_tracker/app/theme/app_text_styles.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_session.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_set.dart';
import 'package:material_ui/material_ui.dart';

class WorkoutSessionWidget extends StatelessWidget {
  final WorkoutSession session;
  final int index;
  final bool isExpanded;
  final VoidCallback onPressed;

  const WorkoutSessionWidget({
    super.key,
    required this.session,
    required this.index,
    required this.onPressed,
    required this.isExpanded,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$index. ${session.exerciseTitle} x${session.sets.length}',
                style: AppTextStyles.bodyMuted.copyWith(
                  fontWeight: FontWeight.normal,
                ),
              ),
              AnimatedRotation(
                turns: isExpanded ? 0.25 : 0,
                duration: const Duration(milliseconds: 250),
                child: const Icon(
                  Icons.chevron_right,
                  color: AppColors.textSecondary,
                  size: 24,
                ),
              ),
            ],
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          alignment: Alignment.topLeft,
          child: isExpanded
              ? Padding(
                  padding: const EdgeInsets.only(left: 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (int i = 0; i < session.sets.length; i++)
                        Text(
                          'Set ${session.sets[i].setNumber ?? i + 1}: ${_formatSet(session.sets[i])}',
                          style: AppTextStyles.bodyMuted.copyWith(
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                    ],
                  ),
                )
              : const SizedBox(width: double.infinity, height: 0),
        ),
      ],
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

    if (parts.isEmpty) {
      return 'No metrics';
    }

    return parts.join(' x ');
  }
}
