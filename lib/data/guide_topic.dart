import 'package:equatable/equatable.dart';

class GuideTopic extends Equatable {
  const GuideTopic({
    required this.id,
    required this.category,
    required this.title,
    required this.steps,
    required this.warnings,
    required this.whenToCallAmbulance,
    required this.image,
    required this.source,
  });

  final String id, category, title, whenToCallAmbulance, image, source;
  final List<String> steps, warnings;

  factory GuideTopic.fromMap(Map<dynamic, dynamic> m) => GuideTopic(
    id: m['id'] as String,
    category: m['category'] as String,
    title: m['title'] as String,
    steps: List<String>.from(m['steps'] as List),
    warnings: List<String>.from(m['warnings'] as List),
    whenToCallAmbulance: m['whenToCallAmbulance'] as String,
    image: m['image'] as String? ?? '',
    source: m['source'] as String,
  );

  @override
  List<Object?> get props => [
    id,
    category,
    title,
    steps,
    warnings,
    whenToCallAmbulance,
    image,
    source,
  ];
}