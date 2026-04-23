class JokeEntity {
  const JokeEntity({
    required this.type,
    required this.setup,
    required this.punchline,
    required this.id,
  });

  final String type;
  final String setup;
  final String punchline;
  final int id;
}
