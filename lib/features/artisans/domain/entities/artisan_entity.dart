import 'package:equatable/equatable.dart';

enum Specialty { textiles, ceramica, joyeria, madera, pintura }

class ArtisanEntity extends Equatable {
  final int id;
  final String name;
  final String community;
  final Specialty specialty;
  final int yearsOfExperience;
  final String photoUrl;
  final String biography;

  const ArtisanEntity({
    required this.id,
    required this.name,
    required this.community,
    required this.specialty,
    required this.yearsOfExperience,
    required this.photoUrl,
    required this.biography,
  });

  // 🔥 REGLAS DE NEGOCIO (MUY IMPORTANTE)
  bool get isMaster => yearsOfExperience >= 10;

  String get title {
    if (yearsOfExperience >= 15) return "Gran Maestro";
    if (yearsOfExperience >= 10) return "Maestro Artesano";
    if (yearsOfExperience >= 5) return "Artesano Experto";
    return "Aprendiz";
  }

  @override
  List<Object?> get props => [id, name, specialty, yearsOfExperience];
}