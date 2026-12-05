import 'package:material_ui/material_ui.dart';
import '../models/health_profile.dart';
import '../models/organ_models.dart';

class PriorityOrganRecommendation {
  const PriorityOrganRecommendation({
    required this.organ,
    required this.reasons,
    required this.score,
  });

  final OrganInfo organ;
  final List<String> reasons;
  final int score;
}

class TailoredExerciseRecommendation {
  const TailoredExerciseRecommendation({
    required this.organ,
    required this.exercise,
    required this.whyRecommended,
    this.safetyTip,
  });

  final OrganInfo organ;
  final OrganExercise exercise;
  final String whyRecommended;
  final String? safetyTip;

  String get completionKey => '${organ.id}::${exercise.name}';
}

class TailoredFruitRecommendation {
  const TailoredFruitRecommendation({
    required this.name,
    required this.imageKey,
    required this.keyNutrients,
    required this.reason,
    required this.servingTip,
    this.interactionNote,
  });

  final String name;
  final String imageKey;
  final String keyNutrients;
  final String reason;
  final String servingTip;
  final String? interactionNote;
}

class ScreeningReminder {
  const ScreeningReminder({
    required this.title,
    required this.cadence,
    required this.reason,
    required this.icon,
  });

  final String title;
  final String cadence;
  final String reason;
  final IconData icon;
}

class PersonalizedPlan {
  const PersonalizedPlan({
    required this.priorityOrgans,
    required this.tailoredExercises,
    required this.tailoredFruits,
    required this.screenings,
    required this.safetyAlerts,
    required this.detectedCustomKeywords,
  });

  final List<PriorityOrganRecommendation> priorityOrgans;
  final List<TailoredExerciseRecommendation> tailoredExercises;
  final List<TailoredFruitRecommendation> tailoredFruits;
  final List<ScreeningReminder> screenings;
  final List<String> safetyAlerts;
  final List<String> detectedCustomKeywords;
}

