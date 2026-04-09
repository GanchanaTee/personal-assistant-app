class Vitamin {
  final String name;
  final String dosage;
  final String frequency;
  final String remaining;
  final String timeToEat;
  final String? imageUrl;

  const Vitamin({
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.remaining,
    required this.timeToEat,
    this.imageUrl,
  });
}
