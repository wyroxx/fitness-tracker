import 'package:fitness_tracker/app/theme/app_colors.dart';
import 'package:fitness_tracker/app/theme/app_text_styles.dart';
import 'package:fitness_tracker/core/ui/primary_button.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_session.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_set.dart';
import 'package:fitness_tracker/features/workout_editor/presentation/widgets/set_card.dart';
import 'package:material_ui/material_ui.dart';

Future<WorkoutSession?> showSetsDialog(
  BuildContext context,
  String title,
  int id,
) async {
  return showDialog<WorkoutSession?>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.33),
    builder: (context) => _SetsDialog(title: title, workoutTypeId: id),
  );
}

class _SetsDialog extends StatefulWidget {
  final String title;
  final int workoutTypeId;

  const _SetsDialog({required this.title, required this.workoutTypeId});

  @override
  State<_SetsDialog> createState() => _SetsDialogState();
}

class _SetsDialogState extends State<_SetsDialog> {
  static const int _minSets = 2;
  static const int _maxSets = 6;
  late final List<SetControllers> _sets;

  int _setCount = _minSets;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    _sets = List.generate(_minSets, (_) => SetControllers());
  }

  @override
  void dispose() {
    for (final set in _sets) {
      set.dispose();
    }
    super.dispose();
  }

  void _addSet() {
    if (_setCount >= _maxSets) {
      return;
    }

    setState(() {
      _sets.add(SetControllers());
      _setCount++;
    });
  }

  void _save() {
    for (final (index, controllers) in _sets.indexed) {
      final error = controllers.validationError;
      if (error != null) {
        setState(() => _validationError = 'Set ${index + 1}: $error');
        return;
      }
    }

    final sets = _sets
        .map((controllers) => controllers.toWorkoutSet())
        .nonNulls
        .toList();

    if (sets.isEmpty) {
      return;
    }

    final session = WorkoutSession(
      exerciseTitle: widget.title,
      sets: sets,
      workoutTypeId: widget.workoutTypeId,
    );
    Navigator.pop(context, session);
  }

  @override
  Widget build(BuildContext context) {
    final canAddSet = _setCount < _maxSets;

    return Dialog(
      backgroundColor: AppColors.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.title, style: AppTextStyles.sectionTitle),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, color: AppColors.primary),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Flexible(
              child: SingleChildScrollView(
                child: Column(children: _buildSetRows()),
              ),
            ),
            if (_validationError != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  _validationError!,
                  style: AppTextStyles.body.copyWith(color: Colors.red),
                ),
              ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: canAddSet ? _addSet : null,
                  child: Text(
                    'Add set',
                    style: AppTextStyles.textButton.copyWith(
                      color: canAddSet ? AppColors.primary : Colors.black38,
                    ),
                  ),
                ),
                const SizedBox(width: 50),
                PrimaryButton(
                  text: 'Save',
                  width: 72,
                  height: 38,
                  onPressed: _save,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSetRows() {
    final rows = <Widget>[];

    for (int firstIndex = 1; firstIndex <= _setCount; firstIndex += 2) {
      final secondIndex = firstIndex + 1;

      rows.add(
        Padding(
          padding: EdgeInsets.only(bottom: secondIndex < _setCount ? 10 : 0),
          child: Row(
            children: [
              Expanded(
                child: SetCard(
                  key: ValueKey(firstIndex),
                  index: firstIndex,
                  weightController: _sets[firstIndex - 1].weight,
                  repsController: _sets[firstIndex - 1].reps,
                ),
              ),
              if (secondIndex <= _setCount) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: SetCard(
                    key: ValueKey(secondIndex),
                    index: secondIndex,
                    weightController: _sets[secondIndex - 1].weight,
                    repsController: _sets[secondIndex - 1].reps,
                  ),
                ),
              ] else
                const Spacer(),
            ],
          ),
        ),
      );
    }

    return rows;
  }
}

class SetControllers {
  final weight = TextEditingController();
  final reps = TextEditingController();

  double? get _weightValue =>
      double.tryParse(weight.text.trim().replaceAll(',', '.'));

  int? get _repsValue => int.tryParse(reps.text.trim());

  String? get validationError {
    final weightValue = _weightValue;
    if (weight.text.trim().isNotEmpty &&
        (weightValue == null ||
            !weightValue.isFinite ||
            weightValue < 0 ||
            weightValue > 500)) {
      return 'Weight must be between 0 and 500 kg';
    }

    final repsValue = _repsValue;
    if (reps.text.trim().isNotEmpty &&
        (repsValue == null || repsValue < 0 || repsValue > 100)) {
      return 'Reps must be a whole number between 0 and 100';
    }
    return null;
  }

  WorkoutSet? toWorkoutSet() {
    final error = validationError;
    if (error != null) {
      throw FormatException(error);
    }

    final weightValue = _weightValue;
    final repsValue = _repsValue;

    if (weightValue == null && repsValue == null) {
      return null;
    }

    return WorkoutSet(reps: repsValue, weight: weightValue);
  }

  void dispose() {
    weight.dispose();
    reps.dispose();
  }
}