class PersonalizationEngine {
  static const List<HealthConditionOption> conditionsCatalog = [
    HealthConditionOption(
      id: 'hypertension',
      label: 'High Blood Pressure',
      icon: Icons.favorite_rounded,
      targetOrganIds: ['heart', 'blood_vessels', 'kidneys', 'adrenal_glands'],
      priorityFruitKeys: ['pomegranate', 'watermelon', 'banana', 'avocado'],
      cautionNote:
          'Limit sodium (<2,000 mg/day), avoid holding breath during strength lifts, and track resting BP.',
      exerciseTip:
          'Breathe steadily through every rep — avoid breath-holding (Valsalva) which briefly spikes BP.',
    ),
    HealthConditionOption(
      id: 'diabetes',
      label: 'Diabetes / High Blood Sugar',
      icon: Icons.bloodtype_rounded,
      targetOrganIds: ['pancreas', 'kidneys', 'eyes', 'blood_vessels', 'liver'],
      priorityFruitKeys: ['raspberry', 'blueberry', 'guava', 'cherry', 'apple'],
      cautionNote:
          'Favor whole low-glycemic fruits paired with protein/fiber over fruit juices; protect eyes & kidneys annually.',
      exerciseTip:
          'Walking 15 min right after meals lowers post-meal glucose spikes; carry a fast carb if on insulin.',
    ),
    HealthConditionOption(
      id: 'cholesterol',
      label: 'High Cholesterol',
      icon: Icons.water_drop_rounded,
      targetOrganIds: ['heart', 'blood_vessels', 'liver', 'gallbladder'],
      priorityFruitKeys: ['avocado', 'apple', 'pomegranate', 'blueberry'],
      cautionNote:
          'Boost soluble fiber (apples, oats, berries) and check grapefruit interactions if taking statins.',
      exerciseTip:
          'Consistent Zone-2 aerobic cardio + resistance training elevates protective HDL cholesterol.',
    ),
    HealthConditionOption(
      id: 'asthma',
      label: 'Asthma / Breathing Issues',
      icon: Icons.air_rounded,
      targetOrganIds: ['lungs', 'trachea_bronchi', 'diaphragm', 'nose_sinuses'],
      priorityFruitKeys: ['apple', 'tomato', 'blueberry', 'kiwi'],
      cautionNote:
          'Warm up gently before cardio, avoid outdoor smog peaks, and keep prescribed rescue inhaler accessible.',
      exerciseTip:
          'Use nasal warm-ups and pursed-lip exhalations to prevent exercise-induced airway tightness.',
    ),
    HealthConditionOption(
      id: 'gerd',
      label: 'Acid Reflux / GERD',
      icon: Icons.local_fire_department_rounded,
      targetOrganIds: ['esophagus', 'stomach', 'diaphragm', 'larynx'],
      priorityFruitKeys: ['banana', 'cantaloupe', 'pear', 'papaya'],
      cautionNote:
          'Finish dinner 3 hrs before bed, favor low-acid fruits (banana, melon, pear), and avoid heavy bending right after meals.',
      exerciseTip:
          'Wait 90 min after meals before floor/core exercises; upright post-meal walking eases reflux.',
    ),
    HealthConditionOption(
      id: 'thyroid',
      label: 'Thyroid Disorder',
      icon: Icons.bolt_rounded,
      targetOrganIds: ['thyroid', 'pituitary', 'heart', 'bones_marrow'],
      priorityFruitKeys: ['strawberry', 'apple', 'almond', 'blueberry'],
      cautionNote:
          'Take levothyroxine on an empty stomach 30–60 min before coffee/breakfast; avoid high-dose kelp/iodine pills.',
      exerciseTip:
          'Pace cardio gently if hyperthyroid until heart rate stabilizes; resistance training boosts hypothyroid metabolism.',
    ),
    HealthConditionOption(
      id: 'fatty_liver',
      label: 'Fatty Liver / Liver Care',
      icon: Icons.science_rounded,
      targetOrganIds: ['liver', 'gallbladder', 'pancreas'],
      priorityFruitKeys: ['blueberry', 'apple', 'grapefruit', 'pear'],
      cautionNote:
          'Avoid sugary drinks and alcohol; losing 7–10% weight steadily can reverse early fatty liver.',
      exerciseTip:
          'Combining brisk cardio + full-body strength directly mobilizes liver fat even before scale changes.',
    ),
    HealthConditionOption(
      id: 'kidney_care',
      label: 'Kidney Stones / Kidney Care',
      icon: Icons.opacity_rounded,
      targetOrganIds: ['kidneys', 'urinary_bladder', 'blood_vessels'],
      priorityFruitKeys: ['lemon', 'blueberry', 'apple', 'grape'],
      cautionNote:
          'Avoid frequent NSAIDs (ibuprofen/naproxen); add lemon citrate for stones. Confirm fluid/potassium targets if CKD.',
      exerciseTip:
          'Hydrate before and after exercise to prevent concentrated urine (unless fluid-restricted by your nephrologist).',
    ),
    HealthConditionOption(
      id: 'migraine',
      label: 'Migraines / Headaches',
      icon: Icons.psychology_rounded,
      targetOrganIds: ['brain', 'eyes', 'spinal_cord', 'pineal_gland'],
      priorityFruitKeys: ['avocado', 'walnut', 'blueberry', 'cherry'],
      cautionNote:
          'Keep steady sleep & meal schedules, hydrate consistently, and log personal triggers in Health Log.',
      exerciseTip:
          'Warm up gradually — sudden intense exertion can trigger vascular headaches; gentle aerobic walks reduce frequency.',
    ),
    HealthConditionOption(
      id: 'spine_back',
      label: 'Back / Spine / Sciatica',
      icon: Icons.accessibility_new_rounded,
      targetOrganIds: ['spinal_cord', 'bones_marrow', 'diaphragm'],
      priorityFruitKeys: ['cherry', 'pineapple', 'avocado'],
      cautionNote:
          'Avoid heavy rounded-back lifting and prolonged unbroken sitting; seek urgent care for leg weakness or numbness.',
      exerciseTip:
          'Stay strictly within pain-free range; prioritize neutral-spine Bird-Dog & Cat-Cow stabilization.',
    ),
    HealthConditionOption(
      id: 'bone_joint',
      label: 'Bone / Joint / Osteoporosis',
      icon: Icons.directions_walk_rounded,
      targetOrganIds: ['bones_marrow', 'spinal_cord', 'skin'],
      priorityFruitKeys: ['fig', 'plum', 'orange', 'apricot'],
      cautionNote:
          'Pair adequate protein, food calcium, and lab-guided Vitamin D with balance training to prevent falls.',
      exerciseTip:
          'Skip high-impact jumping if osteoporotic or arthritic; focus on slow controlled resistance and balance.',
    ),
    HealthConditionOption(
      id: 'digestive_ibs',
      label: 'Digestive / IBS / Constipation',
      icon: Icons.restaurant_rounded,
      targetOrganIds: ['large_intestine', 'small_intestine', 'stomach', 'appendix'],
      priorityFruitKeys: ['kiwi', 'papaya', 'plum', 'blueberry', 'dragonfruit'],
      cautionNote:
          '2 green kiwis/day + gradual soluble fiber + water gently support comfortable bowel transit.',
      exerciseTip:
          'Morning walking and gentle supine twists stimulate natural colonic motility.',
    ),
    HealthConditionOption(
      id: 'sleep_insomnia',
      label: 'Sleep Issues / Insomnia',
      icon: Icons.bedtime_rounded,
      targetOrganIds: ['pineal_gland', 'brain', 'adrenal_glands', 'pituitary'],
      priorityFruitKeys: ['cherry', 'kiwi', 'walnut', 'banana'],
      cautionNote:
          'Get 10 min morning outdoor daylight, cut caffeine 8–10 hrs before bed, and dim screens 90 min nightly.',
      exerciseTip:
          'Finish vigorous exercise at least 2–3 hrs before bedtime; use 4-7-8 breathing in dim light.',
    ),
    HealthConditionOption(
      id: 'stress_anxiety',
      label: 'High Stress / Anxiety',
      icon: Icons.spa_rounded,
      targetOrganIds: ['adrenal_glands', 'brain', 'heart', 'diaphragm'],
      priorityFruitKeys: ['orange', 'avocado', 'banana', 'blueberry'],
      cautionNote:
          'Daily nervous-system down-regulation lowers chronic cortisol protecting heart, gut, and sleep.',
      exerciseTip:
          'Extended-exhale Physiological Sighs and daylight nature walks measurably lower salivary cortisol.',
    ),
    HealthConditionOption(
      id: 'eye_strain',
      label: 'Eye Strain / Dry Eyes',
      icon: Icons.visibility_rounded,
      targetOrganIds: ['eyes', 'brain'],
      priorityFruitKeys: ['blueberry', 'mango', 'orange'],
      cautionNote:
          'Follow the 20-20-20 screen rule, blink fully, and wear UV400 sunglasses outdoors.',
      exerciseTip:
          'Pair hourly posture resets with 20-second distant gaze breaks.',
    ),
    HealthConditionOption(
      id: 'heart_care',
      label: 'Heart / Arrhythmia History',
      icon: Icons.monitor_heart_rounded,
      targetOrganIds: ['heart', 'blood_vessels', 'lungs'],
      priorityFruitKeys: ['pomegranate', 'blueberry', 'avocado', 'grape'],
      cautionNote:
          'Clear exercise intensity with your cardiologist; stop immediately for chest pressure, dizziness, or unusual breathlessness.',
      exerciseTip:
          'Stay in conversational aerobic intensity and include 5-min warm-up and cool-down phases.',
    ),
    HealthConditionOption(
      id: 'prostate_urinary',
      label: 'Prostate / Urinary Care',
      icon: Icons.male_rounded,
      targetOrganIds: ['prostate', 'urinary_bladder', 'kidneys', 'seminal_vesicles'],
      priorityFruitKeys: ['tomato', 'pomegranate', 'cranberry', 'watermelon'],
      cautionNote:
          'Avoid oral cold decongestants if experiencing weak stream; discuss personalized PSA screening at 45–50+.',
      onlyForSex: BiologicalSex.male,
      exerciseTip:
          'Daily Kegel pelvic-floor control + brisk walking directly ease urinary frequency and support pelvic blood flow.',
    ),
    HealthConditionOption(
      id: 'pcos_hormonal',
      label: 'PCOS / Menstrual / Hormonal Care',
      icon: Icons.female_rounded,
      targetOrganIds: ['ovaries', 'uterus', 'mammary_glands', 'thyroid', 'pancreas'],
      priorityFruitKeys: ['blueberry', 'avocado', 'raspberry', 'orange', 'pomegranate'],
      cautionNote:
          'Pair low-glycemic fruits with protein/fats for insulin-ovarian balance; never normalize severe period pain.',
      onlyForSex: BiologicalSex.female,
      exerciseTip:
          'Progressive strength training 3x/week directly improves insulin sensitivity and ovarian hormone balance.',
    ),
  ];

