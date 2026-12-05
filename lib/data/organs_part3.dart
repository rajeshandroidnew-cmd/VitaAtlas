import '../models/organ_models.dart';

const List<OrganInfo> organsPart3 = [
  // 27. THYROID GLAND
  OrganInfo(
    id: 'thyroid',
    name: 'Thyroid Gland',
    subtitle: 'Butterfly-shaped metabolic thermostat of every cell',
    latinName: 'Glandula thyroidea',
    system: BodySystem.endocrine,
    region: BodyRegion.headNeck,
    visibility: OrganVisibility.both,
    mapX: 0.50,
    mapY: 0.192,
    location: 'Lower anterior neck wrapping across the windpipe just below the Adam’s apple',
    avgMetrics: '15–25 g butterfly shape • Secretes T4, T3 & calcitonin',
    summary:
        'Using dietary iodine and selenium, the thyroid synthesizes thyroxine (T4) and triiodothyronine (T3) to set the metabolic speed of every cell—governing body temperature, heart rate, energy, mood, cholesterol clearance, and digestion.',
    keyFunctions: [
      'Regulates basal metabolic rate, oxygen consumption, and body warmth',
      'Supports heart rate rhythm, lipid clearance, and brain alertness',
      'Calcitonin secretion helping fine-tune blood calcium balance',
    ],
    maleNote:
        'Though thyroid disorders are less common in men, symptoms like unexplained fatigue, brain fog, elevated LDL cholesterol, or low libido are frequently misattributed to aging — a simple TSH blood test catches thyroid imbalance early.',
    femaleNote:
        'Women experience thyroid conditions (Hashimoto’s hypothyroidism, Graves’ hyperthyroidism, postpartum thyroiditis) 5–8x more often than men; thyroid optimization before and during pregnancy is crucial for healthy fetal brain development.',
    healthyHabits: [
      'Use modest amounts of iodized salt or seafood so iodine stays adequate (avoid massive unregulated kelp/iodine megadoses!)',
      'Pause high-dose biotin (Vitamin B7) supplements 48–72 hours before thyroid blood labs (biotin can falsely skew TSH/T4 assays)',
      'Get a baseline TSH test if experiencing persistent fatigue, weight shifts, hair thinning, or palpitations',
    ],
    diseases: [
      OrganDisease(
        name: 'Hypothyroidism (Underactive Thyroid / Hashimoto’s)',
        severity: 'Common',
        summary:
            'Slowed thyroid hormone output, most often caused by autoimmune Hashimoto’s thyroiditis.',
        symptoms: [
          'Persistent fatigue, sluggishness, and cold intolerance',
          'Dry skin, brittle hair, constipation, and modest weight gain',
          'Low mood, puffy face, or heavy irregular periods',
        ],
        redFlags:
            'Severe drowsiness, confusion, very slow pulse, and hypothermia (myxedema coma) is a life-threatening emergency.',
        prevention:
            'Adequate (not excessive) iodine and selenium intake; regular TSH checks when symptomatic or postpartum.',
      ),
      OrganDisease(
        name: 'Hyperthyroidism (Overactive Thyroid / Graves’ Disease)',
        severity: 'Chronic',
        summary:
            'Excess thyroid hormone driving metabolism into overdrive.',
        symptoms: [
          'Racing heart (palpitations), hand tremor, and anxiety/restlessness',
          'Unexplained weight loss despite increased appetite',
          'Heat intolerance, sweating, frequent stools, or bulging dry eyes (Graves’)',
        ],
        redFlags:
            'High fever, very rapid irregular pulse, severe agitation, or confusion signals thyroid storm — call emergency services immediately.',
        prevention:
            'Avoid smoking (strongly worsens Graves’ eye disease) and avoid excessive iodine supplements.',
      ),
      OrganDisease(
        name: 'Thyroid Nodules & Goiter',
        severity: 'Common',
        summary:
            'Enlargement of the thyroid gland or localized lumps (>90% of thyroid nodules are benign).',
        symptoms: [
          'Visible or palpable lump at the base of the front neck',
          'Tightness when swallowing or hoarseness if large',
        ],
        redFlags:
            'Rapidly growing hard neck lump, persistent voice hoarseness, or swollen neck lymph nodes requires prompt ultrasound evaluation.',
        prevention:
            'Balanced dietary iodine and routine neck check during annual physical exams.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Strawberries & Blueberries',
        imageKey: 'strawberry',
        keyNutrients: 'Vitamin C, Polyphenols, Trace Iodine & Manganese',
        benefit:
            'Antioxidants help protect thyroid follicles from oxidative hydrogen-peroxide stress during hormone synthesis.',
        servingTip: '1 cup fresh berries daily (take >4 hours apart from morning thyroid pills if iron/calcium fortified).',
      ),
      OrganFruit(
        name: 'Apples & Pears',
        imageKey: 'apple',
        keyNutrients: 'Pectin Fiber, Quercetin, Natural Energy',
        benefit:
            'Supports healthy gut motility and LDL cholesterol clearance, both of which slow in hypothyroidism.',
        servingTip: '1 whole fruit daily with skin on.',
      ),
      OrganFruit(
        name: 'Coconut & Nuts (Brazil/Almonds)',
        imageKey: 'almond',
        keyNutrients: 'Zinc, Selenium (Brazil nuts), Healthy Fats, Magnesium',
        benefit:
            'Selenium is essential for deiodinase enzymes converting inactive T4 into active T3 hormone.',
        servingTip: 'Small handful of almonds (plus 1–2 Brazil nuts a few times weekly for selenium).',
      ),
    ],
    nutritionTips: [
      'Ensure steady moderate iodine (~150 mcg/day), selenium, zinc, and iron — all required for thyroid hormone creation',
      'Cooked cruciferous vegetables (broccoli, kale) are completely safe and healthy for thyroid patients',
    ],
    avoidList: [
      'Unregulated "thyroid support" kelp pills containing dangerous iodine megadoses',
      'Taking levothyroxine alongside coffee, calcium, or iron supplements (blocks absorption)',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Thyroid Hormone Replacement (Hypothyroidism)',
        examples: 'Levothyroxine (synthetic bioidentical T4)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Restores completely normal thyroid levels, energy, cholesterol, and heart function.',
        doctorGuidance:
            'Take on an empty stomach with plain water 30–60 minutes before breakfast/coffee, and separate 4 hours from iron or calcium.',
      ),
      OrganMedicine(
        drugClass: 'Antithyroid Medications (Hyperthyroidism)',
        examples: 'Methimazole, Propylthiouracil (PTU — preferred in 1st trimester pregnancy)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Gently blocks excess thyroid hormone synthesis to calm overactive metabolism.',
        doctorGuidance:
            'Report sudden sore throat with fever or yellowing skin immediately for urgent white-blood-cell / liver lab check.',
      ),
      OrganMedicine(
        drugClass: 'Beta-Blockers (Hyperthyroid Symptom Control)',
        examples: 'Propranolol, Atenolol',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Rapidly relieves racing pulse, hand tremor, and heat anxiety while antithyroid therapy takes effect.',
        doctorGuidance:
            'Dosed under physician guidance; review asthma history before using non-selective beta-blockers.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Metabolic Brisk Walk + Joint Mobility',
        category: 'Cardio',
        durationSeconds: 1200,
        frequency: '5 days/week',
        difficulty: 'Beginner',
        benefit:
            'Boosts resting energy expenditure, elevates mood, and eases hypothyroid joint stiffness.',
        steps: [
          'Start with 3 minutes of easy ankle, hip, and shoulder rolls.',
          'Walk briskly for 17 minutes at an energizing yet comfortable rhythm.',
          'If hyperthyroid with an elevated resting heart rate, wait until your doctor stabilizes pulse before vigorous cardio.',
        ],
      ),
      OrganExercise(
        name: 'Gentle Neck & Throat Posture Release',
        category: 'Mobility',
        durationSeconds: 120,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Releases tension in anterior neck muscles and enhances circulation around the cervical region.',
        steps: [
          'Sit tall and relax shoulders downward away from ears.',
          'Slowly tilt right ear toward right shoulder for 15 seconds, then left side.',
          'Perform 6 slow chin-tucks gliding head horizontally back to align ears over shoulders.',
        ],
      ),
    ],
    imageCaption: 'Anterior neck anatomy showing the butterfly-shaped thyroid gland straddling the trachea.',
  ),

  // 28. ADRENAL GLANDS
  OrganInfo(
    id: 'adrenal_glands',
    name: 'Adrenal Glands',
    subtitle: 'Stress-resilience, blood-pressure & electrolyte caps',
    latinName: 'Glandulae suprarenales',
    system: BodySystem.endocrine,
    region: BodyRegion.abdomen,
    visibility: OrganVisibility.both,
    mapX: 0.375,
    mapY: 0.455,
    location: 'Triangular glands perched right atop each kidney',
    avgMetrics: '4–5 g each • Outer cortex (steroids) + inner medulla (adrenaline)',
    summary:
        'Crowning both kidneys, the adrenal cortex produces cortisol (morning alertness & anti-inflammatory stress adaptation), aldosterone (sodium/potassium & blood pressure), and DHEA, while the inner medulla releases epinephrine and norepinephrine for rapid fight-or-flight focus.',
    keyFunctions: [
      'Diurnal cortisol curve peaking in early morning to wake you and tapering at night for sleep',
      'Aldosterone blood-pressure and sodium-potassium balance via the kidneys',
      'Rapid adrenaline (epinephrine) surge during physical exertion or emergencies',
    ],
    maleNote:
        'Chronic unmanaged work stress and poor sleep sustain elevated evening cortisol, driving visceral belly fat, hypertension, and suppressed testosterone; morning sunlight and structured recovery reset the HPA axis.',
    femaleNote:
        'Adrenal androgens (DHEA-S) contribute substantially to female libido, bone strength, and mood, while excess adrenal androgen production can mimic or amplify PCOS symptoms; adrenal autoimmune insufficiency (Addison’s) is also slightly more common in women.',
    healthyHabits: [
      'Get 10 minutes of natural morning daylight soon after waking to anchor a healthy morning cortisol peak',
      'Avoid high-dose caffeine after early afternoon so evening cortisol falls smoothly before bed',
      'Practice daily nervous-system decompression (walks, slow exhalation breathing, boundaries)',
    ],
    diseases: [
      OrganDisease(
        name: 'Primary Aldosteronism (Resistant Hypertension)',
        severity: 'Chronic',
        summary:
            'Overproduction of aldosterone causing stubborn high blood pressure and low blood potassium — surprisingly common and treatable!',
        symptoms: [
          'High blood pressure requiring 3+ medications or starting young',
          'Muscle cramps, weakness, or low potassium on blood tests',
          'Excessive thirst or nighttime urination',
        ],
        redFlags:
            'Severe hypertension ≥180/120 with headache, chest pain, or neurologic symptoms requires ER care.',
        prevention:
            'Ask your doctor about a simple aldosterone-to-renin ratio blood screen if you have difficult-to-control hypertension.',
      ),
      OrganDisease(
        name: 'Adrenal Insufficiency (Addison’s Disease)',
        severity: 'Urgent',
        summary:
            'Insufficient cortisol and/or aldosterone production causing severe fatigue and dangerously low blood pressure.',
        symptoms: [
          'Profound progressive fatigue, weight loss, and salt cravings',
          'Dizziness upon standing (low blood pressure) and nausea',
          'Bronze darkening of skin creases, knuckles, or gums',
        ],
        redFlags:
            'Severe vomiting, sudden fainting, abdominal pain, and confusion indicate life-threatening adrenal crisis — call emergency services for immediate IV hydrocortisone.',
        prevention:
            'Never stop long-term prescribed oral steroid pills (prednisone) abruptly — always taper under medical supervision.',
      ),
      OrganDisease(
        name: 'Cushing’s Syndrome & Pheochromocytoma',
        severity: 'Chronic',
        summary:
            'Chronic cortisol excess (Cushing’s) or rare adrenaline-secreting tumor causing dramatic blood pressure spikes.',
        symptoms: [
          'Pounding episodic palpitations, drenching sweats, pale skin & severe headache spikes (Pheo)',
          'Thin skin with easy bruising, proximal muscle weakness, purple striae, high blood sugar (Cushing’s)',
        ],
        redFlags:
            'Sudden extreme blood-pressure surge with chest pain or blinding headache warrants immediate emergency care.',
        prevention:
            'Use lowest needed dose/duration of medical steroids and evaluate episodic BP surges with plasma metanephrines.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Oranges & Guava',
        imageKey: 'orange',
        keyNutrients: 'Ultra-high Vitamin C, Potassium, Flavonoids',
        benefit:
            'Adrenal glands hold the highest Vitamin C concentration of any organ in the human body—essential for cortisol and catecholamine synthesis.',
        servingTip: '1 whole orange or fresh guava daily.',
      ),
      OrganFruit(
        name: 'Avocado',
        imageKey: 'avocado',
        keyNutrients: 'Pantothenic Acid (Vitamin B5), Magnesium, Potassium',
        benefit:
            'Vitamin B5 and magnesium support steady adrenal steroidogenesis and calm stress-driven blood pressure reactivity.',
        servingTip: '1/2 avocado with breakfast or lunch.',
      ),
      OrganFruit(
        name: 'Bananas',
        imageKey: 'banana',
        keyNutrients: 'Potassium, Vitamin B6, Magnesium',
        benefit:
            'Replenishes potassium and magnesium depleted during high-stress periods or sweaty workouts.',
        servingTip: '1 medium banana as a steady-energy snack.',
      ),
    ],
    nutritionTips: [
      'Avoid skipping meals for extreme intervals while drinking multiple coffees — blood sugar crashes force compensatory adrenaline spikes',
      'Prioritize Vitamin C, B5, magnesium, and balanced protein across meals',
    ],
    avoidList: [
      'Abruptly stopping prescribed corticosteroids (prednisone/dexamethasone) without a medical taper',
      'Excessive energy drinks and unregulated "adrenal glandular" animal-extract pills (may contain hidden steroids!)',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Physiologic Corticosteroid Replacement (Addison’s Disease)',
        examples: 'Hydrocortisone (divided morning/afternoon doses), Fludrocortisone',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Replaces missing cortisol and aldosterone accurately to restore vitality and normal blood pressure.',
        doctorGuidance:
            'Carry an emergency injectable hydrocortisone kit and medical alert ID; double/triple dose during fever/illness per endocrinologist protocol.',
      ),
      OrganMedicine(
        drugClass: 'Mineralocorticoid Receptor Antagonists (Primary Aldosteronism)',
        examples: 'Spironolactone, Eplerenone',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Blocks excess aldosterone receptors to normalize stubborn blood pressure and protect heart/kidneys.',
        doctorGuidance:
            'Requires periodic blood potassium and kidney function lab checks.',
      ),
      OrganMedicine(
        drugClass: 'Alpha-Before-Beta Blockade (Pheochromocytoma Prep)',
        examples: 'Doxazosin, Phenoxybenzamine (specialist surgical prep)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Safely blocks adrenaline surges prior to definitive endocrine surgery.',
        doctorGuidance:
            'Exclusively managed by an endocrinology and endocrine-surgery specialty team.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Physiological Sigh (Fast Cortisol Down-Shift)',
        category: 'Breathing',
        durationSeconds: 120,
        frequency: '2–3 times daily or during stress',
        difficulty: 'Beginner',
        benefit:
            'Stanford neurobiology trials show double-inhale prolonged-exhale breathing rapidly shifts autonomic tone from adrenaline to parasympathetic calm.',
        steps: [
          'Inhale steadily through the nose until lungs are ~80% full.',
          'Take a second short sharp "top-off" sniff in through the nose to expand alveoli completely.',
          'Exhale very slowly and completely through softly parted lips for 6–8 seconds.',
          'Repeat 8–10 calm cycles and notice heart rate slowing.',
        ],
      ),
      OrganExercise(
        name: 'Restorative Outdoor Nature Walk',
        category: 'Cardio',
        durationSeconds: 1200,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            '20 minutes of daylight outdoor walking measurably lowers salivary cortisol without over-taxing the adrenals.',
        steps: [
          'Step outside without checking work messages or news feeds.',
          'Walk at an easy, rhythmic pace looking toward distant greenery or sky.',
          'Finish hydrated and calm.',
        ],
      ),
    ],
    imageCaption: 'Adrenal gland perched atop the kidney showing outer cortex zones and inner medulla.',
  ),

  // 29. PINEAL GLAND
  OrganInfo(
    id: 'pineal_gland',
    name: 'Pineal Gland',
    subtitle: 'Circadian timekeeper & nighttime melatonin synthesizer',
    latinName: 'Glandula pinealis',
    system: BodySystem.endocrine,
    region: BodyRegion.headNeck,
    visibility: OrganVisibility.both,
    mapX: 0.528,
    mapY: 0.068,
    location: 'Deep center of the brain (epithalamus) behind the third ventricle',
    avgMetrics: 'Pinecone-shaped ~6–8 mm • ~150 mg • Guided by optic daylight signals',
    summary:
        'Receiving direct light-dark timing signals from the retina via the suprachiasmatic nucleus, this tiny pinecone-shaped gland secretes melatonin in darkness to orchestrate sleep onset, cellular antioxidant repair, and 24-hour circadian synchronization across every organ.',
    keyFunctions: [
      'Nighttime melatonin synthesis cued by dim evening light and suppressed by bright blue light',
      'Synchronization of peripheral organ clocks (liver, heart, pancreas, immune cells)',
      'Melatonin acts as a direct mitochondrial antioxidant during sleep recovery',
    ],
    maleNote:
        'Shift work, late-night blue-screen gaming/work, and undiagnosed sleep apnea blunt pineal melatonin rhythms in men, increasing hypertension and metabolic risk; fixed wake times restore circadian depth rapidly.',
    femaleNote:
        'Melatonin interacts closely with reproductive hormones and perimenopausal sleep shifts; keeping bedrooms cool (18–19°C / 65–67°F) and dark improves nighttime melatonin amplitude and hot-flash resilience.',
    healthyHabits: [
      'View bright outdoor sunlight within 30–60 minutes of waking to set your 16-hour melatonin countdown timer',
      'Dim overhead LEDs and enable warm night-shift screen filters 90 minutes before bedtime',
      'Sleep in complete darkness (blackout curtains or soft sleep mask)',
    ],
    diseases: [
      OrganDisease(
        name: 'Circadian Rhythm Sleep-Wake Disorders & Insomnia',
        severity: 'Common',
        summary:
            'Desynchronized melatonin timing causing delayed sleep phase, jet lag, shift-work fatigue, or fragmented sleep.',
        symptoms: [
          'Difficulty falling asleep until very late despite exhaustion',
          'Groggy mornings, daytime brain fog, or waking at 3 a.m. alert',
          'Digestive and mood swings during shift changes',
        ],
        redFlags:
            'Loud snoring with witnessed breathing pauses or severe daytime sleepiness while driving requires sleep-apnea testing.',
        prevention:
            'Consistent wake time 7 days a week, morning daylight, and dark cool evenings.',
      ),
      OrganDisease(
        name: 'Pineal Cysts (Usually Benign Incidental Findings)',
        severity: 'Common',
        summary:
            'Small fluid-filled sacs found in 1–10% of routine brain MRIs, almost always harmless.',
        symptoms: [
          'Typically zero symptoms',
          'Rarely, very large cysts (>15 mm) may cause headaches or upward-gaze difficulty',
        ],
        redFlags:
            'Sudden severe headache, nausea/vomiting, or inability to look upward (Parinaud syndrome) requires prompt neurology evaluation.',
        prevention:
            'Simple reassurance or periodic MRI follow-up only when recommended by a neurologist.',
      ),
      OrganDisease(
        name: 'Seasonal Affective & Melatonin Phase Shift',
        severity: 'Common',
        summary:
            'Winter short-daylight disruption causing prolonged morning melatonin carryover and low mood.',
        symptoms: [
          'Oversleeping, carbohydrate cravings, and afternoon energy slump in dark winter months',
          'Low winter mood lifting in spring/summer',
        ],
        redFlags:
            'Severe persistent depression or thoughts of self-harm requires immediate mental-health/crisis care.',
        prevention:
            '10,000-lux morning bright-light therapy box for 20–30 minutes after waking in winter.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Tart Cherries',
        imageKey: 'cherry',
        keyNutrients: 'Natural Dietary Melatonin, Tryptophan, Anthocyanins',
        benefit:
            'One of the richest natural food sources of bioavailable melatonin — clinical trials show improved sleep efficiency and duration.',
        servingTip: '1/2 cup tart cherries or 120 mL unsweetened tart cherry juice 1 hour before bed.',
      ),
      OrganFruit(
        name: 'Kiwi',
        imageKey: 'kiwi',
        keyNutrients: 'Serotonin Precursors, Folate, Antioxidants, Vitamin C',
        benefit:
            'Clinical sleep trials found eating 2 kiwis 1 hour before bedtime shortened sleep onset and improved total sleep time.',
        servingTip: '2 ripe kiwis 60 minutes prior to lights-out.',
      ),
      OrganFruit(
        name: 'Walnuts & Bananas',
        imageKey: 'walnut',
        keyNutrients: 'Tryptophan, Magnesium, Vitamin B6, Melatonin',
        benefit:
            'Provides tryptophan + B6 + magnesium cofactors required by pinealocytes to synthesize serotonin and melatonin.',
        servingTip: 'Small handful of walnuts or 1/2 banana with evening herbal tea.',
      ),
    ],
    nutritionTips: [
      'Finish heavy meals at least 2–3 hours before bed so core body temperature can drop smoothly for sleep',
      'Cut off caffeine 8–10 hours before bedtime (adenosine receptor clearance)',
    ],
    avoidList: [
      'Bright overhead white/blue screens in bed (suppresses pineal melatonin by >50% within 30 minutes!)',
      'Alcohol as a "nightcap" (sedates briefly then shatters REM sleep and fragments melatonin cycles)',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Low-Dose Pharmaceutical-Grade Melatonin / Ramelteon',
        examples: 'Melatonin 0.5–3 mg (USP-verified), Ramelteon (Rx melatonin receptor agonist)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Re-anchors circadian timing for jet lag, delayed sleep phase, or older-adult sleep onset.',
        doctorGuidance:
            'Lower physiologic doses (0.5–1 mg) often work BETTER for phase-shifting than mega 10 mg pills with fewer next-day groggy effects.',
      ),
      OrganMedicine(
        drugClass: 'CBT-I & Dual Orexin Receptor Antagonists (Chronic Insomnia)',
        examples: 'Cognitive Behavioral Therapy for Insomnia (gold-standard 1st-line), Daridorexant, Suvorexant',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Restores durable natural sleep architecture without traditional sleeping-pill dependence.',
        doctorGuidance:
            'Always prioritize CBT-I and sleep-hygiene light timing before prescription sleep aids.',
      ),
      OrganMedicine(
        drugClass: '10,000-Lux Morning Light Therapy (Circadian Phototherapy)',
        examples: 'UV-filtered 10,000-lux clinical light box (20–30 min at wake)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Resets the pineal light-dark switch accurately in winter affective disorder or shift work.',
        doctorGuidance:
            'Check with an eye doctor first if you have retinal disease or bipolar disorder.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: '4-7-8 Melatonin-Friendly Sleep Breath',
        category: 'Breathing',
        durationSeconds: 180,
        frequency: 'Nightly in dim light',
        difficulty: 'Beginner',
        benefit:
            'Slows heart rate and quiets cortical chatter so natural pineal melatonin initiates deep sleep smoothly.',
        steps: [
          'Dim all room lights and lie comfortably on your back or side.',
          'Inhale quietly through your nose for 4 seconds.',
          'Hold gently without tension for 7 seconds (or 4 seconds if starting out).',
          'Exhale audibly and slowly through pursed lips for 8 seconds; repeat 6–8 calm rounds.',
        ],
      ),
      OrganExercise(
        name: 'Morning Sunlight Anchor Walk',
        category: 'Cardio',
        durationSeconds: 600,
        frequency: 'Daily within 1 hour of waking',
        difficulty: 'Beginner',
        benefit:
            'Triggers retinal melanopsin cells that set the pineal clock to release peak melatonin 15–16 hours later.',
        steps: [
          'Step outdoors without sunglasses (never stare directly at the sun) within 60 minutes of waking.',
          'Walk briskly for 10 minutes even on cloudy mornings (outdoor sky is still 10–50x brighter than indoor bulbs).',
        ],
      ),
    ],
    imageCaption: 'Mid-sagittal brain diagram highlighting the deep central pineal gland (epithalamus).',
  ),

  // 30. SKIN
  OrganInfo(
    id: 'skin',
    name: 'Skin',
    subtitle: 'Body’s largest living shield, Vitamin D factory & thermoregulator',
    latinName: 'Cutis / Integumentum commune',
    system: BodySystem.integumentarySkeletal,
    region: BodyRegion.systemic,
    visibility: OrganVisibility.both,
    mapX: 0.78,
    mapY: 0.49,
    location: 'Enveloping the entire external surface of the human body',
    avgMetrics: '1.6–2.0 m² area • ~3.5–4.5 kg • Renews epidermis every ~28 days',
    summary:
        'Structured into epidermis, collagen-rich dermis, and insulating subcutis, the skin blocks microbes and UV radiation, prevents dehydration, senses touch/temperature/pain, cools via sweat glands, and synthesizes Vitamin D from sunlight.',
    keyFunctions: [
      'Waterproof lipid barrier & acid mantle (pH ~4.7–5.5) blocking pathogens',
      'Thermoregulation via 2–4 million sweat glands and microvascular dilation',
      'Photochemical synthesis of Vitamin D₃ from UVB sunlight',
      'Tactile sensory network (pressure, vibration, warmth, cold, pain)',
    ],
    maleNote:
        'Testosterone yields ~20% thicker dermal collagen and higher sebum output, yet men have higher melanoma mortality — largely due to lower daily sunscreen use and delayed checks of back/scalp/ear spots.',
    femaleNote:
        'Estrogen supports dermal collagen elasticity and hydration; perimenopause reduces collagen synthesis noticeably, while hormonal shifts also drive adult acne or melasma — broad-spectrum SPF 30+ daily is the #1 anti-aging and skin-cancer tool.',
    healthyHabits: [
      'Apply broad-spectrum SPF 30+ sunscreen daily on exposed face, neck, ears, and hands',
      'Check moles monthly using ABCDE (Asymmetry, Border, Color variation, Diameter >6 mm, Evolving)',
      'Use lukewarm (not scalding hot) showers and apply fragrance-free ceramide moisturizer on damp skin',
    ],
    diseases: [
      OrganDisease(
        name: 'Eczema (Atopic Dermatitis) & Psoriasis',
        severity: 'Chronic',
        summary:
            'Impaired lipid barrier causing itchy inflamed patches (eczema) or immune-accelerated silvery plaques (psoriasis).',
        symptoms: [
          'Dry, red, intensely itchy flexural creases (eczema)',
          'Well-defined thick scaly plaques on elbows, knees, or scalp (psoriasis)',
          'Skin cracking or flare-ups during dry winter weather or stress',
        ],
        redFlags:
            'Spreading red warmth, honey-colored oozing crust, fever, or red streaks signals secondary bacterial cellulitis — needs prompt antibiotics.',
        prevention:
            'Daily thick ceramide/petrolatum emollients, gentle soap-free cleansers, and trigger management.',
      ),
      OrganDisease(
        name: 'Acne Vulgaris & Rosacea',
        severity: 'Common',
        summary:
            'Follicular oil/keratin plugging with bacterial inflammation (acne) or facial vascular flushing (rosacea).',
        symptoms: [
          'Whiteheads, blackheads, tender red papules, or deep cysts',
          'Central facial redness, visible tiny vessels, and flushing with heat/spice (rosacea)',
        ],
        redFlags:
            'Painful deep scarring nodules warrant early dermatologist care to prevent permanent scarring.',
        prevention:
            'Non-comedogenic gentle cleansing, avoiding picking/squeezing lesions, and daily mineral SPF.',
      ),
      OrganDisease(
        name: 'Skin Cancers (Basal Cell, Squamous Cell & Melanoma)',
        severity: 'Urgent',
        summary:
            'UV-driven abnormal growth of skin cells; early detection makes nearly all cases highly curable.',
        symptoms: [
          'New or changing dark mole with irregular borders or multiple colors (ABCDE)',
          'Pearly bump or crusted sore that bleeds easily and fails to heal within 4 weeks',
        ],
        redFlags:
            'Any rapidly evolving, dark, multicolored, bleeding, or "ugly duckling" mole should be examined promptly by a dermatologist.',
        prevention:
            'Daily SPF 30+, sun-protective hats/clothing, seeking shade 10 a.m.–4 p.m., and NEVER using tanning beds.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Kiwi & Oranges',
        imageKey: 'kiwi',
        keyNutrients: 'High Vitamin C, Vitamin E, Polyphenols',
        benefit:
            'Vitamin C is an obligatory enzymatic cofactor for cross-linking strong dermal collagen fibers and repairing UV oxidative stress.',
        servingTip: '1–2 kiwis or 1 whole orange daily.',
      ),
      OrganFruit(
        name: 'Avocado',
        imageKey: 'avocado',
        keyNutrients: 'Monounsaturated Fats, Vitamin E, Lutein, Biotin',
        benefit:
            'Randomized dietary studies link daily avocado intake with improved facial skin elasticity and barrier lipid softness.',
        servingTip: '1/2 fresh avocado daily.',
      ),
      OrganFruit(
        name: 'Tomatoes & Watermelon',
        imageKey: 'tomato',
        keyNutrients: 'Lycopene, Beta-carotene, 92% Water',
        benefit:
            'Dietary lycopene accumulates in skin tissue providing mild internal photoprotection against UV erythema (complements—never replaces—SPF!).',
        servingTip: 'Cooked tomato sauce with olive oil + fresh watermelon in summer.',
      ),
    ],
    nutritionTips: [
      'Hydrate well and prioritize Vitamin C, zinc, omega-3s, and adequate protein for daily collagen turnover',
      'Lower high-glycemic sugary snacks if struggling with hormonal/inflammatory acne flares',
    ],
    avoidList: [
      'Tanning beds, unprotected sunburns, and tobacco smoking (dramatically accelerates dermal elastosis/wrinkling)',
      'Harsh abrasive scrubs that strip protective skin barrier ceramides',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Topical Retinoids & Benzoyl Peroxide (Acne / Photoaging)',
        examples: 'Adapalene 0.1% (OTC), Tretinoin (Rx), Benzoyl Peroxide, Azelaic Acid',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Normalizes pore turnover, stimulates dermal collagen renewal, and clears acne bacteria without antibiotic resistance.',
        doctorGuidance:
            'Start pea-sized 2–3 nights/week with moisturizer and daily SPF; topical retinoids are avoided during pregnancy.',
      ),
      OrganMedicine(
        drugClass: 'Topical Corticosteroids, Calcineurin Inhibitors & Biologics (Eczema/Psoriasis)',
        examples: 'Hydrocortisone, Triamcinolone, Tacrolimus, Dupilumab (Rx)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Calm inflammatory skin flares rapidly and restore itch-free barrier healing.',
        doctorGuidance:
            'Use mildest needed steroid strength on thin facial/eyelid skin for short prescribed intervals only.',
      ),
      OrganMedicine(
        drugClass: 'Broad-Spectrum Mineral/Chemical Photoprotection & Antifungals',
        examples: 'Zinc Oxide / Titanium Dioxide SPF 30–50+, Terbinafine / Clotrimazole (fungal tinea)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Prevents DNA photodimer skin cancers and treats superficial fungal rashes cleanly.',
        doctorGuidance:
            'Reapply sunscreen every 2 hours outdoors and after swimming or sweating.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Circulation-Boosting Aerobic Sweat Session',
        category: 'Cardio',
        durationSeconds: 1500,
        frequency: '4–5 days/week',
        difficulty: 'Moderate',
        benefit:
            'Boosts cutaneous microvascular oxygenation and studies show regular endurance exercise preserves youthful dermal thickness.',
        steps: [
          'Perform 25 minutes of brisk walking, cycling, or jogging (apply SPF 30+ if outdoors).',
          'Shower gently with lukewarm water and mild cleanser promptly afterward so sweat salts do not irritate pores.',
          'Seal hydration within 3 minutes using a gentle moisturizer.',
        ],
      ),
      OrganExercise(
        name: 'Facial & Neck Tension Release Massage',
        category: 'Mobility',
        durationSeconds: 120,
        frequency: 'Evening skincare routine',
        difficulty: 'Beginner',
        benefit:
            'Eases jaw/forehead tension and supports gentle facial lymphatic microcirculation.',
        steps: [
          'Wash hands cleanly and apply a light non-comedogenic moisturizer or squalane drop.',
          'Sweep fingertips lightly outward from cheekbones toward ears and gently down the sides of the neck.',
          'Relax brow and jaw for 6 slow calming breaths.',
        ],
      ),
    ],
    imageCaption: 'Cross-section of human skin showing epidermis, dermis, collagen, hair follicle, and sweat glands.',
  ),

  // 31. BONES & BONE MARROW
  OrganInfo(
    id: 'bones_marrow',
    name: 'Bones & Bone Marrow',
    subtitle: 'Living mineral scaffold & blood-cell factory',
    latinName: 'Ossa et Medulla ossium',
    system: BodySystem.integumentarySkeletal,
    region: BodyRegion.systemic,
    visibility: OrganVisibility.both,
    mapX: 0.23,
    mapY: 0.57,
    location: '206 bones across the skeleton; red marrow concentrated in pelvis, sternum, ribs & spine',
    avgMetrics: '206 bones • Produces ~200 billion red blood cells & billions of WBCs/platelets daily',
    summary:
        'Far from static scaffolding, bone constantly remodels via osteoblasts and osteoclasts to store 99% of body calcium and phosphorus, while red bone marrow inside spongy bone generates every red blood cell, white blood cell, and platelet in circulation.',
    keyFunctions: [
      'Hematopoiesis: continuous production of oxygen-carrying RBCs, immune WBCs & clotting platelets',
      'Structural support, vital-organ armor (skull, rib cage), and muscle leverage for movement',
      'Dynamic mineral bank regulating serum calcium and phosphate homeostasis',
    ],
    maleNote:
        'Men build higher peak bone mass in youth, yet 1 in 4 men over 50 still suffer an osteoporotic fracture (often under-screened); heavy alcohol, smoking, and low testosterone accelerate male bone loss.',
    femaleNote:
        'Estrogen directly restrains bone-resorbing osteoclasts, so women can lose 10–20% of bone density in the first 5–7 years after menopause; progressive strength training, calcium/Vitamin D, and DEXA bone density scans at age 65 (or earlier with risk factors) protect lifelong independence.',
    healthyHabits: [
      'Do weight-bearing impact and resistance strength training 2–3x/week (bones thicken directly along mechanical load lines!)',
      'Get 1,000–1,200 mg daily calcium primarily from food + adequate Vitamin D (600–800 IU/day or lab-guided)',
      'Fall-proof home walkways and build ankle/hip balance strength to prevent hip fractures',
    ],
    diseases: [
      OrganDisease(
        name: 'Osteopenia & Osteoporosis',
        severity: 'Chronic',
        summary:
            'Loss of bone mineral density and micro-architecture making spine, hip, and wrist fragile.',
        symptoms: [
          'Completely silent until a fragility fracture occurs',
          'Gradual height loss (>1.5 inches / 4 cm) or stooped upper back posture (kyphosis)',
        ],
        redFlags:
            'Sudden severe mid-back pain after a minor lift/cough or inability to bear weight after a fall requires urgent X-ray evaluation.',
        prevention:
            'Resistance + impact exercise, adequate dietary protein/calcium/Vitamin D, zero smoking, and timely DEXA screening.',
      ),
      OrganDisease(
        name: 'Iron / B12 Deficiency & Aplastic Anemia',
        severity: 'Common',
        summary:
            'Reduced red-blood-cell production in bone marrow leading to lowered oxygen delivery throughout the body.',
        symptoms: [
          'Fatigue, pale inner eyelids/skin, shortness of breath on stairs',
          'Cold hands/feet, brittle spoon nails, or restless legs',
          'Dizziness or rapid heartbeat on mild exertion',
        ],
        redFlags:
            'Severe breathlessness at rest, chest pain, fainting, or unexplained spontaneous bruising/fevers needs urgent blood-count (CBC) testing.',
        prevention:
            'Iron, folate, B12-rich nutrition and investigating any cause of chronic blood loss.',
      ),
      OrganDisease(
        name: 'Osteoarthritis & Stress Fractures',
        severity: 'Common',
        summary:
            'Wear-and-repair degeneration of joint cartilage/subchondral bone or overuse micro-cracks in weight-bearing bones.',
        symptoms: [
          'Deep joint stiffness on waking (<30 min) and aching after heavy activity',
          'Pinpoint shin or foot bone pain worsening with each running step (stress fracture)',
        ],
        redFlags:
            'Hot, red, dramatically swollen single joint with fever signals septic arthritis — emergency care.',
        prevention:
            'Build training mileage gradually, strengthen muscles around joints, and maintain healthy joint load.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Figs & Prunes (Dried Plums)',
        imageKey: 'fig',
        keyNutrients: 'Bioavailable Calcium, Boron, Vitamin K, Potassium, Polyphenols',
        benefit:
            'Multiple randomized trials show 5–6 prunes daily help preserve hip bone mineral density in postmenopausal adults; figs are among the richest plant calcium fruits.',
        servingTip: '3–5 prunes or 2–3 fresh/dried figs daily.',
      ),
      OrganFruit(
        name: 'Oranges & Guava',
        imageKey: 'orange',
        keyNutrients: 'Vitamin C (Collagen Matrix & Iron Absorption), Potassium',
        benefit:
            'Builds the organic collagen matrix giving bones flexibility against fractures and triples non-heme iron uptake for marrow RBCs.',
        servingTip: '1 whole orange paired with iron-rich leafy greens or lentils.',
      ),
      OrganFruit(
        name: 'Almonds & Apricots',
        imageKey: 'apricot',
        keyNutrients: 'Calcium, Magnesium, Copper, Potassium, Iron',
        benefit:
            'Supplies bone-mineralizing magnesium and potassium that buffer dietary acid load and support osteoblast activity.',
        servingTip: '2 fresh/dried apricots + a small handful of almonds daily.',
      ),
    ],
    nutritionTips: [
      'Adequate protein (~1.0–1.2 g/kg/day in older adults) is just as essential as calcium for bone matrix strength',
      'Check 25-OH Vitamin D blood level once yearly to guide safe supplementation',
    ],
    avoidList: [
      'Smoking, excess alcohol (>2 drinks/day), and excessive dark phosphoric-acid sodas',
      'Prolonged sedentary bedrest or extreme low-calorie underweight dieting',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Bisphosphonates & Bone-Building Therapies (Osteoporosis)',
        examples: 'Alendronate, Zoledronic Acid, Denosumab, Teriparatide / Romosozumab',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Slow bone breakdown or actively stimulate new bone formation, cutting hip and spine fractures by 40–70%.',
        doctorGuidance:
            'Take oral alendronate upright with plain water 30 minutes before food; maintain good dental care and inform your dentist.',
      ),
      OrganMedicine(
        drugClass: 'Vitamin D₃, Dietary Calcium & Hematopoietic Iron/B12',
        examples: 'Cholecalciferol (Vitamin D3), Calcium Citrate, Ferrous Bisglycinate, Vitamin B12',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Provides raw mineral and vitamin building blocks for bone mineralization and marrow red blood cell production.',
        doctorGuidance:
            'Do not take iron supplements unless labs confirm deficiency; iron absorbs best every-other-day with Vitamin C.',
      ),
      OrganMedicine(
        drugClass: 'Hematology Marrow Support (Anemia / Marrow Disorders)',
        examples: 'Epoetin alfa (CKD anemia), Hydroxychloroquine / DMARDs (inflammatory arthritis)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Targeted medical therapies guided by CBC, iron panel, and hematology/rheumatology specialists.',
        doctorGuidance:
            'Requires regular hemoglobin and blood-count lab monitoring.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Bone-Loading Squats & Heel-Drop Stomps',
        category: 'Strength',
        durationSeconds: 300,
        frequency: '3 days/week',
        difficulty: 'Moderate',
        benefit:
            'Piezoelectric mechanical loading signals osteoblasts to lay down denser mineral bone in hips and lumbar spine.',
        steps: [
          'Perform 12 slow, controlled sit-to-stand squats keeping chest upright and knees tracking over toes.',
          'Hold a sturdy counter, rise onto tiptoes, and drop firmly onto heels 10 times (skip impact drops if severe spinal fracture exists).',
          'Perform 10 wall push-ups to load wrists and arms.',
          'Rest 45 seconds and complete 2–3 smooth rounds.',
        ],
      ),
      OrganExercise(
        name: 'Single-Leg Balance & Posture Extension',
        category: 'Balance',
        durationSeconds: 180,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Prevents falls (the direct trigger of hip fractures) and strengthens spinal extensor muscles against stooping.',
        steps: [
          'Stand near a kitchen counter for safety and balance on one foot for 30 seconds each side (2 rounds).',
          'Stand with heels, shoulder blades, and back of head lightly against a wall for 30 seconds to train tall spinal alignment.',
        ],
      ),
    ],
    imageCaption: 'Cross-sectional anatomy of living bone and red blood-cell-producing bone marrow.',
  ),

  // =========================================================================
  // MALE-SPECIFIC ORGANS (4 organs -> 31 shared + 4 = 35 Male Organs!)
  // =========================================================================

  // 32M. PROSTATE GLAND
  OrganInfo(
    id: 'prostate',
    name: 'Prostate Gland',
    subtitle: 'Male walnut-sized gland nourishing seminal fluid',
    latinName: 'Prostata',
    system: BodySystem.reproductive,
    region: BodyRegion.pelvis,
    visibility: OrganVisibility.maleOnly,
    mapX: 0.50,
    mapY: 0.725,
    location: 'Male pelvis directly beneath the urinary bladder surrounding the upper urethra',
    avgMetrics: 'Walnut-sized (~20–30 g young adult) • Contributes ~30% of seminal plasma',
    summary:
        'Exclusively present in males, the prostate surrounds the upper urethra just below the bladder neck, secreting slightly alkaline zinc- and PSA-rich fluid that protects, nourishes, and liquefies semen for sperm motility.',
    keyFunctions: [
      'Secretes prostate-specific antigen (PSA), citrate, and zinc protecting sperm viability',
      'Smooth-muscle contraction propelling seminal fluid during ejaculation',
      'Closes the bladder neck during ejaculation to prevent backward flow',
    ],
    maleNote:
        'Nearly half of men over 50 experience benign prostatic hyperplasia (BPH) and prostate cancer is the #1 non-skin cancer in men; discuss shared PSA screening decisions with your doctor starting at age 50 (or 40–45 if African ancestry or family history).',
    femaleNote:
        'Male-specific reproductive organ (anatomically homologous to female Skene paraurethral glands).',
    healthyHabits: [
      'Maintain a healthy waist circumference and stay physically active — both lower BPH symptoms and aggressive prostate cancer risk',
      'Avoid holding urine excessively and cut back evening caffeine/alcohol to reduce nighttime trips',
      'Discuss personalized PSA screening with your physician starting at age 45–50',
    ],
    diseases: [
      OrganDisease(
        name: 'Benign Prostatic Hyperplasia (BPH — Enlarged Prostate)',
        severity: 'Common',
        summary:
            'Non-cancerous age-related prostate growth gently compressing the urethra.',
        symptoms: [
          'Weak or interrupted urine stream and difficulty starting flow',
          'Frequent nighttime urination (nocturia)',
          'Feeling that the bladder did not fully empty',
        ],
        redFlags:
            'Sudden total inability to urinate with painful lower-belly fullness (acute urinary retention) is an urgent ER emergency.',
        prevention:
            'Regular aerobic exercise, heart-healthy plant-forward diet, and avoiding excess evening fluids/decongestants.',
      ),
      OrganDisease(
        name: 'Prostatitis (Acute Bacterial or Chronic Pelvic Pain)',
        severity: 'Common',
        summary:
            'Infection or non-bacterial inflammation of prostate tissue causing pelvic discomfort.',
        symptoms: [
          'Burning urination, pelvic/perineal ache, or lower back/groin pain',
          'Painful ejaculation',
          'Fever and chills in acute bacterial prostatitis',
        ],
        redFlags:
            'High fever, shaking chills, and painful urinary difficulty indicate acute bacterial prostatitis — urgent antibiotics needed.',
        prevention:
            'Hydration, safe sexual practices, avoiding prolonged hard bicycle-saddle compression without cutout saddles.',
      ),
      OrganDisease(
        name: 'Prostate Cancer',
        severity: 'Chronic',
        summary:
            'Abnormal glandular cell growth in the peripheral prostate — highly curable when caught early.',
        symptoms: [
          'Usually completely silent in early curable stages (caught via PSA/MRI screening)',
          'Later: urinary obstruction, blood in urine/semen, or persistent hip/spine bone ache',
        ],
        redFlags:
            'Blood in urine or semen, unexplained weight loss, or persistent deep back/hip pain warrants prompt urology evaluation.',
        prevention:
            'Lycopene-rich Mediterranean diet, regular vigorous exercise, healthy weight, and informed PSA screening.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Cooked Tomatoes & Watermelon',
        imageKey: 'tomato',
        keyNutrients: 'Bioavailable Lycopene, Vitamin C, Potassium',
        benefit:
            'Meta-analyses consistently associate higher dietary lycopene (especially cooked tomatoes with olive oil) with reduced prostate cancer progression risk.',
        servingTip: '1/2 cup tomato sauce cooked with extra-virgin olive oil 3–4 times weekly.',
      ),
      OrganFruit(
        name: 'Pomegranate',
        imageKey: 'pomegranate',
        keyNutrients: 'Ellagitannins, Urolithin-A Precursors, Punicalagins',
        benefit:
            'Polyphenols concentrate in prostate tissue and support healthy anti-inflammatory cellular signaling.',
        servingTip: '1/2 cup fresh ruby arils several times per week.',
      ),
      OrganFruit(
        name: 'Berries & Citrus',
        imageKey: 'blueberry',
        keyNutrients: 'Vitamin C, Flavonoids, Zinc-paired Antioxidants',
        benefit:
            'Dietary Vitamin C from fruits/vegetables correlates with lower BPH urinary symptom scores.',
        servingTip: '1 cup fresh berries paired with zinc-rich pumpkin seeds.',
      ),
    ],
    nutritionTips: [
      'Include dietary zinc (pumpkin seeds, legumes, shellfish) — prostate tissue holds the highest zinc concentration in the male body',
      'Favor plant fats (olive oil, nuts, avocado) and cruciferous vegetables over excess processed red meat',
    ],
    avoidList: [
      'Oral cold decongestants (pseudoephedrine/phenylephrine) and first-gen antihistamines if you have BPH (they tighten the prostate outlet and can trigger urinary retention!)',
      'Heavy charred meats, excess dairy calcium megadoses, and smoking',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Alpha-1 Blockers (Fast BPH Stream Relief)',
        examples: 'Tamsulosin, Alfuzosin, Silodosin',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Relaxes prostate and bladder-neck smooth muscle within days to restore smoother urine flow.',
        doctorGuidance:
            'Take after the same meal daily; inform your eye surgeon before cataract surgery (floppy iris precaution).',
      ),
      OrganMedicine(
        drugClass: '5-Alpha-Reductase Inhibitors & Daily PDE5i (BPH Shrinkage)',
        examples: 'Finasteride, Dutasteride; Tadalafil 5 mg daily',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Gradually shrinks enlarged prostate volume by ~20–30% over 6 months (5-ARIs) or relaxes pelvic smooth muscle (Tadalafil).',
        doctorGuidance:
            '5-ARIs cut PSA blood values roughly in half — remind your doctor so PSA trends are interpreted accurately.',
      ),
      OrganMedicine(
        drugClass: 'Prostate-Penetrating Antibiotics (Bacterial Prostatitis)',
        examples: 'Ciprofloxacin, Levofloxacin, Trimethoprim-Sulfamethoxazole (2–4+ weeks)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Penetrates prostate tissue deeply to eradicate bacterial prostatitis completely.',
        doctorGuidance:
            'Requires urine culture guidance and full prescribed duration so chronic recurrence is prevented.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Male Pelvic Floor (Kegel) Control',
        category: 'Pelvic Floor',
        durationSeconds: 180,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Improves post-void dribbling, urinary bladder control, and pelvic blood flow supporting prostate comfort.',
        steps: [
          'Sit or lie comfortably with relaxed thighs and abdomen.',
          'Gently lift pelvic floor muscles (imagining lifting the base of the pelvis inward/upward) for 5 seconds while breathing smoothly.',
          'Fully relax the muscles for 5 full seconds (full relaxation is critical if prone to pelvic pain!).',
          'Complete 10 calm reps.',
        ],
      ),
      OrganExercise(
        name: 'Brisk Aerobic Walk & Hip Opener',
        category: 'Cardio',
        durationSeconds: 1500,
        frequency: '5 days/week',
        difficulty: 'Beginner',
        benefit:
            'Harvard Health cohorts show brisk walking lowers BPH symptom severity and reduces prostate cancer progression.',
        steps: [
          'Walk briskly for 25 minutes.',
          'Finish with 2 minutes of gentle hip-flexor and butterfly groin stretches to release pelvic floor tension.',
        ],
      ),
    ],
    imageCaption: 'Sagittal male pelvic anatomy illustrating the prostate gland directly below the urinary bladder.',
  ),

  // 33M. TESTES (TESTICLES)
  OrganInfo(
    id: 'testes',
    name: 'Testes (Testicles)',
    subtitle: 'Primary male testosterone & sperm-producing gonads',
    latinName: 'Testes',
    system: BodySystem.reproductive,
    region: BodyRegion.pelvis,
    visibility: OrganVisibility.maleOnly,
    mapX: 0.455,
    mapY: 0.775,
    location: 'Suspended inside the scrotum outside the pelvic cavity for ~2–3°C cooler temperature',
    avgMetrics: 'Oval pair (~4–5 cm • 15–25 mL each) • Produces ~1,500 sperm/second & 95% of testosterone',
    summary:
        'Housed outside the body to maintain the slightly cooler temperature required for healthy spermatogenesis, Leydig cells synthesize testosterone (fueling muscle, bone density, red blood cells, and mood) while seminiferous tubules manufacture mature sperm.',
    keyFunctions: [
      'Testosterone synthesis driving bone mass, lean muscle, libido, and metabolic vitality',
      'Continuous spermatogenesis (~64–74 day maturation cycle)',
      'Thermoregulatory cremaster & dartos muscle positioning to protect sperm DNA',
    ],
    maleNote:
        'Testicular cancer is the #1 cancer in men aged 15–35 yet has a >95% cure rate when caught early — perform a gentle 1-minute monthly warm-shower self-exam to notice any firm, painless pea-sized lump immediately.',
    femaleNote:
        'Male-specific gonad (embryologically homologous to female ovaries).',
    healthyHabits: [
      'Perform a gentle monthly self-check after a warm shower for any painless firm lump or heaviness',
      'Avoid placing hot laptops directly on the lap or prolonged frequent hot-tub overheating if trying to conceive',
      'Prioritize 7–9 hours of sleep — most daily male testosterone synthesis happens during REM/deep sleep!',
    ],
    diseases: [
      OrganDisease(
        name: 'Testicular Torsion',
        severity: 'Urgent',
        summary:
            'Sudden twisting of the spermatic cord cutting off testicular blood supply — a true surgical emergency.',
        symptoms: [
          'Sudden severe one-sided scrotal pain (often waking a young man from sleep)',
          'Rapid swelling, nausea, or vomiting',
          'Affected testicle riding noticeably higher than normal',
        ],
        redFlags:
            'TIME-CRITICAL EMERGENCY: Go to the ER IMMEDIATELY — surgical untwisting within 6 hours saves the testicle!',
        prevention:
            'Never "wait and see" with sudden acute scrotal pain; seek emergency ultrasound/urology right away.',
      ),
      OrganDisease(
        name: 'Varicocele & Hydrocele',
        severity: 'Common',
        summary:
            'Dilated scrotal veins ("bag of worms" feel, usually left side) or harmless fluid sac around the testis.',
        symptoms: [
          'Dull dragging ache worse after long standing or heavy lifting, relieved by lying down (varicocele)',
          'Smooth painless translucent scrotal fullness (hydrocele)',
          'Occasionally lowered sperm count or motility',
        ],
        redFlags:
            'New sudden right-sided varicocele in an older man should be evaluated with abdominal ultrasound.',
        prevention:
            'Supportive breathable athletic briefs during vigorous workouts and routine urology check if painful or affecting fertility.',
      ),
      OrganDisease(
        name: 'Male Hypogonadism & Testicular Mass Screening',
        severity: 'Chronic',
        summary:
            'Clinically low morning testosterone (<300 ng/dL on two early-morning labs) or painless firm testicular nodule.',
        symptoms: [
          'Persistent low energy, reduced libido, decreased morning erections, and loss of muscle/bone density',
          'Painless firm lump or heavy ache in one testicle (requires immediate ultrasound)',
        ],
        redFlags:
            'ANY firm, painless lump inside the testicle requires prompt painless scrotal ultrasound — early testicular cancer is >95% curable.',
        prevention:
            'Healthy body fat (excess belly fat converts testosterone to estrogen via aromatase), quality sleep, strength training, and zero anabolic steroid abuse.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Pomegranate',
        imageKey: 'pomegranate',
        keyNutrients: 'Punicalagins, Vitamin C, Folate, Antioxidants',
        benefit:
            'Protects delicate sperm cell membranes from lipid peroxidation and supports pelvic endothelial blood flow.',
        servingTip: '1/2 cup fresh arils daily.',
      ),
      OrganFruit(
        name: 'Walnuts',
        imageKey: 'walnut',
        keyNutrients: 'Omega-3 ALA, Zinc, Folate, Selenium, Vitamin E',
        benefit:
            'UCLA randomized clinical trial found 75 g daily walnuts improved sperm vitality, motility, and morphology.',
        servingTip: '1–2 small handfuls of raw walnuts daily.',
      ),
      OrganFruit(
        name: 'Avocado & Citrus',
        imageKey: 'avocado',
        keyNutrients: 'Healthy Monounsaturated Fats, Zinc-friendly nutrients, Vitamin C & E',
        benefit:
            'Provides healthy dietary lipid precursors needed for natural cholesterol-to-testosterone hormone synthesis.',
        servingTip: '1/2 avocado + 1 fresh orange daily.',
      ),
    ],
    nutritionTips: [
      'Ensure adequate zinc, magnesium, Vitamin D, and healthy fats (olive oil, nuts, eggs, fatty fish) — ultra-low-fat crash diets lower testosterone',
      'Limit heavy alcohol and avoid smoking/vaping, which directly damage sperm DNA',
    ],
    avoidList: [
      'Unprescribed anabolic steroids or unregulated testosterone boosters (they shut down natural LH/FSH and cause testicular shrinkage and infertility!)',
      'Chronic heat exposure (hot tubs, laptops directly on lap) when planning fatherhood',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Clinically Confirmed Testosterone Replacement / Clomiphene',
        examples: 'Testosterone Cypionate/Enanthate or Transdermal Gel; Clomiphene / hCG (fertility-preserving)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Restores physiologic testosterone strictly when two early-morning labs + symptoms confirm true hypogonadism.',
        doctorGuidance:
            'Exogenous testosterone suppresses sperm production! Men wanting future fertility must discuss fertility-sparing options (clomiphene/hCG) with a urologist/endocrinologist and monitor hematocrit & PSA.',
      ),
      OrganMedicine(
        drugClass: 'Targeted Antibiotics (Orchitis / Epididymo-Orchitis)',
        examples: 'Ceftriaxone + Doxycycline, or Levofloxacin (age/risk-guided)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Eliminates bacterial testicular inflammation before scarring or abscess develops.',
        doctorGuidance:
            'Pair with scrotal elevation, cool compress, and physician-approved NSAIDs after ultrasound rules out torsion.',
      ),
      OrganMedicine(
        drugClass: 'Antioxidant Fertility Micronutrients (Doctor-Guided)',
        examples: 'Zinc, Folate, CoQ10, Vitamin C/E (when optimizing semen parameters)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Reduces oxidative DNA fragmentation over a 3-month spermatogenesis cycle.',
        doctorGuidance:
            'Lifestyle sleep, weight control, and varicocele assessment remain foundational alongside micronutrients.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Compound Resistance Strength Training',
        category: 'Strength',
        durationSeconds: 900,
        frequency: '3–4 days/week',
        difficulty: 'Moderate',
        benefit:
            'Multi-joint resistance training (squats, lunges, rows, push-ups) robustly supports healthy endogenous testosterone and insulin sensitivity.',
        steps: [
          'Warm up hips and shoulders for 2 minutes.',
          'Perform 3 sets of 10–12 squats (bodyweight or dumbbells).',
          'Perform 3 sets of 10 push-ups and 10 rows with 60 sec rest between sets.',
          'Avoid chronic extreme overtraining without sleep/rest days, which lowers testosterone.',
        ],
      ),
      OrganExercise(
        name: 'Pelvic Blood-Flow Mobility Flow',
        category: 'Mobility',
        durationSeconds: 180,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Enhances pelvic vascular circulation and relieves prolonged-sitting hip tightness.',
        steps: [
          'Hold a gentle low lunge hip-flexor stretch 30 seconds per side.',
          'Perform 12 smooth glute bridges squeezing glutes calmly at the top.',
          'Finish with 5 deep diaphragmatic breaths.',
        ],
      ),
    ],
    imageCaption: 'Male reproductive anatomy showing the testis, scrotum, seminiferous tubules, and spermatic cord.',
  ),

  // 34M. EPIDIDYMIS & VAS DEFERENS
  OrganInfo(
    id: 'epididymis_vas',
    name: 'Epididymis & Vas Deferens',
    subtitle: 'Sperm maturation coil & muscular transport duct',
    latinName: 'Epididymis et Ductus deferens',
    system: BodySystem.reproductive,
    region: BodyRegion.pelvis,
    visibility: OrganVisibility.maleOnly,
    mapX: 0.545,
    mapY: 0.775,
    location: 'Coiled directly along the back of each testis, ascending via the inguinal canal into the pelvis',
    avgMetrics: '6-meter tightly coiled epididymal duct + 45 cm muscular vas deferens',
    summary:
        'Sperm leave the testes immature and immotile; over 10–14 days traveling through the tightly coiled epididymis they gain forward swimming motility and fertilizing capacity, then travel rapidly up the thick muscular vas deferens during ejaculation.',
    keyFunctions: [
      'Maturation, concentration, and safe storage of developing sperm cells',
      'Secretion of antioxidant enzymes shielding stored sperm from free radicals',
      'Rapid peristaltic propulsion of mature sperm via the vas deferens to the ejaculatory ducts',
    ],
    maleNote:
        'Epididymitis is the #1 cause of gradual-onset scrotal pain in adult men (usually bacterial and completely curable with timely antibiotics), while benign spermatoceles (small smooth fluid cysts at the top of the epididymis) are extremely common and harmless.',
    femaleNote:
        'Male-specific reproductive ductal pathway.',
    healthyHabits: [
      'Practice barrier protection / routine STI screening to prevent ascending chlamydial/gonococcal epididymitis',
      'Treat urinary tract infections promptly so bacteria do not track backward along the vas deferens',
      'Wear breathable supportive underwear during high-impact running or cycling',
    ],
    diseases: [
      OrganDisease(
        name: 'Acute & Chronic Epididymitis',
        severity: 'Common',
        summary:
            'Painful bacterial or reflux-related inflammation of the coiled epididymal tube behind the testicle.',
        symptoms: [
          'Gradually developing one-sided scrotal ache, warmth, and swelling over hours to days',
          'Tenderness specifically along the back ridge of the testicle',
          'Burning urination, discharge, or low-grade fever',
        ],
        redFlags:
            'Sudden severe pain (<1 hour) must ALWAYS be treated as possible testicular torsion until urgent Doppler ultrasound proves blood flow is intact.',
        prevention:
            'STI testing/protection, prompt UTI care, and avoiding heavy lifting with a completely full bladder.',
      ),
      OrganDisease(
        name: 'Spermatocele (Epididymal Cyst)',
        severity: 'Common',
        summary:
            'Benign, smooth, fluid-filled sac forming on the head of the epididymis — never cancerous.',
        symptoms: [
          'Smooth, pea-to-marble-sized separate bump right above/behind the testicle',
          'Usually completely painless (rarely causes mild dull heaviness if large)',
        ],
        redFlags:
            'Have any new scrotal bump confirmed once by a physician/ultrasound so it is never confused with an intratesticular tumor.',
        prevention:
            'No special treatment needed for small painless spermatoceles once confirmed benign.',
      ),
      OrganDisease(
        name: 'Obstructive Ductal Infertility',
        severity: 'Chronic',
        summary:
            'Blockage of the epididymis or vas deferens from prior severe infection, surgery, or congenital absence (CBAVD).',
        symptoms: [
          'Normal hormone levels and normal physical health but very low or zero sperm count on semen analysis',
        ],
        redFlags:
            'Requires reproductive urologist evaluation and genetic CFTR carrier check if congenital vas absence is found.',
        prevention:
            'Early antibiotic treatment of pelvic/epididymal infections prevents ductal scarring.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Blueberries & Blackberries',
        imageKey: 'blackberry',
        keyNutrients: 'Anthocyanins, Vitamin C, Folate, Ellagic Acid',
        benefit:
            'Protects maturing sperm stored inside the epididymis against reactive oxygen species (ROS) DNA damage.',
        servingTip: '1 cup mixed dark berries daily.',
      ),
      OrganFruit(
        name: 'Oranges & Kiwi',
        imageKey: 'orange',
        keyNutrients: 'Vitamin C (concentrated in seminal plasma), Folate',
        benefit:
            'Vitamin C reduces sperm agglutination (clumping) and supports clean ductal mucosal immunity.',
        servingTip: '1 fresh orange or 2 kiwis daily.',
      ),
      OrganFruit(
        name: 'Watermelon',
        imageKey: 'watermelon',
        keyNutrients: 'Lycopene, L-Citrulline, Hydration',
        benefit:
            'Supports healthy urinary flushing and pelvic microvascular oxygenation.',
        servingTip: '1–2 cups fresh watermelon slices.',
      ),
    ],
    nutritionTips: [
      'Stay well hydrated to keep urine dilute and reduce urinary reflux irritation into the ejaculatory/vas ducts',
      'Include antioxidant fruits plus zinc and selenium to support epididymal fluid quality',
    ],
    avoidList: [
      'Ignoring burning urination or urethral discharge (untreated infections ascend quickly into the epididymis)',
      'Heavy straining with a full bladder',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Guideline Antibiotics (Acute Bacterial Epididymitis)',
        examples: 'Ceftriaxone IM + Doxycycline (STI-risk) OR Levofloxacin / Ofloxacin (enteric urinary pathogens)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Rapidly clears bacterial infection inside the epididymis to prevent chronic pain or ductal scarring.',
        doctorGuidance:
            'Complete the full 10-day course and ensure sexual partner(s) are evaluated if STI-associated.',
      ),
      OrganMedicine(
        drugClass: 'Anti-Inflammatory Comfort & Supportive Care',
        examples: 'Ibuprofen or Naproxen (short-term), Scrotal Elevation & Cool Pack',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Eases swelling and tenderness alongside antibiotics once torsion is ruled out.',
        doctorGuidance:
            'Apply ice wrapped in cloth (never directly on skin) for 15 minutes at a time.',
      ),
      OrganMedicine(
        drugClass: 'Pelvic Floor Neuromodulators (Chronic Non-Bacterial Epididymal Pain)',
        examples: 'Amitriptyline (low dose), Gabapentin (urology-guided)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Calms sensitized genitofemoral/ilioinguinal nerve pain when infections have fully cleared.',
        doctorGuidance:
            'Combined with pelvic floor physical therapy for best durable relief.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Gentle Groin & Pelvic Floor Relaxation',
        category: 'Mobility',
        durationSeconds: 180,
        frequency: 'Daily (when pain-free)',
        difficulty: 'Beginner',
        benefit:
            'Releases tight adductor, psoas, and pelvic-floor muscles that can refer dull aching to the epididymis/groin.',
        steps: [
          'Lie on your back with soles of feet together and knees gently falling open (Reclined Butterfly).',
          'Support outer thighs with pillows so groin muscles relax effortlessly.',
          'Take 10 slow deep belly breaths letting the pelvic floor soften on every exhale.',
        ],
      ),
      OrganExercise(
        name: 'Low-Impact Brisk Walk',
        category: 'Cardio',
        durationSeconds: 1200,
        frequency: '5 days/week',
        difficulty: 'Beginner',
        benefit:
            'Supports healthy pelvic venous drainage without jarring impact trauma.',
        steps: [
          'Wear comfortable supportive athletic briefs.',
          'Walk smoothly for 20 minutes (rest and elevate during active acute epididymitis until cleared).',
        ],
      ),
    ],
    imageCaption: 'Detailed anatomy of the coiled epididymis crowning the testis and transitioning into the vas deferens.',
  ),

  // 35M. SEMINAL VESICLES
  OrganInfo(
    id: 'seminal_vesicles',
    name: 'Seminal Vesicles',
    subtitle: 'Twin fructose-rich energy glands powering seminal fluid',
    latinName: 'Glandulae vesiculosae',
    system: BodySystem.reproductive,
    region: BodyRegion.pelvis,
    visibility: OrganVisibility.maleOnly,
    mapX: 0.56,
    mapY: 0.715,
    location: 'Paired lobulated glands behind the urinary bladder just above the prostate',
    avgMetrics: '5 cm coiled paired sacs • Produces 60–70% of total ejaculate volume',
    summary:
        'Lying just posterior to the bladder base, the twin seminal vesicles secrete alkaline, fructose-rich, prostaglandin-containing fluid that supplies energy fuel for sperm mitochondria and buffers vaginal acidity.',
    keyFunctions: [
      'Generates 60–70% of seminal plasma volume rich in fructose energy fuel',
      'Alkaline pH buffer shielding sperm from acidic environments',
      'Secretes semenogelin and prostaglandins supporting reproductive transport',
    ],
    maleNote:
        'Blood in semen (hematospermia) is most commonly caused by benign, self-limiting seminal vesicle or prostate inflammation — alarming to see, usually harmless under age 40, but ALWAYS worth a reassuring urology check (especially over age 40).',
    femaleNote:
        'Male-specific accessory reproductive glands.',
    healthyHabits: [
      'Stay well hydrated — seminal vesicle secretions are predominantly water and electrolytes',
      'Control blood pressure (severe uncontrolled hypertension is a surprisingly common cause of benign blood in semen)',
      'Maintain overall pelvic vascular and prostate health through regular movement',
    ],
    diseases: [
      OrganDisease(
        name: 'Seminal Vesiculitis',
        severity: 'Common',
        summary:
            'Inflammation or infection of the seminal vesicles, often occurring alongside prostatitis.',
        symptoms: [
          'Pink, red, or brownish blood tint in semen (hematospermia)',
          'Deep lower-pelvic ache or discomfort during ejaculation',
          'Urinary frequency or mild burning',
        ],
        redFlags:
            'Persistent hematospermia lasting >4 weeks, fever, blood in urine, or age >40 requires prompt urologic evaluation.',
        prevention:
            'Prompt treatment of urinary/prostate infections, hydration, and blood pressure control.',
      ),
      OrganDisease(
        name: 'Ejaculatory Duct Obstruction & Seminal Vesicle Cysts',
        severity: 'Chronic',
        summary:
            'Narrowing or small cysts impeding seminal vesicle fluid emptying.',
        symptoms: [
          'Noticeably low semen volume (<1.5 mL) with acidic pH on fertility testing',
          'Deep dull pelvic pressure after ejaculation',
        ],
        redFlags:
            'Recurrent febrile urinary infections or urinary retention needs pelvic MRI/ultrasound.',
        prevention:
            'Early evaluation by a urologist if chronic painful ejaculation or low-volume infertility persists.',
      ),
      OrganDisease(
        name: 'Hematospermia (Blood in Semen)',
        severity: 'Common',
        summary:
            'Tiny fragile capillaries inside the seminal vesicles bleeding lightly into seminal fluid.',
        symptoms: [
          'Bright red (fresh) or rusty brown (older) streaking in ejaculate',
          'Often completely painless',
        ],
        redFlags:
            'Always consult a doctor if accompanied by fever, blood in urine, weight loss, clotting disorders, or persistent recurrence over age 40.',
        prevention:
            'Manage hypertension, avoid aggressive pelvic trauma, and treat urinary infections promptly.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Pomegranate',
        imageKey: 'pomegranate',
        keyNutrients: 'Polyphenols, Vitamin C, Natural Fructose, Potassium',
        benefit:
            'Protects delicate seminal plasma lipids and supports healthy pelvic microvascular walls.',
        servingTip: '1/2 cup fresh pomegranate seeds 3–4 times weekly.',
      ),
      OrganFruit(
        name: 'Strawberries & Citrus',
        imageKey: 'strawberry',
        keyNutrients: 'Vitamin C, Bioflavonoids, Folate',
        benefit:
            'Vitamin C strengthens tiny mucosal capillaries inside the seminal vesicles and boosts seminal antioxidant capacity.',
        servingTip: '1 cup fresh strawberries or 1 orange daily.',
      ),
      OrganFruit(
        name: 'Tomatoes',
        imageKey: 'tomato',
        keyNutrients: 'Lycopene, Potassium, Vitamin C',
        benefit:
            'Supports anti-inflammatory health of the entire prostate–seminal vesicle complex.',
        servingTip: 'Cooked or fresh tomatoes paired with olive oil several times weekly.',
      ),
    ],
    nutritionTips: [
      'Drink 2–2.5 L of water daily to maintain thin, healthy seminal vesicle secretions',
      'Favor Mediterranean whole fruits, olive oil, nuts, and fish to keep pelvic vessels resilient',
    ],
    avoidList: [
      'Uncontrolled high blood pressure and heavy binge alcohol (both irritate pelvic venules)',
      'Ignoring persistent blood in semen beyond a single brief episode',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Targeted Antibiotics (Bacterial Seminal Vesiculitis)',
        examples: 'Doxycycline, Trimethoprim-Sulfamethoxazole, Levofloxacin (culture-guided)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Clears confirmed bacterial infection inside the seminal vesicle and adjacent prostate ducts.',
        doctorGuidance:
            'Prescribed after urinalysis/STI screen; most isolated young-adult hematospermia clears spontaneously once infection is ruled out.',
      ),
      OrganMedicine(
        drugClass: 'Anti-Inflammatories & Blood Pressure Control',
        examples: 'Short-term Ibuprofen (comfort); Antihypertensives if BP is elevated',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Calms mild non-infectious glandular irritation and lowers fragile capillary pressure.',
        doctorGuidance:
            'Avoid aspirin/NSAIDs if bleeding is related to a clotting issue or blood thinner — review with your doctor first.',
      ),
      OrganMedicine(
        drugClass: 'Alpha-Blockers (Coexisting Pelvic Outlet Tension)',
        examples: 'Tamsulosin, Alfuzosin (urologist-guided)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Reduces ejaculatory duct backpressure and pelvic outlet spasm.',
        doctorGuidance:
            'Note that alpha-blockers can occasionally cause harmless retrograde (dry) ejaculation while on therapy.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Deep Pelvic Floor Release & Hip Mobility',
        category: 'Pelvic Floor',
        durationSeconds: 180,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Reduces pelvic venous congestion and relaxes deep pelvic floor muscles surrounding the prostate and seminal vesicles.',
        steps: [
          'Kneel into wide-knee Child’s Pose with forehead resting on mat or pillow.',
          'Breathe deeply into the lower back and pelvis for 8 slow breaths.',
          'Transition to Happy Baby or gentle figure-4 hip stretch for 30 seconds each side.',
        ],
      ),
      OrganExercise(
        name: 'Vascular Cardio Walk',
        category: 'Cardio',
        durationSeconds: 1200,
        frequency: '5 days/week',
        difficulty: 'Beginner',
        benefit:
            'Lowers blood pressure and promotes smooth pelvic circulation.',
        steps: [
          'Walk briskly for 20 minutes keeping relaxed upright posture and steady breathing.',
        ],
      ),
    ],
    imageCaption: 'Sagittal diagram of the male pelvic organs showing the seminal vesicles posterior to the bladder.',
  ),

  // =========================================================================
  // FEMALE-SPECIFIC ORGANS (4 organs -> 31 shared + 4 = 35 Female Organs!)
  // =========================================================================

  // 32F. UTERUS (WOMB)
  OrganInfo(
    id: 'uterus',
    name: 'Uterus (Womb)',
    subtitle: 'Remarkable muscular organ of menstruation & pregnancy',
    latinName: 'Uterus',
    system: BodySystem.reproductive,
    region: BodyRegion.pelvis,
    visibility: OrganVisibility.femaleOnly,
    mapX: 0.50,
    mapY: 0.71,
    location: 'Central female pelvis nestled between the urinary bladder and rectum',
    avgMetrics: '7.5 cm pear-shaped (~60 g) • Expands up to 500x in volume during pregnancy!',
    summary:
        'Composed of the cycling inner endometrium, powerful smooth-muscle myometrium, and lower cervix, the uterus renews its lining each month in rhythm with ovarian hormones and nurtures developing human life during gestation.',
    keyFunctions: [
      'Cyclical endometrial renewal driven by estrogen and progesterone',
      'Implantation, placental nourishment, and labor contractions during pregnancy',
      'Cervical mucus barrier protecting the upper reproductive tract from pathogens',
    ],
    maleNote:
        'Female-specific reproductive organ.',
    femaleNote:
        'Routine cervical cancer screening (Pap smear / HPV testing starting at age 21–25 per guidelines) plus HPV vaccination prevents >90% of cervical cancers; any bleeding AFTER menopause always deserves prompt gynecologic ultrasound evaluation.',
    healthyHabits: [
      'Stay up to date with recommended Pap / HPV cervical screenings and HPV vaccination',
      'Track menstrual cycle length, flow heaviness, and pain in a log so shifts are spotted early',
      'Strengthen pelvic floor and core stability to support uterine position lifelong',
    ],
    diseases: [
      OrganDisease(
        name: 'Uterine Fibroids (Leiomyomas)',
        severity: 'Common',
        summary:
            'Very common, non-cancerous smooth-muscle growths in the uterine wall (affecting up to 70% of women by age 50).',
        symptoms: [
          'Heavy or prolonged menstrual bleeding leading to iron-deficiency fatigue',
          'Pelvic fullness, frequent urination, or constipation from pressure',
          'Many fibroids cause zero symptoms and need only observation',
        ],
        redFlags:
            'Soaking through a pad/tampon every hour for 2+ hours, passing large clots with dizziness, or any bleeding after menopause requires urgent medical care.',
        prevention:
            'Vitamin D sufficiency, green tea/plant-rich Mediterranean nutrition, and healthy weight correlate with lower fibroid growth.',
      ),
      OrganDisease(
        name: 'Endometriosis & Adenomyosis',
        severity: 'Chronic',
        summary:
            'Endometrial-like tissue growing outside the uterus (endometriosis) or into the uterine muscle wall (adenomyosis).',
        symptoms: [
          'Severe menstrual cramps disrupting work or school (dysmenorrhea)',
          'Chronic pelvic pain, painful intercourse, or painful bowel movements during periods',
          'Fertility challenges or heavy bleeding',
        ],
        redFlags:
            'Sudden severe one-sided pelvic pain with fever, fainting, or positive pregnancy test requires emergency ER evaluation.',
        prevention:
            'Do NOT normalize debilitating period pain — early gynecology diagnosis and hormonal/pelvic-floor therapy dramatically improve quality of life.',
      ),
      OrganDisease(
        name: 'Cervical Dysplasia & Endometrial Hyperplasia',
        severity: 'Chronic',
        summary:
            'Treatable precancerous cellular changes of the cervix (HPV-linked) or uterine lining (unopposed estrogen).',
        symptoms: [
          'Cervical changes are silent early (detected cleanly on Pap/HPV tests)',
          'Unscheduled bleeding between periods or any postmenopausal bleeding',
        ],
        redFlags:
            'Any vaginal bleeding after 12 consecutive months without a period (postmenopausal bleeding) warrants prompt endometrial check.',
        prevention:
            'HPV vaccination, regular cervical screening, smoking cessation, and maintaining healthy metabolic insulin/estrogen balance.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Raspberries & Berries',
        imageKey: 'raspberry',
        keyNutrients: 'Vitamin C, High Fiber, Ellagic Acid, Folate',
        benefit:
            'Fiber supports healthy hepatic estrogen clearance while Vitamin C boosts iron absorption to offset menstrual iron loss.',
        servingTip: '1 cup fresh berries daily.',
      ),
      OrganFruit(
        name: 'Oranges & Citrus',
        imageKey: 'orange',
        keyNutrients: 'Vitamin C, Folate, Flavonoids (Hesperidin)',
        benefit:
            'Large Harvard cohort studies found higher citrus fruit consumption associated with lower uterine fibroid and endometriosis risk.',
        servingTip: '1 whole orange or grapefruit daily.',
      ),
      OrganFruit(
        name: 'Pomegranate & Dates',
        imageKey: 'pomegranate',
        keyNutrients: 'Polyphenols, Potassium, Iron-supporting Vitamin C, Magnesium',
        benefit:
            'Supports healthy pelvic blood flow and replenishes micronutrients around menstruation.',
        servingTip: '1/2 cup pomegranate arils or 2 dates with almonds.',
      ),
    ],
    nutritionTips: [
      'Ensure adequate iron (paired with Vitamin C fruits), folate (critical during reproductive years), Vitamin D, and magnesium',
      'Anti-inflammatory omega-3 fats and ginger help ease prostaglandin-driven menstrual cramping',
    ],
    avoidList: [
      'Smoking (doubles cervical dysplasia/cancer risk) and excess ultra-processed trans fats',
      'Ignoring severe pain or heavy bleeding that causes persistent fatigue/anemia',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'NSAIDs & Tranexamic Acid (Cramp & Heavy Bleeding Relief)',
        examples: 'Ibuprofen, Naproxen (prostaglandin blockers); Tranexamic Acid (Rx non-hormonal bleed reducer)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'NSAIDs taken right at cramp onset cut painful uterine prostaglandins; tranexamic acid cuts heavy menstrual flow by ~40–50%.',
        doctorGuidance:
            'Take NSAIDs with food; tranexamic acid is avoided in patients with blood-clot history — discuss with your gynecologist.',
      ),
      OrganMedicine(
        drugClass: 'Hormonal Modulators & Levonorgestrel IUD',
        examples: 'Levonorgestrel IUD, Combined Oral Contraceptives, Norethindrone, Elagolix/Relugolix (fibroids/endo)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Thins the endometrial lining, sharply lowers heavy bleeding, and suppresses endometriosis/fibroid pain.',
        doctorGuidance:
            'Choose tailored options with an OB/GYN reviewing migraine-with-aura, blood pressure, and fertility goals.',
      ),
      OrganMedicine(
        drugClass: 'Iron Replacement & HPV Vaccine Prevention',
        examples: 'Oral Ferrous Bisglycinate / IV Iron (anemia); 9-Valent HPV Vaccine',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Rebuilds depleted iron stores from heavy periods and prevents high-risk HPV cervical disease.',
        doctorGuidance:
            'Check serum ferritin (not just hemoglobin) to confirm iron stores are fully restored.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Pelvic Floor (Kegel) & Deep Core Support',
        category: 'Pelvic Floor',
        durationSeconds: 180,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Prevents uterine/pelvic organ prolapse, improves postpartum recovery, and enhances pelvic circulation.',
        steps: [
          'Sit or lie comfortably with relaxed shoulders and glutes.',
          'Exhale gently while lifting the pelvic floor upward and inward for 5 seconds.',
          'Inhale and completely release/soften the pelvic floor for 5 full seconds.',
          'Complete 10 smooth reps (note: if you have endometriosis pelvic pain, emphasize the full relaxation phase!).',
        ],
      ),
      OrganExercise(
        name: 'Cramp-Easing Reclined Butterfly & Cat-Cow',
        category: 'Mobility',
        durationSeconds: 240,
        frequency: 'During cycle or daily',
        difficulty: 'Beginner',
        benefit:
            'Releases tight pelvic ligaments, lowers uterine prostaglandin cramping, and boosts soothing endorphins.',
        steps: [
          'Perform 8 slow Cat-Cow spinal breaths on hands and knees.',
          'Lie back into Reclined Butterfly (soles of feet together, pillows under knees) for 2 minutes of slow belly breathing.',
        ],
      ),
    ],
    imageCaption: 'Female reproductive system showing the uterus, endometrium, myometrium, and cervix.',
  ),

  // 33F. OVARIES
  OrganInfo(
    id: 'ovaries',
    name: 'Ovaries',
    subtitle: 'Almond-sized architects of estrogen, progesterone & ovulation',
    latinName: 'Ovaria',
    system: BodySystem.reproductive,
    region: BodyRegion.pelvis,
    visibility: OrganVisibility.femaleOnly,
    mapX: 0.415,
    mapY: 0.70,
    location: 'Paired pelvic organs flanking both sides of the uterus',
    avgMetrics: '3–4 cm almond-shaped pair • Secrete estrogen, progesterone & small testosterone',
    summary:
        'Each month, ovarian follicles mature under pituitary FSH/LH guidance to release an egg while secreting estradiol and progesterone — master hormones that protect not only fertility, but also female heart vessels, bone density, skin collagen, and brain health.',
    keyFunctions: [
      'Monthly follicular maturation and ovulation of an oocyte',
      'Estradiol production protecting cardiovascular endothelium, bones, and mood',
      'Progesterone secretion after ovulation stabilizing the uterine lining and calming sleep',
    ],
    maleNote:
        'Female-specific endocrine and reproductive gonads.',
    femaleNote:
        'PCOS affects ~1 in 10 reproductive-age women (closely tied to insulin sensitivity), and perimenopause typically begins in the 40s — recognizing symptoms early enables individualized nutrition, exercise, and evidence-based hormone/metabolic care.',
    healthyHabits: [
      'Stabilize blood glucose through fiber, protein, and resistance training (key for healthy ovulation & PCOS)',
      'Avoid smoking — cigarette toxins accelerate ovarian follicle depletion and bring menopause 1–2 years earlier',
      'Report persistent (>2 weeks) new daily abdominal bloating, early fullness, and pelvic pressure to your doctor promptly',
    ],
    diseases: [
      OrganDisease(
        name: 'Polycystic Ovary Syndrome (PCOS)',
        severity: 'Common',
        summary:
            'Endocrine-metabolic syndrome involving irregular ovulation, insulin resistance, and elevated androgens.',
        symptoms: [
          'Irregular, infrequent, or missed menstrual periods',
          'Hormonal jawline acne, excess facial/body hair, or scalp thinning',
          'Weight gain around the waist or difficulty conceiving',
        ],
        redFlags:
            'Long stretches (>3 months) without a period can allow endometrial lining buildup — discuss safe cycle regulation with your doctor.',
        prevention:
            'Low-glycemic whole-food eating, strength training for insulin sensitivity, and quality sleep dramatically improve PCOS cycles.',
      ),
      OrganDisease(
        name: 'Ovarian Cysts & Ovarian Torsion',
        severity: 'Common',
        summary:
            'Fluid-filled sacs (most are benign functional ovulation cysts that resolve on their own within 1–3 cycles).',
        symptoms: [
          'Usually silent, or dull one-sided lower pelvic twinge around mid-cycle',
          'Sudden sharp pelvic pain if a cyst ruptures or twists',
        ],
        redFlags:
            'Sudden severe agonizing one-sided lower pelvic pain with nausea/vomiting or fainting signals ovarian torsion or hemorrhagic rupture — urgent ER emergency!',
        prevention:
            'Follow-up pelvic ultrasound when advised to confirm functional cysts shrink cleanly.',
      ),
      OrganDisease(
        name: 'Perimenopause / Menopause Transition & Ovarian Cancer Awareness',
        severity: 'Chronic',
        summary:
            'Natural decline in ovarian hormone production (avg age 51) plus awareness of subtle persistent ovarian warning signs.',
        symptoms: [
          'Hot flashes, night sweats, sleep shifts, vaginal dryness, and joint stiffness (perimenopause)',
          'Persistent daily bloating, pelvic pain, early fullness, and urinary urgency >2 weeks (warrants ovarian check)',
        ],
        redFlags:
            'Know BRCA1/BRCA2 family history (breast/ovarian cancer in relatives) and evaluate persistent new bloating/pelvic pressure promptly.',
        prevention:
            'Genetic counseling if strong family history; strength training + balanced hormone care during menopause transition.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Berries (Blueberries & Strawberries)',
        imageKey: 'blueberry',
        keyNutrients: 'Low-Glycemic Antioxidants, Anthocyanins, Folate',
        benefit:
            'Protects oocyte quality from oxidative stress and supports insulin sensitivity crucial in PCOS.',
        servingTip: '1 cup mixed berries paired with Greek yogurt or chia seeds.',
      ),
      OrganFruit(
        name: 'Avocado',
        imageKey: 'avocado',
        keyNutrients: 'Monounsaturated Fats, Folate, Vitamin E, Potassium',
        benefit:
            'Healthy unsaturated fats and folate nourish ovarian steroid hormone synthesis and follicular health.',
        servingTip: '1/2 fresh avocado daily.',
      ),
      OrganFruit(
        name: 'Apples & Pears',
        imageKey: 'pear',
        keyNutrients: 'Low-GI Soluble Fiber, Polyphenols, Gentle Prebiotics',
        benefit:
            'Helps steady post-meal insulin and supports smooth estrogen metabolism through the gut-liver axis.',
        servingTip: '1 whole fruit with nut butter for balanced blood sugar.',
      ),
    ],
    nutritionTips: [
      'Pair low-glycemic fruits with protein/healthy fat (nuts, seeds, yogurt) to keep insulin smooth for healthy ovulation',
      'Ensure Vitamin D, omega-3s, and folate (400 mcg/day during reproductive years)',
    ],
    avoidList: [
      'Smoking and excess sugary refined drinks that drive insulin spikes and excess ovarian androgens',
      'Extreme crash under-eating or excessive endurance overtraining without fuel (can trigger hypothalamic amenorrhea)',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Insulin Sensitizers & Cycle Regulators (PCOS)',
        examples: 'Metformin, Myo-Inositol (supplement), Combined Contraceptives, Spironolactone (anti-androgen)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Restores regular ovulation, protects the uterine lining, and calms acne/androgen symptoms in PCOS.',
        doctorGuidance:
            'Spironolactone must NOT be used during pregnancy; pair with reliable contraception if sexually active.',
      ),
      OrganMedicine(
        drugClass: 'Evidence-Based Menopausal Hormone Therapy (MHT) & Non-Hormonal Options',
        examples: 'Transdermal Estradiol + Micronized Progesterone (if uterus present); Fezolinetant (non-hormonal hot-flash therapy)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Relieves severe hot flashes, night sweats, and protects bone mineral density during menopause transition.',
        doctorGuidance:
            'Individualize timing and route (transdermal patch/gel has lower clot risk) with a menopause-trained clinician.',
      ),
      OrganMedicine(
        drugClass: 'Ovulation Induction (Fertility Care)',
        examples: 'Letrozole (1st-line PCOS ovulation support), Clomiphene Citrate',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Gently stimulates healthy single-follicle ovulation when trying to conceive.',
        doctorGuidance:
            'Prescribed and monitored via ultrasound/labs by an OB/GYN or reproductive endocrinologist.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Insulin-Balancing Resistance Circuit (PCOS & Menopause)',
        category: 'Strength',
        durationSeconds: 900,
        frequency: '3 days/week',
        difficulty: 'Moderate',
        benefit:
            'Improves insulin sensitivity, lowers excess ovarian androgens in PCOS, and preserves bone/muscle through perimenopause.',
        steps: [
          'Perform 12 bodyweight or dumbbell squats.',
          'Perform 10 glute bridges with 2-second pause at top.',
          'Perform 10 incline push-ups and 10 resistance-band rows.',
          'Rest 60 seconds and complete 3 smooth rounds.',
        ],
      ),
      OrganExercise(
        name: 'Stress-Calming Yin Hip & Belly Breath',
        category: 'Mobility',
        durationSeconds: 180,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Lowers stress cortisol that otherwise disrupts delicate HPO (hypothalamic-pituitary-ovarian) ovulation signaling.',
        steps: [
          'Sit comfortably in gentle cross-legged or butterfly pose.',
          'Take 12 slow nasal breaths (4 sec in, 6 sec out), softening jaw and lower abdomen.',
        ],
      ),
    ],
    imageCaption: 'Internal anatomy of the human ovary illustrating developing follicles, ovulation, and corpus luteum.',
  ),

  // 34F. FALLOPIAN TUBES
  OrganInfo(
    id: 'fallopian_tubes',
    name: 'Fallopian Tubes',
    subtitle: 'Delicate ciliated bridges guiding egg transport & fertilization',
    latinName: 'Tubae uterinae',
    system: BodySystem.reproductive,
    region: BodyRegion.pelvis,
    visibility: OrganVisibility.femaleOnly,
    mapX: 0.585,
    mapY: 0.695,
    location: 'Paired delicate ducts arching from each ovary into the upper uterus',
    avgMetrics: '10–12 cm long • Fringed fimbriae & microscopic sweeping cilia',
    summary:
        'Each fallopian tube opens near its ovary with feather-like fimbriae that sweep up the released egg after ovulation; microscopic beating cilia and smooth muscle gently guide the egg (and early fertilized embryo) into the uterus over 3–5 days.',
    keyFunctions: [
      'Active capture of the ovulated egg via sweeping fimbriae',
      'Optimal fluid microenvironment where natural fertilization takes place (ampulla)',
      'Precision ciliated transport ensuring the embryo arrives in the uterus at implantation readiness',
    ],
    maleNote:
        'Female-specific reproductive conduit.',
    femaleNote:
        'Because fallopian tubes are narrower than a pencil lead inside, silent pelvic infections (chlamydia/gonorrhea) can scar delicate cilia quickly — annual routine STI screening under age 25 (or with new partners) and prompt antibiotic care protect tubal health and prevent ectopic pregnancy.',
    healthyHabits: [
      'Complete annual routine chlamydia/gonorrhea screening when sexually active under 25 or with new partners',
      'Never use harsh vaginal douches (douching pushes bacteria upward toward the uterus and tubes)',
      'Avoid smoking — nicotine directly impairs tubal ciliary beating and doubles ectopic pregnancy risk',
    ],
    diseases: [
      OrganDisease(
        name: 'Pelvic Inflammatory Disease (PID / Salpingitis)',
        severity: 'Urgent',
        summary:
            'Ascending bacterial infection inflaming the fallopian tubes that can cause chronic pain or tubal scarring if delayed.',
        symptoms: [
          'Bilateral lower abdominal or pelvic aching',
          'Unusual vaginal discharge, pain during sex, or bleeding between periods',
          'Fever, chills, or painful urination (sometimes mild/subtle!)',
        ],
        redFlags:
            'High fever, severe pelvic pain, vomiting, or fainting requires immediate ER IV antibiotics to prevent tubo-ovarian abscess.',
        prevention:
            'Barrier protection, routine STI testing, partner treatment, and zero vaginal douching.',
      ),
      OrganDisease(
        name: 'Ectopic Pregnancy',
        severity: 'Urgent',
        summary:
            'Medical emergency where a fertilized egg implants inside a fallopian tube instead of the uterine cavity.',
        symptoms: [
          'Missed period / positive pregnancy test paired with sharp one-sided lower belly pain',
          'Light or irregular vaginal spotting',
          'Shoulder-tip pain, weakness, or dizziness/fainting if bleeding internally',
        ],
        redFlags:
            'LIFE-THREATENING EMERGENCY: Positive pregnancy test + one-sided pelvic pain, shoulder-tip pain, or dizziness -> go to the ER immediately!',
        prevention:
            'Early first-trimester ultrasound confirmation (especially if history of PID, tubal surgery, or prior ectopic) and smoking cessation.',
      ),
      OrganDisease(
        name: 'Hydrosalpinx & Tubal Factor Blockage',
        severity: 'Chronic',
        summary:
            'Fluid-filled blocked fallopian tube resulting from prior infection, endometriosis, or abdominal surgery.',
        symptoms: [
          'Often symptom-free until discovered during fertility evaluation (HSG ultrasound)',
          'Occasional intermittent dull one-sided pelvic ache',
        ],
        redFlags:
            'New sudden fever or sharp pain requires prompt imaging to rule out infection or torsion.',
        prevention:
            'Prompt treatment of pelvic infections and endometriosis protects delicate tubal patency.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Oranges & Grapefruit',
        imageKey: 'orange',
        keyNutrients: 'Vitamin C, Folate, Bioflavonoids',
        benefit:
            'Supports mucosal immune defense and healthy ciliated epithelial tissue integrity.',
        servingTip: '1 whole fresh citrus fruit daily.',
      ),
      OrganFruit(
        name: 'Blueberries & Cranberries',
        imageKey: 'cranberry',
        keyNutrients: 'Polyphenols, Proanthocyanidins, Vitamin C',
        benefit:
            'Anti-inflammatory berries help protect delicate pelvic vasculature and mucosal healing.',
        servingTip: '1/2 cup mixed berries daily.',
      ),
      OrganFruit(
        name: 'Papaya & Mango',
        imageKey: 'mango',
        keyNutrients: 'Vitamin A (Beta-carotene), Vitamin C, Folate',
        benefit:
            'Vitamin A is essential for maintaining healthy mucus-secreting and ciliated epithelial linings.',
        servingTip: '1/2 cup ripe mango or papaya 3–4 times weekly.',
      ),
    ],
    nutritionTips: [
      'Ensure adequate Vitamin A (from colorful fruits/veggies), Vitamin C, zinc, and folate for healthy mucosal immunity',
      'Stay well hydrated to support healthy reproductive tract secretions',
    ],
    avoidList: [
      'Smoking (directly paralyzes fallopian cilia and elevates ectopic risk)',
      'Vaginal douching or delaying care for pelvic pain/unusual discharge',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'CDC-Guideline PID Combination Antibiotics',
        examples: 'Ceftriaxone IM + Doxycycline + Metronidazole (14-day outpatient protocol)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Rapidly eliminates polymicrobial pelvic pathogens to preserve delicate tubal cilia and fertility.',
        doctorGuidance:
            'Complete all 14 days even when pain improves in 48 hours; sexual partner(s) must also be treated simultaneously.',
      ),
      OrganMedicine(
        drugClass: 'Early Ectopic Medical Therapy (Specialist Care)',
        examples: 'Methotrexate (select early unruptured ectopic pregnancies under close OB/GYN monitoring)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Safely resolves an early unruptured tubal pregnancy without surgery while preserving the tube.',
        doctorGuidance:
            'Requires strict serial beta-hCG blood tests until zero; unstable or ruptured ectopics require immediate laparoscopic surgery.',
      ),
      OrganMedicine(
        drugClass: 'Preconception Folic Acid & Gentle Pain Relief',
        examples: 'Folic Acid 400–800 mcg daily; Acetaminophen / Ibuprofen (non-pregnant comfort)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Folate supports healthy early embryonic neural tube development during tubal-to-uterine transit.',
        doctorGuidance:
            'Avoid NSAIDs if there is any possibility of early pregnancy until confirmed.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Pelvic Circulation Walking & Hip Circles',
        category: 'Mobility',
        durationSeconds: 900,
        frequency: 'Daily (when healthy)',
        difficulty: 'Beginner',
        benefit:
            'Encourages gentle pelvic blood flow and lymphatic drainage around the adnexa.',
        steps: [
          'Start with 2 minutes of slow standing hip circles (10 clockwise, 10 counter-clockwise).',
          'Walk briskly and smoothly for 13 minutes.',
          'Note: Never exercise through sharp one-sided pelvic pain or suspected ectopic/PID — seek urgent medical care.',
        ],
      ),
      OrganExercise(
        name: 'Supine Pelvic Tilt & Diaphragmatic Breath',
        category: 'Mobility',
        durationSeconds: 150,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Gently mobilizes pelvic tissues and relaxes tension across the lower abdomen.',
        steps: [
          'Lie on your back with knees bent and feet flat.',
          'Rock pelvis softly on each slow exhale (12 smooth reps), finishing with 5 calm belly breaths.',
        ],
      ),
    ],
    imageCaption: 'Female pelvic anatomy showing the fallopian tubes and fringed fimbriae arching over the ovaries.',
  ),

  // 35F. MAMMARY GLANDS (BREASTS)
  OrganInfo(
    id: 'mammary_glands',
    name: 'Mammary Glands (Breasts)',
    subtitle: 'Specialized glandular tissue for nourishment & lactation',
    latinName: 'Glandulae mammariae',
    system: BodySystem.reproductive,
    region: BodyRegion.chest,
    visibility: OrganVisibility.femaleOnly,
    mapX: 0.62,
    mapY: 0.305,
    location: 'Anterior chest wall overlying the pectoralis major muscles',
    avgMetrics: '15–20 glandular lobules & lactiferous ducts surrounded by supportive stroma',
    summary:
        'Comprised of milk-producing lobules, branching lactiferous ducts, supportive Cooper’s ligaments, and rich lymphatic drainage, the mammary glands respond dynamically to estrogen, progesterone, prolactin, and oxytocin to nourish infants with immunologically rich breast milk.',
    keyFunctions: [
      'Synthesis and secretion of tailored nutrition and maternal IgA antibodies during lactation',
      'Dynamic hormone responsiveness across menstrual cycles, pregnancy, and menopause',
      'Extensive axillary lymphatic network draining anterior chest tissue',
    ],
    maleNote:
        'Though males have small rudimentary breast tissue behind the nipple (and rarely can develop benign gynecomastia or <1% of breast cancers), mature functional mammary glands are a hallmark female organ.',
    femaleNote:
        'Current USPSTF guidelines recommend biennial screening mammography starting at age 40 (or earlier/with MRI for dense breasts or BRCA/family history) — catching localized breast cancer early delivers a ~99% 5-year survival rate!',
    healthyHabits: [
      'Know your normal breast look and feel ("breast self-awareness") and follow screening mammograms starting at age 40',
      'Limit or avoid alcohol — even moderate alcohol increases lifetime estrogen-sensitive breast cancer risk',
      'Exercise 150+ min/week and maintain healthy post-menopausal weight (reduces breast cancer risk by ~20–25%)',
    ],
    diseases: [
      OrganDisease(
        name: 'Benign Fibrocystic Changes & Fibroadenomas',
        severity: 'Common',
        summary:
            'Hormone-responsive tender lumpiness or smooth, rubbery, movable non-cancerous nodules (very common in ages 20–50).',
        symptoms: [
          'Cyclical tenderness, fullness, or ropey texture peaking right before periods',
          'Smooth, well-defined, easily movable marble-like lump (fibroadenoma)',
        ],
        redFlags:
            'Always have ANY new dominant persistent lump evaluated by a clinician with ultrasound/mammogram — never guess by touch alone.',
        prevention:
            'Supportive fitted bra, moderating excess caffeine if tender, and regular clinical checkups.',
      ),
      OrganDisease(
        name: 'Mastitis (Lactational or Non-Lactational)',
        severity: 'Common',
        summary:
            'Painful wedge-shaped breast duct inflammation or bacterial infection, most common during breastfeeding.',
        symptoms: [
          'Red, warm, swollen, tender wedge-shaped area on one breast',
          'Sudden fever, body aches, and flu-like chills',
        ],
        redFlags:
            'Spreading redness, fluctuating painful lump (abscess), or worsening fever past 24–48 hours needs prompt antibiotics/ultrasound.',
        prevention:
            'Gentle physiological breastfeeding on demand, cool compresses, avoiding aggressive deep massage, and prompt latch support.',
      ),
      OrganDisease(
        name: 'Breast Cancer',
        severity: 'Urgent',
        summary:
            'Abnormal growth arising in milk ducts (ductal) or lobules — extraordinarily treatable when detected early on screening.',
        symptoms: [
          'Often completely silent early (caught on screening mammogram!)',
          'New firm painless lump, skin dimpling ("orange-peel"), newly inverted nipple, or bloody one-sided nipple discharge',
        ],
        redFlags:
            'Any new persistent lump, skin dimpling/redness, nipple retraction, or bloody discharge warrants prompt diagnostic imaging.',
        prevention:
            'Screening mammograms at 40+, regular aerobic/strength exercise, minimizing alcohol, and genetic counseling if family history exists.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Blueberries & Blackberries',
        imageKey: 'blueberry',
        keyNutrients: 'Anthocyanins, Ellagic Acid, Fiber, Vitamin C',
        benefit:
            'Polyphenol antioxidants and fiber support balanced estrogen metabolism and healthy cellular DNA repair.',
        servingTip: '1 cup fresh or frozen berries daily.',
      ),
      OrganFruit(
        name: 'Pomegranate',
        imageKey: 'pomegranate',
        keyNutrients: 'Ellagitannins, Polyphenols, Vitamin C',
        benefit:
            'Rich anti-inflammatory phytochemicals studied for supporting balanced estrogen-receptor tissue wellness.',
        servingTip: '1/2 cup fresh ruby pomegranate arils several times weekly.',
      ),
      OrganFruit(
        name: 'Apples, Pears & Peaches',
        imageKey: 'peach',
        keyNutrients: 'Carotenoids, Soluble Fiber, Phenolic Acids',
        benefit:
            'Large prospective women’s cohorts associate higher fiber and carotenoid fruit intake with lower breast cancer incidence.',
        servingTip: '2 servings of colorful whole fruits daily alongside cruciferous veggies.',
      ),
    ],
    nutritionTips: [
      'Whole-food Mediterranean eating (extra-virgin olive oil, berries, legumes, leafy greens, whole soy) is consistently linked with optimal breast health',
      'Limit alcohol strictly — zero or minimal intake is the clearest modifiable dietary reducer of breast risk',
    ],
    avoidList: [
      'Regular alcohol consumption, tobacco smoking, and sedentary post-menopausal weight gain',
      'Skipping recommended screening mammograms due to fear — early imaging saves lives gently',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Antibiotics & Anti-Inflammatories (Mastitis Care)',
        examples: 'Dicloxacillin or Cephalexin (Rx for bacterial mastitis); Ibuprofen + cool compresses',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Clears Staphylococcus breast duct infection safely while allowing continued comfortable breastfeeding.',
        doctorGuidance:
            'Modern Academy of Breastfeeding Medicine guidance favors gentle ice + NSAIDs first for early ductal inflammation, adding antibiotics if symptoms persist >24 hrs or worsen.',
      ),
      OrganMedicine(
        drugClass: 'Targeted Breast Cancer & Risk-Reduction Therapies (Oncology)',
        examples: 'Tamoxifen, Anastrozole / Letrozole, Trastuzumab (HER2+), CDK4/6 inhibitors',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Blocks hormone-driven or HER2-driven tumor growth with remarkable long-term cure and survival rates.',
        doctorGuidance:
            'Personalized by breast oncologists based on tumor receptor biology (ER/PR/HER2) and genetics.',
      ),
      OrganMedicine(
        drugClass: 'Cyclical Breast Tenderness Relief (Mastalgia)',
        examples: 'Topical Diclofenac gel (targeted pain), Acetaminophen, Vitamin E (supportive)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Eases benign cyclical premenstrual breast soreness safely.',
        doctorGuidance:
            'Confirm with a clinician that persistent one-sided focal breast pain has been properly imaged.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Chest Posture & Axillary Lymph Flow',
        category: 'Strength',
        durationSeconds: 300,
        frequency: '3–4 days/week',
        difficulty: 'Beginner',
        benefit:
            'Strengthens underlying pectoral and upper-back posture muscles while promoting brisk axillary lymphatic circulation.',
        steps: [
          'Perform 12 controlled wall or incline push-ups with elbows at a 45-degree angle.',
          'Perform 12 resistance-band pull-aparts squeezing shoulder blades smoothly together.',
          'Finish with a 30-second gentle doorway chest stretch and 6 deep rib breaths.',
        ],
      ),
      OrganExercise(
        name: 'Risk-Reducing Brisk Aerobic Cardio',
        category: 'Cardio',
        durationSeconds: 1800,
        frequency: '5 days/week (150+ min/wk)',
        difficulty: 'Moderate',
        benefit:
            'Lowers circulating excess insulin and estrogen levels, cutting breast cancer risk by ~20% across major global studies.',
        steps: [
          'Wear a comfortable, well-fitted supportive sports bra.',
          'Walk briskly, swim, dance, or cycle at moderate effort for 30 minutes.',
        ],
      ),
    ],
    imageCaption: 'Cross-sectional anatomy of the female mammary gland showing lobules, ducts, stroma, and chest wall.',
  ),
];
