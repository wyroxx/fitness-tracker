class WorkoutSet {
  final int? setNumber;
  final int? reps;
  final double? weight;

  const WorkoutSet({this.setNumber, required this.reps, required this.weight});

  factory WorkoutSet.fromJson(Map<String, dynamic> json) => WorkoutSet(
    setNumber: json['set_number'] as int,
    reps: json['reps'] as int?,
    weight: (json['weight'] as num?)?.toDouble(),
  );

  Map<String, dynamic> toJson({required int fallbackNumber}) => {
    'set_number': setNumber ?? fallbackNumber,
    if (reps != null) 'reps': reps,
    if (weight != null) 'weight': weight,
  };
}