  static List<HealthConditionOption> conditionsForSex(BiologicalSex sex) {
    return conditionsCatalog
        .where((c) => c.onlyForSex == null || c.onlyForSex == sex)
        .toList(growable: false);
  }

  static HealthConditionOption? conditionById(String id) {
    for (final c in conditionsCatalog) {
      if (c.id == id) return c;
    }
    return null;
  }

  // Free-text keyword parser matching user-typed health history to exact organs
  static const Map<String, (String label, List<String> organIds)> _keywordMap = {
    'sinus': ('Sinus history', ['nose_sinuses', 'lungs']),
    'allergy': ('Allergies', ['nose_sinuses', 'skin', 'lymph_nodes']),
    'allergies': ('Allergies', ['nose_sinuses', 'skin', 'lymph_nodes']),
    'gallstone': ('Gallstone history', ['gallbladder', 'liver']),
    'gallbladder': ('Gallbladder history', ['gallbladder', 'liver']),
    'ulcer': ('Ulcer / Gastritis', ['stomach', 'esophagus']),
    'gastritis': ('Gastritis', ['stomach']),
    'anemia': ('Anemia / Low Iron', ['bones_marrow', 'spleen', 'tongue_oral']),
    'iron': ('Iron / Blood health', ['bones_marrow', 'spleen']),
    'tinnitus': ('Ear ringing / Tinnitus', ['ears', 'brain']),
    'vertigo': ('Vertigo / Balance', ['ears', 'brain']),
    'hearing': ('Hearing care', ['ears']),
    'eczema': ('Eczema / Skin care', ['skin']),
    'psoriasis': ('Psoriasis / Skin care', ['skin', 'lymph_nodes']),
    'acne': ('Skin / Acne care', ['skin', 'ovaries']),
    'snoring': ('Snoring / Airway', ['larynx', 'tongue_oral', 'nose_sinuses', 'lungs']),
    'apnea': ('Sleep apnea', ['lungs', 'heart', 'brain', 'tongue_oral']),
    'varicose': ('Varicose veins', ['blood_vessels']),
    'clot': ('Clot / Vascular history', ['blood_vessels', 'lungs']),
    'uti': ('Recurrent UTI', ['urinary_bladder', 'kidneys']),
    'bladder': ('Bladder care', ['urinary_bladder', 'kidneys']),
    'fibroid': ('Uterine fibroids', ['uterus', 'bones_marrow']),
    'endometriosis': ('Endometriosis', ['uterus', 'ovaries', 'fallopian_tubes']),
    'breast': ('Breast health', ['mammary_glands', 'lymph_nodes']),
    'prostate': ('Prostate health', ['prostate', 'urinary_bladder']),
    'testicle': ('Testicular care', ['testes', 'epididymis_vas']),
    'knee': ('Joint / Knee care', ['bones_marrow', 'spinal_cord']),
    'arthritis': ('Arthritis / Joints', ['bones_marrow', 'spinal_cord']),
    'neck': ('Neck / Cervical care', ['spinal_cord', 'thyroid']),
    'hoarse': ('Voice / Larynx care', ['larynx', 'esophagus']),
    'voice': ('Voice / Larynx care', ['larynx']),
    'fatigue': ('Fatigue workup', ['thyroid', 'adrenal_glands', 'bones_marrow', 'pineal_gland']),
    'spleen': ('Spleen history', ['spleen', 'lymph_nodes']),
    'appendix': ('Appendix history', ['appendix', 'large_intestine']),
    'colon': ('Colon / Gut care', ['large_intestine', 'small_intestine']),
    'celiac': ('Celiac / Gluten', ['small_intestine', 'bones_marrow']),
    'crohn': ('IBD / Crohn’s', ['small_intestine', 'large_intestine']),
    'smoke': ('Smoking recovery', ['lungs', 'trachea_bronchi', 'heart', 'urinary_bladder']),
    'alcohol': ('Liver protection', ['liver', 'pancreas', 'heart']),
  };

