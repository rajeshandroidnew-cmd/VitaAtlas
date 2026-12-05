import 'package:material_ui/material_ui.dart';

enum BiologicalSex {
  male,
  female;

  String get label => this == BiologicalSex.male ? 'Male' : 'Female';
  IconData get icon =>
      this == BiologicalSex.male ? Icons.male_rounded : Icons.female_rounded;
}

enum OrganVisibility {
  both,
  maleOnly,
  femaleOnly,
}

enum BodySystem {
  nervous('Nervous', Icons.psychology_rounded, Color(0xFF6366F1)),
  sensory('Sensory', Icons.visibility_rounded, Color(0xFF0EA5E9)),
  cardiovascular('Cardiovascular', Icons.favorite_rounded, Color(0xFFE11D48)),
  lymphatic('Immune & Lymph', Icons.shield_rounded, Color(0xFF10B981)),
  respiratory('Respiratory', Icons.air_rounded, Color(0xFF0284C7)),
  digestive('Digestive', Icons.restaurant_rounded, Color(0xFFD97706)),
  urinary('Urinary', Icons.water_drop_rounded, Color(0xFF2563EB)),
  endocrine('Endocrine', Icons.bolt_rounded, Color(0xFF9333EA)),
  integumentarySkeletal(
    'Skin & Skeletal',
    Icons.accessibility_new_rounded,
    Color(0xFF0D9488),
  ),
  reproductive('Reproductive', Icons.spa_rounded, Color(0xFFDB2777));

  const BodySystem(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}

enum BodyRegion {
  headNeck('Head & Neck', Icons.face_rounded),
  chest('Chest', Icons.monitor_heart_rounded),
  abdomen('Abdomen', Icons.grain_rounded),
  pelvis('Pelvis', Icons.adjust_rounded),
  systemic('Whole Body', Icons.accessibility_new_rounded);

  const BodyRegion(this.label, this.icon);

  final String label;
  final IconData icon;
}

class OrganDisease {
  const OrganDisease({
    required this.name,
    required this.severity,
    required this.summary,
    required this.symptoms,
    required this.redFlags,
    required this.prevention,
  });

  final String name;
  final String severity; // 'Common', 'Chronic', 'Urgent'
  final String summary;
  final List<String> symptoms;
  final String redFlags;
  final String prevention;
}

class OrganFruit {
  const OrganFruit({
    required this.name,
    required this.imageKey,
    required this.keyNutrients,
    required this.benefit,
    required this.servingTip,
  });

  final String name;
  final String imageKey;
  final String keyNutrients;
  final String benefit;
  final String servingTip;
}

class OrganMedicine {
  const OrganMedicine({
    required this.drugClass,
    required this.examples,
    required this.rxStatus,
    required this.purpose,
    required this.doctorGuidance,
  });

  final String drugClass;
  final String examples;
  final String rxStatus; // 'Prescription (Rx)' or 'OTC / Doctor-Guided'
  final String purpose;
  final String doctorGuidance;
}

class OrganExercise {
  const OrganExercise({
    required this.name,
    required this.category,
    required this.durationSeconds,
    required this.frequency,
    required this.difficulty,
    required this.benefit,
    required this.steps,
  });

  final String name;
  final String category;
  final int durationSeconds;
  final String frequency;
  final String difficulty; // 'Beginner', 'Moderate', 'Active'
  final String benefit;
  final List<String> steps;

  String get formattedDuration {
    if (durationSeconds >= 60) {
      final mins = durationSeconds ~/ 60;
      final rem = durationSeconds % 60;
      return rem == 0 ? '$mins min' : '${mins}m ${rem}s';
    }
    return '$durationSeconds sec';
  }
}

class OrganInfo {
  const OrganInfo({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.latinName,
    required this.system,
    required this.region,
    required this.visibility,
    required this.mapX,
    required this.mapY,
    required this.location,
    required this.avgMetrics,
    required this.summary,
    required this.keyFunctions,
    required this.maleNote,
    required this.femaleNote,
    required this.healthyHabits,
    required this.diseases,
    required this.fruits,
    required this.nutritionTips,
    required this.avoidList,
    required this.medicines,
    required this.exercises,
    required this.imageCaption,
  });

  final String id;
  final String name;
  final String subtitle;
  final String latinName;
  final BodySystem system;
  final BodyRegion region;
  final OrganVisibility visibility;
  final double mapX; // 0.0 (left) to 1.0 (right)
  final double mapY; // 0.0 (head top) to 1.0 (feet bottom)
  final String location;
  final String avgMetrics;
  final String summary;
  final List<String> keyFunctions;
  final String maleNote;
  final String femaleNote;
  final List<String> healthyHabits;
  final List<OrganDisease> diseases;
  final List<OrganFruit> fruits;
  final List<String> nutritionTips;
  final List<String> avoidList;
  final List<OrganMedicine> medicines;
  final List<OrganExercise> exercises;
  final String imageCaption;

  bool isVisibleFor(BiologicalSex sex) {
    return switch (visibility) {
      OrganVisibility.both => true,
      OrganVisibility.maleOnly => sex == BiologicalSex.male,
      OrganVisibility.femaleOnly => sex == BiologicalSex.female,
    };
  }

  String sexNoteFor(BiologicalSex sex) =>
      sex == BiologicalSex.male ? maleNote : femaleNote;

  bool matchesQuery(String rawQuery) {
    final q = rawQuery.trim().toLowerCase();
    if (q.isEmpty) return true;
    if (name.toLowerCase().contains(q) ||
        subtitle.toLowerCase().contains(q) ||
        latinName.toLowerCase().contains(q) ||
        system.label.toLowerCase().contains(q) ||
        location.toLowerCase().contains(q) ||
        summary.toLowerCase().contains(q)) {
      return true;
    }
    for (final d in diseases) {
      if (d.name.toLowerCase().contains(q) ||
          d.summary.toLowerCase().contains(q) ||
          d.symptoms.any((s) => s.toLowerCase().contains(q))) {
        return true;
      }
    }
    for (final f in fruits) {
      if (f.name.toLowerCase().contains(q) ||
          f.keyNutrients.toLowerCase().contains(q) ||
          f.benefit.toLowerCase().contains(q)) {
        return true;
      }
    }
    for (final m in medicines) {
      if (m.drugClass.toLowerCase().contains(q) ||
          m.examples.toLowerCase().contains(q) ||
          m.purpose.toLowerCase().contains(q)) {
        return true;
      }
    }
    for (final e in exercises) {
      if (e.name.toLowerCase().contains(q) ||
          e.category.toLowerCase().contains(q) ||
          e.benefit.toLowerCase().contains(q)) {
        return true;
      }
    }
    return false;
  }
}
