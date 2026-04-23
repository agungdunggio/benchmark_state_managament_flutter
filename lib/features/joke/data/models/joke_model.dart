import 'package:riverpod_state_management_test/features/joke/domain/entities/joke_entity.dart';

class JokeModel extends JokeEntity {
  const JokeModel({
    required super.type,
    required super.setup,
    required super.punchline,
    required super.id,
  });

  factory JokeModel.fromJson(Map<String, Object?> json) {
    return JokeModel(
      type: json['type']! as String,
      setup: json['setup']! as String,
      punchline: json['punchline']! as String,
      id: json['id']! as int,
    );
  }
}