  // Extra custom condition-tailored exercises beyond the core organ atlas!
  static const Map<String, (String organId, OrganExercise exercise)>
      _bonusConditionExercises = {
    'hypertension': (
      'blood_vessels',
      OrganExercise(
        name: 'Isometric Wall Sit (BP-Lowering Protocol)',
        category: 'Strength',
        durationSeconds: 180,
        frequency: '3 days/week',
        difficulty: 'Moderate',
        benefit:
            '2023 British Journal of Sports Medicine meta-analysis ranked isometric wall sits among the most effective exercises for lowering resting systolic blood pressure.',
        steps: [
          'Lean your back smoothly against a sturdy wall with feet shoulder-width apart ~2 feet forward.',
          'Slide down gently to a comfortable partial squat (thighs slightly above parallel — no knee pain).',
          'Hold for 30–45 seconds while BREATHING CONTINUOUSLY (never hold breath!), then stand and rest 60 seconds.',
          'Complete 2–3 calm rounds.',
        ],
      ),
    ),
    'diabetes': (
      'pancreas',
      OrganExercise(
        name: 'Post-Meal Seated Soleus Push-Up + Walk',
        category: 'Cardio',
        durationSeconds: 600,
        frequency: '15 min after main meals',
        difficulty: 'Beginner',
        benefit:
            'Engages slow-oxidative calf & leg fibers to clear blood glucose directly from the bloodstream without overworking pancreatic beta cells.',
        steps: [
          'If at a desk after lunch, sit with feet flat and repeatedly lift heels smoothly while keeping toes down for 3 minutes.',
          'Follow with a brisk 7-minute upright walk around your home, office, or block.',
          'Sip plain water to support healthy blood viscosity.',
        ],
      ),
    ),
    'migraine': (
      'brain',
      OrganExercise(
        name: 'Suboccipital Neck & Jaw Tension Release',
        category: 'Mobility',
        durationSeconds: 150,
        frequency: 'Daily or at early tension',
        difficulty: 'Beginner',
        benefit:
            'Decompresses upper cervical nerves and jaw muscles that frequently trigger tension headaches and migraine cascades.',
        steps: [
          'Sit tall, drop shoulders away from ears, and let your tongue rest softly off the roof of the mouth.',
          'Gently tuck your chin 1 inch straight backward like making a subtle double-chin; hold 5 seconds (6 reps).',
          'Slowly tilt ear toward shoulder for 20 seconds each side while exhaling deeply.',
          'Rest closed eyes in dim light for 30 seconds.',
        ],
      ),
    ),
    'sleep_insomnia': (
      'pineal_gland',
      OrganExercise(
        name: 'Progressive Muscle Relaxation (Bedtime Scan)',
        category: 'Breathing',
        durationSeconds: 240,
        frequency: 'Nightly before sleep',
        difficulty: 'Beginner',
        benefit:
            'Signals physical safety to the brainstem and pineal circadian system to accelerate sleep onset.',
        steps: [
          'Lie comfortably in dim light on your back.',
          'Gently tense feet/calves for 4 seconds, then exhale completely and let them melt heavy for 10 seconds.',
          'Move upward smoothly: thighs -> hands/arms -> shoulders -> forehead/jaw.',
          'Finish with 6 calm slow belly breaths (4 sec in, 7 sec out).',
        ],
      ),
    ),
  };

