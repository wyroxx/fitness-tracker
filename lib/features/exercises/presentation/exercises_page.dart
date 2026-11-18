import 'package:fitness_tracker/core/ui/app_empty_state.dart';
import 'package:fitness_tracker/core/ui/app_error_state.dart';
import 'package:fitness_tracker/features/exercises/data/exercises_repository_impl.dart';
import 'package:fitness_tracker/features/exercises/presentation/widgets/exercise_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ExercisesPage extends ConsumerWidget {
  final int muscleGroupId;
  final String title;

  const ExercisesPage({
    super.key,
    required this.muscleGroupId,
    required this.title,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exercisesAsync = ref.watch(exercisesProvider(muscleGroupId));
    final bottomSafeArea = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.chevron_left_rounded, size: 32),
        ),
      ),
      body: exercisesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppErrorState(
          title: 'Error loading exercises',
          onRetry: () => ref.invalidate(exercisesProvider(muscleGroupId)),
        ),
        data: (exercises) => Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
          child: exercises.isEmpty
              ? const AppEmptyState(title: 'No exercises found')
              : ListView.separated(
                  padding: EdgeInsets.only(bottom: 24 + bottomSafeArea),
                  itemBuilder: (context, index) => ExerciseCard(
                    title: exercises[index].name,
                    id: exercises[index].id,
                    description: exercises[index].description,
                  ),
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemCount: exercises.length,
                ),
        ),
      ),
    );
  }
}