  static PersonalizedPlan buildPlan({
    required UserHealthProfile profile,
    required BiologicalSex sex,
    required List<OrganInfo> activeOrgans,
  }) {
    final organMap = {for (final o in activeOrgans) o.id: o};
    final scores = <String, int>{};
    final reasons = <String, List<String>>{};
    final detectedKeywords = <String>{};
    final safetyAlerts = <String>{};

    void addMatch(String organId, int weight, String reason) {
      if (!organMap.containsKey(organId)) return;
      scores[organId] = (scores[organId] ?? 0) + weight;
      final list = reasons.putIfAbsent(organId, () => <String>[]);
      if (!list.contains(reason)) list.add(reason);
    }

    // 1. Selected health conditions
    final activeConditions = <HealthConditionOption>[];
    for (final cid in profile.selectedConditionIds) {
      final cond = conditionById(cid);
      if (cond == null) continue;
      if (cond.onlyForSex != null && cond.onlyForSex != sex) continue;
      activeConditions.add(cond);
      safetyAlerts.add(cond.cautionNote);
      for (int i = 0; i < cond.targetOrganIds.length; i++) {
        addMatch(
          cond.targetOrganIds[i],
          10 - i.clamp(0, 4),
          'Matches your condition: ${cond.label}',
        );
      }
    }

    // 2. Free-text custom health history keyword parsing
    final lowerCustom = profile.customHealthHistory.toLowerCase();
    if (lowerCustom.trim().isNotEmpty) {
      for (final entry in _keywordMap.entries) {
        if (lowerCustom.contains(entry.key)) {
          detectedKeywords.add(entry.value.$1);
          for (final oid in entry.value.$2) {
            addMatch(
              oid,
              8,
              'Matched from your health notes ("${entry.value.$1}")',
            );
          }
        }
      }
    }

    // 3. BMI, Sleep, Smoking, Activity & Age/Sex profile intelligence
    final bmi = profile.bmi;
    if (bmi != null && bmi >= 25.0) {
      addMatch('heart', 4, 'BMI ${bmi.toStringAsFixed(1)} — cardiometabolic care');
      addMatch('liver', 4, 'BMI ${bmi.toStringAsFixed(1)} — fatty liver prevention');
      addMatch('pancreas', 4, 'BMI ${bmi.toStringAsFixed(1)} — insulin sensitivity focus');
    } else if (bmi != null && bmi < 18.5) {
      addMatch('bones_marrow', 5, 'Underweight BMI — protect bone density & marrow nutrition');
      addMatch('thyroid', 4, 'Underweight BMI — thyroid & metabolic check');
    }

    if (profile.sleepHours < 6.5) {
      addMatch('pineal_gland', 6, 'Averaging ${profile.sleepHours.toStringAsFixed(1)}h sleep — circadian recovery');
      addMatch('brain', 4, 'Short sleep (<6.5h) — protect memory & glymphatic repair');
      addMatch('adrenal_glands', 4, 'Short sleep elevates next-day stress cortisol');
    }

    if (profile.smokingStatus == SmokingStatus.current ||
        profile.smokingStatus == SmokingStatus.former) {
      final tag = profile.smokingStatus == SmokingStatus.current
          ? 'Smoking exposure — airway & vascular priority'
          : 'Former smoker — lung & vascular recovery care';
      addMatch('lungs', 7, tag);
      addMatch('trachea_bronchi', 5, tag);
      addMatch('blood_vessels', 5, tag);
      addMatch('urinary_bladder', 4, tag);
      if (profile.smokingStatus == SmokingStatus.current) {
        safetyAlerts.add(
          'Quitting smoking rapidly improves airway cilia, lowers heart-attack risk within 1 year, and cuts bladder & lung cancer risk.',
        );
      }
    }

    if (profile.activityLevel == ActivityLevel.sedentary) {
      addMatch('blood_vessels', 4, 'Sedentary routine — hourly calf-pump venous return helps');
      addMatch('spinal_cord', 4, 'Desk/sedentary posture — daily spine decompression');
    }

    final age = profile.age;
    if (age != null) {
      if (age >= 45) {
        addMatch('heart', 3, 'Age $age preventive cardiovascular focus');
        addMatch('large_intestine', 4, 'Age 45+ colorectal screening milestone');
      }
      if (sex == BiologicalSex.male && age >= 45) {
        addMatch('prostate', 5, 'Male age 45+ prostate wellness & screening check');
      }
      if (sex == BiologicalSex.female && age >= 40) {
        addMatch('mammary_glands', 5, 'Female age 40+ breast screening awareness');
      }
      if (sex == BiologicalSex.female && age >= 45) {
        addMatch('bones_marrow', 4, 'Perimenopause/menopause bone density protection');
      }
    }

    // Fallback default priority organs if brand-new empty profile
    if (scores.isEmpty) {
      addMatch('heart', 5, 'Core daily cardiovascular pillar');
      addMatch('brain', 4, 'Daily cognitive & sleep vitality');
      addMatch('lungs', 4, 'Oxygenation & breath resilience');
      addMatch('liver', 3, 'Metabolic & detox balance');
      addMatch(
        sex == BiologicalSex.male ? 'prostate' : 'uterus',
        3,
        '${sex.label}-specific preventive wellness',
      );
    }

    final sortedIds = scores.keys.toList()
      ..sort((a, b) => scores[b]!.compareTo(scores[a]!));

    final priorityOrgans = sortedIds.take(8).map((id) {
      return PriorityOrganRecommendation(
        organ: organMap[id]!,
        reasons: reasons[id]!,
        score: scores[id]!,
      );
    }).toList();

    // 4. Tailored Exercises (condition bonus exercises + matched organ exercises)
    final exercises = <TailoredExerciseRecommendation>[];
    final seenExerciseNames = <String>{};

    // Determine global profile exercise safety tips
    final extraSafetyTips = <String>[];
    for (final c in activeConditions) {
      if (c.exerciseTip != null) extraSafetyTips.add(c.exerciseTip!);
    }
    final zone2 = profile.zone2HeartRateRange;
    if (zone2 != null) {
      extraSafetyTips.add(
        'Your estimated comfortable aerobic Zone-2 heart rate: ${zone2.$1}–${zone2.$2} bpm.',
      );
    }

    // Add bonus condition-specific exercises first
    for (final cond in activeConditions) {
      final bonus = _bonusConditionExercises[cond.id];
      if (bonus != null && organMap.containsKey(bonus.$1)) {
        final organ = organMap[bonus.$1]!;
        if (seenExerciseNames.add(bonus.$2.name)) {
          exercises.add(
            TailoredExerciseRecommendation(
              organ: organ,
              exercise: bonus.$2,
              whyRecommended: 'Targeted specifically for ${cond.label}',
              safetyTip: cond.exerciseTip,
            ),
          );
        }
      }
    }

    // Add top exercises from priority organs
    for (final rec in priorityOrgans) {
      for (final ex in rec.organ.exercises) {
        if (exercises.length >= 8) break;
        if (!seenExerciseNames.add(ex.name)) continue;
        String? tip;
        if (profile.selectedConditionIds.contains('hypertension') &&
            ex.category == 'Strength') {
          tip = 'Exhale smoothly on effort — avoid holding breath (BP safety).';
        } else if (profile.selectedConditionIds.contains('diabetes') &&
            ex.category == 'Cardio') {
          tip = 'Great right after meals; monitor glucose if using insulin.';
        } else if (profile.selectedConditionIds.contains('bone_joint') &&
            ex.difficulty != 'Beginner') {
          tip = 'Keep movements low-impact and controlled to protect joints.';
        } else if (zone2 != null && ex.category == 'Cardio') {
          tip = 'Aim for Zone-2 pace (~${zone2.$1}–${zone2.$2} bpm).';
        }
        exercises.add(
          TailoredExerciseRecommendation(
            organ: rec.organ,
            exercise: ex,
            whyRecommended: rec.reasons.first,
            safetyTip: tip,
          ),
        );
      }
      if (exercises.length >= 8) break;
    }

    // 5. Tailored Fruits with smart medication/condition interaction alerts
    final lowerMeds = profile.currentMedications.toLowerCase();
    final hasStatinOrCcb = lowerMeds.contains('statin') ||
        lowerMeds.contains('amlodipine') ||
        lowerMeds.contains('nifedipine') ||
        lowerMeds.contains('diltiazem') ||
        profile.selectedConditionIds.contains('cholesterol');
    final hasKidneyCare = profile.selectedConditionIds.contains('kidney_care');
    final hasGerd = profile.selectedConditionIds.contains('gerd');

    final fruits = <TailoredFruitRecommendation>[];
    final seenFruitKeys = <String>{};

    for (final rec in priorityOrgans) {
      for (final f in rec.organ.fruits) {
        if (fruits.length >= 6) break;
        if (!seenFruitKeys.add(f.imageKey)) continue;

        String? interaction;
        if (f.imageKey == 'grapefruit' && hasStatinOrCcb) {
          interaction =
              'Medication check: Grapefruit interacts with several statins & BP drugs — confirm with your pharmacist or choose apples/berries instead.';
        } else if (hasKidneyCare &&
            (f.imageKey == 'banana' || f.imageKey == 'avocado' || f.imageKey == 'orange')) {
          interaction =
              'Kidney note: If you have Stage 3–5 CKD, confirm your personal potassium limit with your doctor.';
        } else if (hasGerd &&
            (f.imageKey == 'tomato' || f.imageKey == 'orange' || f.imageKey == 'lemon' || f.imageKey == 'grapefruit')) {
          interaction =
              'Reflux note: Citrus/tomatoes can trigger heartburn in active GERD — pair with meals or favor bananas/pears/melon.';
        }

        fruits.add(
          TailoredFruitRecommendation(
            name: f.name,
            imageKey: f.imageKey,
            keyNutrients: f.keyNutrients,
            reason: 'Supports ${rec.organ.name} (${rec.reasons.first})',
            servingTip: f.servingTip,
            interactionNote: interaction,
          ),
        );
      }
      if (fruits.length >= 6) break;
    }

    // 6. Preventive Screenings based on Age, Sex & Conditions
    final screenings = <ScreeningReminder>[
      const ScreeningReminder(
        title: 'Blood Pressure & Annual Wellness Check',
        cadence: 'At least annually (more often if elevated)',
        reason: 'Protects heart, brain, blood vessels & kidneys silently.',
        icon: Icons.favorite_outline_rounded,
      ),
    ];

    if (age == null || age >= 20) {
      screenings.add(
        const ScreeningReminder(
          title: 'Fasting Lipid Panel & HbA1c / Blood Glucose',
          cadence: 'Every 1–3 years (annually if risk factors/diabetes)',
          reason: 'Tracks LDL cholesterol and early insulin resistance.',
          icon: Icons.science_outlined,
        ),
      );
    }
    if (age != null && age >= 45) {
      screenings.add(
        const ScreeningReminder(
          title: 'Colorectal Cancer Screening (Colonoscopy or FIT)',
          cadence: 'Starting at age 45 per USPSTF guidelines',
          reason: 'Prevents colorectal cancer by catching benign polyps early.',
          icon: Icons.medical_information_outlined,
        ),
      );
    }
    if (sex == BiologicalSex.male && age != null && age >= 45) {
      screenings.add(
        const ScreeningReminder(
          title: 'Prostate Health & Shared PSA Discussion',
          cadence: 'Discuss with doctor from age 45–50',
          reason: 'Individualized early detection based on family history & baseline PSA.',
          icon: Icons.male_rounded,
        ),
      );
    }
    if (sex == BiologicalSex.female && (age == null || (age >= 21 && age <= 65))) {
      screenings.add(
        const ScreeningReminder(
          title: 'Cervical Screening (Pap / HPV Test)',
          cadence: 'Every 3–5 years (ages 21–65)',
          reason: 'Prevents >90% of cervical cancer.',
          icon: Icons.female_rounded,
        ),
      );
    }
    if (sex == BiologicalSex.female && age != null && age >= 40) {
      screenings.add(
        const ScreeningReminder(
          title: 'Screening Mammogram',
          cadence: 'Every 1–2 years starting at age 40',
          reason: 'Localized early breast cancer detection yields ~99% 5-yr survival.',
          icon: Icons.health_and_safety_outlined,
        ),
      );
    }
    if (sex == BiologicalSex.female && age != null && age >= 65) {
      screenings.add(
        const ScreeningReminder(
          title: 'DEXA Bone Mineral Density Scan',
          cadence: 'Age 65+ (or earlier with fracture risk)',
          reason: 'Catches osteopenia/osteoporosis early to prevent fractures.',
          icon: Icons.accessibility_new_rounded,
        ),
      );
    }
    if (profile.selectedConditionIds.contains('diabetes')) {
      screenings.add(
        const ScreeningReminder(
          title: 'Annual Dilated Eye Exam & Urine Albumin (uACR)',
          cadence: 'Every 12 months',
          reason: 'Essential microvascular check for diabetic eye & kidney protection.',
          icon: Icons.visibility_outlined,
        ),
      );
    }
    if (profile.smokingStatus != SmokingStatus.never &&
        age != null &&
        age >= 50) {
      screenings.add(
        const ScreeningReminder(
          title: 'Discuss Low-Dose Lung CT Screening',
          cadence: 'Annual eligibility check (age 50–80 with smoking history)',
          reason: 'Early-stage lung screening saves lives for eligible smokers/former smokers.',
          icon: Icons.air_rounded,
        ),
      );
    }

    if (profile.allergies.trim().isNotEmpty) {
      safetyAlerts.add(
        'Recorded Allergies: ${profile.allergies.trim()} — always verify before taking any medicine or new food.',
      );
    }

    return PersonalizedPlan(
      priorityOrgans: priorityOrgans,
      tailoredExercises: exercises,
      tailoredFruits: fruits,
      screenings: screenings,
      safetyAlerts: safetyAlerts.toList(),
      detectedCustomKeywords: detectedKeywords.toList()..sort(),
    );
  }
}
