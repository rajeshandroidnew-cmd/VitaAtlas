import '../models/organ_models.dart';

const List<OrganInfo> organsPart2 = [
  // 14. THYMUS GLAND
  OrganInfo(
    id: 'thymus',
    name: 'Thymus Gland',
    subtitle: 'T-cell training academy of adaptive immunity',
    latinName: 'Thymus',
    system: BodySystem.lymphatic,
    region: BodyRegion.chest,
    visibility: OrganVisibility.both,
    mapX: 0.455,
    mapY: 0.258,
    location: 'Upper anterior mediastinum behind the top of the sternum',
    avgMetrics: '30–40 g in adolescence • Gradually involutes in adulthood',
    summary:
        'Sitting just in front of the heart’s major vessels, the thymus matures bone-marrow stem cells into self-tolerant T-lymphocytes capable of attacking viruses and cancer cells without attacking your own tissues.',
    keyFunctions: [
      'Positive and negative selection of T-cells to establish immune self-tolerance',
      'Secretion of thymosin and thymopoietin immune-maturing peptides',
      'Lifelong immune repertoire establishment protecting against infections and malignancy',
    ],
    maleNote:
        'Higher androgen levels accelerate age-related thymic involution slightly earlier in men, making regular aerobic exercise, zinc/vitamin D sufficiency, and vaccinations key for adult T-cell resilience.',
    femaleNote:
        'Women maintain stronger baseline T-cell responses across adulthood, though autoimmune thymic disorders like myasthenia gravis (especially early-onset) occur more frequently in young adult women.',
    healthyHabits: [
      'Engage in regular moderate aerobic & resistance exercise (shown to slow age-related immune senescence)',
      'Get adequate sleep (7–9 hours) — T-cell priming peaks during deep sleep',
      'Maintain sufficient zinc, vitamin D, and protein intake',
    ],
    diseases: [
      OrganDisease(
        name: 'Myasthenia Gravis (Thymic Hyperplasia)',
        severity: 'Chronic',
        summary:
            'Autoimmune disorder where antibodies disrupt nerve-muscle junctions, often linked to thymic enlargement.',
        symptoms: [
          'Drooping eyelids (ptosis) or double vision worsening by evening',
          'Muscle fatigue after chewing, talking, or climbing stairs',
          'Slurred speech or weak neck/limb endurance',
        ],
        redFlags:
            'Difficulty swallowing or progressive shortness of breath signals myasthenic crisis — call emergency services immediately.',
        prevention:
            'Early neurology evaluation of fluctuating muscle weakness and avoiding aggravating drugs when diagnosed.',
      ),
      OrganDisease(
        name: 'Thymoma (Thymic Tumor)',
        severity: 'Chronic',
        summary:
            'Slow-growing tumor of thymic epithelial cells located in the upper front chest.',
        symptoms: [
          'Often discovered incidentally on chest imaging',
          'Persistent cough, chest pressure, or shortness of breath',
          'Occasionally accompanied by myasthenia gravis symptoms',
        ],
        redFlags:
            'Facial/neck swelling with prominent chest veins (SVC syndrome) requires urgent medical evaluation.',
        prevention:
            'Promptly investigate persistent unexplained anterior chest symptoms or autoimmune weakness.',
      ),
      OrganDisease(
        name: 'Age-Related Immunosenescence',
        severity: 'Common',
        summary:
            'Gradual decline in naive T-cell production increasing susceptibility to severe respiratory infections.',
        symptoms: [
          'Slower recovery from seasonal viral illnesses',
          'Increased risk of shingles reactivation or pneumonia',
        ],
        redFlags:
            'Recurrent severe or opportunistic infections warrant formal immunology workup.',
        prevention:
            'Regular aerobic exercise, shingles/flu/pneumococcal vaccines, and anti-inflammatory nutrition.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Kiwi',
        imageKey: 'kiwi',
        keyNutrients: 'Vitamin C, Vitamin E, Folate, Antioxidants',
        benefit:
            'High Vitamin C concentrations accumulate inside T-lymphocytes to support proliferation and oxidative defense.',
        servingTip: '1–2 ripe kiwis daily.',
      ),
      OrganFruit(
        name: 'Guava',
        imageKey: 'guava',
        keyNutrients: 'Vitamin C, Lycopene, Zinc-supporting micronutrients',
        benefit:
            'Rich cellular antioxidant profile protects maturing immune cells from inflammatory stress.',
        servingTip: '1 fresh ripe guava sliced with a pinch of lime.',
      ),
      OrganFruit(
        name: 'Oranges & Citrus',
        imageKey: 'orange',
        keyNutrients: 'Vitamin C, Hesperidin, Beta-cryptoxanthin',
        benefit:
            'Citrus flavonoids support innate and T-cell immune signaling during seasonal illness.',
        servingTip: '1 whole orange or grapefruit (check drug interactions if taking statins/CCBs).',
      ),
    ],
    nutritionTips: [
      'Ensure adequate zinc (pumpkin seeds, legumes, lean meats) — zinc deficiency rapidly shrinks thymic T-cell output',
      'Check Vitamin D levels annually to support balanced immune self-tolerance',
    ],
    avoidList: [
      'Chronic severe sleep deprivation and unmanaged cortisol spikes',
      'Smoking and excessive alcohol, which accelerate T-cell exhaustion',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Acetylcholinesterase Inhibitors (Myasthenia Gravis)',
        examples: 'Pyridostigmine',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Increases acetylcholine availability at neuromuscular junctions to improve muscle strength.',
        doctorGuidance:
            'Timing doses 30–60 minutes before meals aids swallowing; managed closely by a neurologist.',
      ),
      OrganMedicine(
        drugClass: 'Immunomodulators & Targeted Biologics',
        examples: 'Prednisone, Azathioprine, Efgartigimod (specialty neuro-immunology)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Calm autoimmune antibodies targeting neuromuscular or thymic pathways.',
        doctorGuidance:
            'Requires specialist monitoring of blood counts, infection risk, and bone protection.',
      ),
      OrganMedicine(
        drugClass: 'Preventive Adult Immunizations & Vitamin D',
        examples: 'Recombinant Zoster Vaccine, Annual Influenza, Cholecalciferol (Vitamin D3)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Train memory T- and B-cells safely against severe pathogens as thymic output declines with age.',
        doctorGuidance:
            'Confirm your age-appropriate vaccine schedule with your primary care clinician.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Moderate Endurance Cycling or Brisk Walk',
        category: 'Cardio',
        durationSeconds: 1500,
        frequency: '4–5 days/week',
        difficulty: 'Moderate',
        benefit:
            'Studies in lifelong active adults show markedly preserved thymic T-cell output and lower immune aging.',
        steps: [
          'Warm up gently for 3 minutes.',
          'Maintain steady moderate cardio (conversational effort) for 20 minutes.',
          'Avoid overtraining without rest days; cool down for 2 minutes.',
        ],
      ),
      OrganExercise(
        name: 'Chest Opener & Stress-Lowering Breath',
        category: 'Mobility',
        durationSeconds: 120,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Opens anterior chest posture and lowers cortisol, which otherwise suppresses thymic T-cells.',
        steps: [
          'Stand in a doorway with forearms resting gently on the frame.',
          'Step slightly forward to open the upper chest without pain.',
          'Take 8 slow nasal inhales (4 sec) and calm exhales (6 sec).',
        ],
      ),
    ],
    imageCaption: 'Lymphatic system anatomy highlighting the upper-chest thymus gland and lymph pathways.',
  ),

  // 15. LYMPH NODES
  OrganInfo(
    id: 'lymph_nodes',
    name: 'Lymph Nodes',
    subtitle: '600+ immune checkpoints filtering tissue fluid',
    latinName: 'Nodi lymphoidei',
    system: BodySystem.lymphatic,
    region: BodyRegion.systemic,
    visibility: OrganVisibility.both,
    mapX: 0.30,
    mapY: 0.31,
    location: 'Clustered in neck, armpits (axillae), chest, abdomen & groin',
    avgMetrics: '600–700 bean-shaped nodes • 0.5–1.5 cm normal size',
    summary:
        'Connected by delicate lymphatic vessels, hundreds of lymph nodes filter interstitial fluid returning from tissues, trap viruses, bacteria, and abnormal cells, and launch targeted antibody responses.',
    keyFunctions: [
      'Filters 2–4 liters of tissue lymph fluid daily to prevent swelling (edema)',
      'Captures pathogens and presents antigens to B- and T-lymphocytes',
      'Absorbs dietary fats and fat-soluble vitamins (A, D, E, K) from gut lacteals',
    ],
    maleNote:
        'Painless enlarged cervical, axillary, or inguinal lymph nodes lasting >2–4 weeks without an obvious infection warrant prompt physician exam; young men should also never ignore painless groin/supraclavicular nodes.',
    femaleNote:
        'Axillary (underarm) lymph nodes can swell transiently for 2–4 weeks after arm vaccinations or during breast infections; persistent firm, painless underarm nodes should always be evaluated alongside breast imaging.',
    healthyHabits: [
      'Move regularly — unlike blood vessels, the lymphatic system has no heart pump and relies on muscle contraction and deep breathing!',
      'Stay well hydrated so lymph fluid flows freely',
      'Clean skin cuts promptly to prevent bacterial lymphangitis',
    ],
    diseases: [
      OrganDisease(
        name: 'Reactive Lymphadenitis (Swollen Glands)',
        severity: 'Common',
        summary:
            'Temporary, tender enlargement of lymph nodes while actively fighting a throat, dental, ear, or skin infection.',
        symptoms: [
          'Tender, movable pea-to-grape-sized bumps in neck, armpit, or groin',
          'Accompanied by sore throat, cold, or nearby skin scratch',
          'Typically shrinks back within 2–3 weeks as infection clears',
        ],
        redFlags:
            'Hard, rubbery, painless nodes fixed in place, nodes above the collarbone, or nodes paired with drenching night sweats, fever, or unexplained weight loss require urgent evaluation.',
        prevention:
            'Prompt wound hygiene, oral care, and treating bacterial infections appropriately.',
      ),
      OrganDisease(
        name: 'Lymphedema',
        severity: 'Chronic',
        summary:
            'Chronic protein-rich fluid buildup in an arm or leg when lymphatic drainage is blocked or damaged.',
        symptoms: [
          'Persistent heaviness, tightness, or swelling of one limb',
          'Clothing, rings, or shoes feeling tighter on one side',
          'Thickened skin over time if untreated',
        ],
        redFlags:
            'Sudden spreading redness, warmth, and fever in a swollen limb signals cellulitis — needs prompt antibiotics.',
        prevention:
            'Protect affected limbs from skin cuts, use fitted compression garments, and perform lymphatic exercises.',
      ),
      OrganDisease(
        name: 'Lymphoma (Hodgkin & Non-Hodgkin)',
        severity: 'Urgent',
        summary:
            'Malignancy arising from lymphocytes inside lymph nodes or lymphatic tissues.',
        symptoms: [
          'Persistent painless lymph node enlargement (>2–4 weeks)',
          '"B symptoms": drenching night sweats, unexplained fever, >10% weight loss',
          'Persistent generalized itching or fatigue',
        ],
        redFlags:
            'Any persistent unexplained node >2 cm or supraclavicular node needs timely medical exam and biopsy.',
        prevention:
            'Avoid carcinogenic solvents/pesticides, manage chronic viral infections (HIV/HCV), and investigate persistent nodes early.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Cranberries',
        imageKey: 'cranberry',
        keyNutrients: 'Proanthocyanidins, Vitamin C, Organic Acids',
        benefit:
            'Polyphenols support microvascular integrity and help reduce inflammatory lymphatic congestion.',
        servingTip: '1/4 cup unsweetened dried or fresh cranberries in salads or oats.',
      ),
      OrganFruit(
        name: 'Citrus (Lemon & Grapefruit)',
        imageKey: 'lemon',
        keyNutrients: 'Vitamin C, Bioflavonoids (Diosmin/Hesperidin)',
        benefit:
            'Citrus bioflavonoids support lymphatic vessel contractility and capillary permeability.',
        servingTip: 'Fresh lemon squeezed into water or citrus segments daily.',
      ),
      OrganFruit(
        name: 'Blackberries',
        imageKey: 'blackberry',
        keyNutrients: 'Anthocyanins, Vitamin K, Fiber, Vitamin C',
        benefit:
            'Rich antioxidant berries support macrophage clearance and healthy immune signaling inside lymph nodes.',
        servingTip: '1 cup fresh blackberries 3–4 times weekly.',
      ),
    ],
    nutritionTips: [
      'Hydrate steadily — lymph fluid is ~95% water and slows down quickly when dehydrated',
      'Limit high-sodium processed meals that worsen interstitial fluid retention',
    ],
    avoidList: [
      'Tight constrictive elastic bands around swollen limbs',
      'Ignoring persistent painless lymph node lumps beyond 3 weeks',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Targeted Antibiotics (Bacterial Lymphadenitis / Cellulitis)',
        examples: 'Cephalexin, Clindamycin, Amoxicillin-Clavulanate',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Treat bacterial infection spreading into regional lymph nodes or surrounding skin.',
        doctorGuidance:
            'Most viral swollen nodes need no antibiotics; doctors prescribe antimicrobials when bacterial signs are present.',
      ),
      OrganMedicine(
        drugClass: 'Short-Term Analgesics (Painful Reactive Nodes)',
        examples: 'Acetaminophen, Ibuprofen',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Relieve tenderness and fever while the immune system resolves a self-limited viral illness.',
        doctorGuidance:
            'Never mask persistent fever or progressive swelling without medical review.',
      ),
      OrganMedicine(
        drugClass: 'Oncology-Guided Targeted & Immunotherapy (Lymphoma)',
        examples: 'Rituximab, R-CHOP / ABVD protocols (hematology-oncology)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Highly effective curative or remission-inducing regimens for diagnosed lymphomas.',
        doctorGuidance:
            'Requires formal excisional lymph node biopsy and hematologist-oncologist staging.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Gentle Lymphatic Bounce & Arm Sweeps',
        category: 'Mobility',
        durationSeconds: 180,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Rhythmic calf, shoulder, and diaphragmatic pumping propels lymph fluid upward toward thoracic ducts.',
        steps: [
          'Stand tall and take 5 deep belly breaths to open central thoracic lymph drainage.',
          'Perform 20 gentle heel raises (lifting heels 1 inch off floor and lowering smoothly).',
          'Do 15 slow wide arm circles forward and backward to pump axillary nodes.',
          'Finish with 10 gentle neck shoulder rolls while exhaling deeply.',
        ],
      ),
      OrganExercise(
        name: 'Brisk Walking with Active Arm Swing',
        category: 'Cardio',
        durationSeconds: 900,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Full-body muscle contraction acts as the primary engine for healthy lymphatic return.',
        steps: [
          'Walk briskly for 15 minutes allowing natural bent-elbow arm swing.',
          'Keep posture upright and breathe smoothly through the nose.',
        ],
      ),
    ],
    imageCaption: 'Internal structure of a human lymph node showing afferent vessels, germinal centers, and hilum.',
  ),

  // 16. ESOPHAGUS
  OrganInfo(
    id: 'esophagus',
    name: 'Esophagus',
    subtitle: 'Muscular food conduit with anti-reflux sphincters',
    latinName: 'Oesophagus',
    system: BodySystem.digestive,
    region: BodyRegion.chest,
    visibility: OrganVisibility.both,
    mapX: 0.495,
    mapY: 0.285,
    location: 'Posterior chest running behind trachea through diaphragm to stomach',
    avgMetrics: '25 cm long • Peristalsis moves food in 4–8 seconds',
    summary:
        'A coordinated muscular tube lined by protective stratified epithelium, the esophagus propels food and liquid smoothly from throat to stomach using wave-like peristalsis while its lower sphincter blocks acid backflow.',
    keyFunctions: [
      'Coordinated peristaltic transport of swallowed food and liquids',
      'Upper and lower esophageal sphincters preventing aspiration and acid reflux',
      'Mucosal bicarbonate and mucus defense against transient acid exposure',
    ],
    maleNote:
        'Chronic GERD progressing to Barrett’s esophagus and esophageal adenocarcinoma occurs 3–4x more often in men, particularly over age 50 with central obesity or smoking history; talk to a doctor about endoscopy screening if you have long-standing heartburn.',
    femaleNote:
        'Pregnancy hormones (progesterone) relax the lower esophageal sphincter causing common temporary reflux; small frequent meals, left-side sleeping, and clinician-approved alginates offer safe relief.',
    healthyHabits: [
      'Chew food thoroughly and eat upright without rushing',
      'Finish dinner at least 3 hours before lying flat to sleep',
      'Sleep on your left side or elevate the head of bed 6 inches if reflux occurs',
    ],
    diseases: [
      OrganDisease(
        name: 'GERD (Gastroesophageal Reflux Disease)',
        severity: 'Common',
        summary:
            'Frequent backward flow of stomach acid irritating the lower esophageal lining.',
        symptoms: [
          'Burning chest sensation (heartburn) after meals or when lying down',
          'Sour liquid or food regurgitation into throat',
          'Chronic dry cough or hoarseness',
        ],
        redFlags:
            'Difficulty swallowing (dysphagia), painful swallowing, vomiting blood, black tarry stools, or unexplained weight loss requires prompt upper endoscopy.',
        prevention:
            'Maintain healthy waist size, avoid late-night meals, limit alcohol, chocolate, mint, and tobacco.',
      ),
      OrganDisease(
        name: 'Esophagitis & Barrett’s Esophagus',
        severity: 'Chronic',
        summary:
            'Inflammation, erosion, or precancerous cellular adaptation of the lower esophagus from chronic reflux or pills.',
        symptoms: [
          'Persistent heartburn or mid-chest ache when swallowing',
          'Occasional food sticking sensation',
          'Barrett’s itself often has no new symptoms beyond GERD',
        ],
        redFlags:
            'Food completely stuck in chest with inability to swallow saliva is an endoscopic emergency.',
        prevention:
            'Always swallow pills with a full glass of water while upright (never lie down right after pills like doxycycline/bisphosphonates).',
      ),
      OrganDisease(
        name: 'Esophageal Motility Disorders (Achalasia)',
        severity: 'Chronic',
        summary:
            'Impaired peristalsis or failure of the lower sphincter to relax smoothly during swallowing.',
        symptoms: [
          'Progressive difficulty swallowing both solids and liquids',
          'Regurgitation of undigested food',
          'Intermittent squeezing chest spasm',
        ],
        redFlags:
            'Always rule out cardiac chest pain first if experiencing severe substernal squeezing.',
        prevention:
            'Early gastroenterology motility evaluation (manometry) prevents chronic dilation.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Bananas',
        imageKey: 'banana',
        keyNutrients: 'Potassium, Soluble Pectin, Alkaline pH (~5.6)',
        benefit:
            'Naturally low-acid and soothing, helping coat the esophageal lining and buffer mild stomach acid.',
        servingTip: '1 ripe banana as a gentle breakfast or mid-afternoon snack.',
      ),
      OrganFruit(
        name: 'Cantaloupe / Melon',
        imageKey: 'cantaloupe',
        keyNutrients: 'Magnesium, Water, Low-Acid Electrolytes',
        benefit:
            'High-pH hydrating fruit widely recommended in reflux-friendly diets without triggering heartburn.',
        servingTip: '1 cup fresh melon cubes between meals.',
      ),
      OrganFruit(
        name: 'Pears',
        imageKey: 'pear',
        keyNutrients: 'Soluble Fiber, Polyphenols, Gentle Sweetness',
        benefit:
            'Non-citrus, gentle fiber fruit that supports smooth gastric emptying and lower reflux pressure.',
        servingTip: '1 ripe peeled or unpeeled pear daily.',
      ),
    ],
    nutritionTips: [
      'Choose low-acid fruits (bananas, melons, pears, sweet apples) over citrus/tomato if experiencing active reflux',
      'Sip water alongside meals to assist smooth esophageal clearance',
    ],
    avoidList: [
      'Smoking and alcohol (both directly weaken the lower esophageal sphincter)',
      'Swallowing pills dry or lying flat immediately after eating',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Proton Pump Inhibitors (PPIs)',
        examples: 'Omeprazole, Pantoprazole, Esomeprazole',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Heal erosive esophagitis and suppress gastric acid production in frequent GERD or Barrett’s esophagus.',
        doctorGuidance:
            'Take 30–60 min before breakfast; use lowest effective duration and review long-term use with your doctor.',
      ),
      OrganMedicine(
        drugClass: 'H2 Blockers & Alginate Rafts',
        examples: 'Famotidine, Sodium Alginate-Bicarbonate suspension',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Fast acid reduction (H2 blocker) or physical foam barrier floating atop stomach contents to stop reflux.',
        doctorGuidance:
            'Great step-down options for occasional heartburn or nighttime reflux.',
      ),
      OrganMedicine(
        drugClass: 'Topical Swallowed Steroids (Eosinophilic Esophagitis)',
        examples: 'Budesonide oral suspension, Dupilumab (severe EoE)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Reduce allergic eosinophilic inflammation inside the esophageal wall.',
        doctorGuidance:
            'Prescribed strictly after biopsy-confirmed diagnosis by a gastroenterologist.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Post-Meal Gentle Upright Stroll',
        category: 'Cardio',
        durationSeconds: 600,
        frequency: 'After dinner daily',
        difficulty: 'Beginner',
        benefit:
            'Uses gravity and gentle motion to speed gastric emptying and sharply reduce evening acid reflux.',
        steps: [
          'Wait 10–15 minutes after finishing your meal.',
          'Take an easy, relaxed 10-minute upright walk (avoid intense jogging right after eating).',
          'Keep shoulders relaxed and avoid bending sharply at the waist.',
        ],
      ),
      OrganExercise(
        name: 'Diaphragmatic Anti-Reflux Pinch Breath',
        category: 'Breathing',
        durationSeconds: 180,
        frequency: 'Daily before meals',
        difficulty: 'Beginner',
        benefit:
            'Clinical trials show diaphragmatic training strengthens the crural diaphragm sling that reinforces the lower esophageal sphincter.',
        steps: [
          'Sit tall or lie slightly propped on pillows.',
          'Inhale slowly through the nose for 4 seconds expanding the lower ribs and abdomen.',
          'Exhale steadily for 6 seconds with soft shoulders.',
          'Complete 12 calm cycles daily.',
        ],
      ),
    ],
    imageCaption: 'Digestive tract overview showing the esophagus connecting pharynx through diaphragm to stomach.',
  ),

  // 17. STOMACH
  OrganInfo(
    id: 'stomach',
    name: 'Stomach',
    subtitle: 'Acidic churning chamber & intrinsic factor producer',
    latinName: 'Gaster / Ventriculus',
    system: BodySystem.digestive,
    region: BodyRegion.abdomen,
    visibility: OrganVisibility.both,
    mapX: 0.57,
    mapY: 0.415,
    location: 'Upper left-central abdomen just beneath the diaphragm',
    avgMetrics: 'J-shaped muscular sac • Holds ~1–1.5 L • Acid pH 1.5–2.5',
    summary:
        'Protected by a thick alkaline mucus barrier, the stomach churns food with hydrochloric acid and pepsin to break down proteins, kills ingested microbes, and secretes intrinsic factor required to absorb Vitamin B12.',
    keyFunctions: [
      'Mechanical churning and enzymatic protein breakdown (pepsin)',
      'Hydrochloric acid barrier destroying foodborne bacteria and parasites',
      'Intrinsic factor secretion essential for Vitamin B12 absorption',
      'Appetite hormone signaling (ghrelin) and paced delivery of chyme to the small intestine',
    ],
    maleNote:
        'Gastric ulcers and stomach cancer occur roughly twice as often in men — H. pylori testing when symptomatic, moderating salted/smoked foods, and avoiding unnecessary NSAID overuse are major protective steps.',
    femaleNote:
        'Functional dyspepsia, gastroparesis, and autoimmune atrophic gastritis (leading to B12/iron anemia) occur more frequently in women; check ferritin and B12 if chronic upper-stomach fullness and fatigue coexist.',
    healthyHabits: [
      'Avoid daily long-term NSAID painkillers (ibuprofen/naproxen) on an empty stomach',
      'Wash hands and practice clean food handling to reduce H. pylori infection risk',
      'Eat mindful, moderate portions rather than skipping all day and overeating late',
    ],
    diseases: [
      OrganDisease(
        name: 'Gastritis & Peptic Ulcer Disease',
        severity: 'Common',
        summary:
            'Inflammation or open sore in the stomach lining most commonly caused by H. pylori bacteria or NSAID painkillers.',
        symptoms: [
          'Gnawing or burning upper-middle abdominal ache',
          'Nausea, bloating, or early fullness',
          'Pain that shifts with eating or wakes you at night',
        ],
        redFlags:
            'Vomiting blood or coffee-ground material, black tarry stools, sudden knife-like belly pain, or fainting is a GI bleeding/perforation emergency.',
        prevention:
            'Test and eradicate H. pylori if diagnosed, minimize NSAID use, avoid smoking and excess alcohol.',
      ),
      OrganDisease(
        name: 'Gastroparesis (Delayed Stomach Emptying)',
        severity: 'Chronic',
        summary:
            'Slowed stomach muscle contractions often linked to poorly controlled diabetes or vagus nerve injury.',
        symptoms: [
          'Feeling overly full after just a few bites',
          'Upper bloating, nausea, or vomiting undigested food hours after eating',
          'Unpredictable blood sugar swings',
        ],
        redFlags:
            'Persistent inability to keep fluids down or severe dehydration requires urgent medical care.',
        prevention:
            'Tight blood glucose control in diabetes; small, low-fat, soft-textured meals.',
      ),
      OrganDisease(
        name: 'H. pylori Infection',
        severity: 'Common',
        summary:
            'Spiral bacterium adapting to stomach acid that causes chronic gastritis and raises ulcer/gastric cancer risk.',
        symptoms: [
          'Often silent, or recurring upper-stomach discomfort and burping',
          'Nausea or unexplained iron-deficiency anemia',
        ],
        redFlags:
            'New persistent indigestion after age 55–60 or unintentional weight loss warrants endoscopy.',
        prevention:
            'Safe drinking water, clean food preparation, and completing prescribed eradication therapy with follow-up breath/stool test of cure.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Papaya',
        imageKey: 'papaya',
        keyNutrients: 'Papain Enzyme, Vitamin C, Beta-carotene',
        benefit:
            'Natural proteolytic enzyme papain aids protein digestion and soothes mild indigestion and bloating.',
        servingTip: '1 cup ripe papaya with breakfast or after protein-rich meals.',
      ),
      OrganFruit(
        name: 'Bananas',
        imageKey: 'banana',
        keyNutrients: 'Pectin, Potassium, Mucilage-supporting fibers',
        benefit:
            'Gentle on irritated gastric mucosa, supporting surface mucus protection and easy digestion.',
        servingTip: '1 ripe banana between meals or blended into oatmeal.',
      ),
      OrganFruit(
        name: 'Ginger',
        imageKey: 'ginger',
        keyNutrients: 'Gingerols, Shogaols',
        benefit:
            'Clinically validated to ease nausea and gently stimulate healthy gastric motility.',
        servingTip: '1 cup mild fresh ginger tea or 1/2 tsp grated ginger in warm meals.',
      ),
    ],
    nutritionTips: [
      'Include fermented foods (yogurt, kefir) and fiber-rich gentle fruits to nourish mucosal health',
      'Limit heavily smoked, charred, or high-salt pickled foods linked to gastric lining irritation',
    ],
    avoidList: [
      'Frequent NSAID painkillers without gastroprotection',
      'Smoking (impairs stomach mucus blood flow) and heavy spirits on an empty stomach',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'H. pylori Eradication Therapy (Triple / Bismuth Quadruple)',
        examples: 'PPI + Bismuth + Tetracycline + Metronidazole (or Clarithromycin/Amoxicillin)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Completely eliminates H. pylori bacteria so ulcers heal permanently and cancer risk drops.',
        doctorGuidance:
            'Complete every pill of the 14-day regimen and confirm eradication with a follow-up breath or stool test.',
      ),
      OrganMedicine(
        drugClass: 'Proton Pump Inhibitors & Sucralfate (Ulcer Healing)',
        examples: 'Pantoprazole, Omeprazole, Sucralfate mucosal coating',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Create a low-acid healing environment and physically coat active stomach ulcers.',
        doctorGuidance:
            'Take sucralfate 1 hour before meals and separated from other drugs so it doesn’t block their absorption.',
      ),
      OrganMedicine(
        drugClass: 'Antacids & Prokinetic Agents (Targeted Relief)',
        examples: 'Calcium Carbonate, Famotidine, Metoclopramide (severe gastroparesis)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Neutralize brief acid flares or improve stomach emptying in confirmed gastroparesis.',
        doctorGuidance:
            'Metoclopramide is strictly short-term prescription only under GI specialist oversight.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Gentle Digestive Walk',
        category: 'Cardio',
        durationSeconds: 900,
        frequency: 'Daily after main meals',
        difficulty: 'Beginner',
        benefit:
            'Stimulates natural gastric peristalsis and reduces post-meal bloating and blood-sugar spikes.',
        steps: [
          'Walk at a relaxed, steady pace for 15 minutes after eating.',
          'Breathe evenly into the belly and avoid tight abdominal clothing.',
        ],
      ),
      OrganExercise(
        name: 'Knees-to-Chest Gastric Release (Apanasana)',
        category: 'Mobility',
        durationSeconds: 120,
        frequency: 'Morning or evening (empty stomach)',
        difficulty: 'Beginner',
        benefit:
            'Gently massages abdominal viscera, releases trapped gas, and calms gut-brain stress.',
        steps: [
          'Lie on your back on a mat at least 2 hours after eating.',
          'Draw both knees gently toward your chest and wrap hands loosely around shins.',
          'Rock subtly side-to-side while taking 10 slow deep belly breaths.',
        ],
      ),
    ],
    imageCaption: 'Internal layers and anatomical zones of the human stomach (fundus, body, antrum, pylorus).',
  ),

  // 18. LIVER
  OrganInfo(
    id: 'liver',
    name: 'Liver',
    subtitle: '500-function metabolic, detox & regenerative powerhouse',
    latinName: 'Hepar',
    system: BodySystem.digestive,
    region: BodyRegion.abdomen,
    visibility: OrganVisibility.both,
    mapX: 0.415,
    mapY: 0.395,
    location: 'Upper right abdomen tucked safely beneath the lower ribs',
    avgMetrics: '1.2–1.6 kg (largest internal organ) • Only organ that fully regenerates',
    summary:
        'Receiving nutrient-rich blood directly from the intestines via the portal vein, the liver performs over 500 biochemical jobs: detoxifying medications and alcohol, producing bile and clotting factors, storing glycogen, and regulating cholesterol.',
    keyFunctions: [
      'Detoxification of drugs, ammonia (to urea), alcohol, and metabolic byproducts',
      'Bile production (500–1,000 mL/day) essential for fat and vitamin A/D/E/K digestion',
      'Blood glucose buffering (glycogen storage & gluconeogenesis) and lipid synthesis',
      'Synthesis of albumin and vital blood-clotting proteins',
    ],
    maleNote:
        'Men have higher rates of alcohol-related liver disease and hepatocellular carcinoma; maintaining a healthy waist circumference and limiting alcohol are powerful ways to reverse early fatty liver.',
    femaleNote:
        'Women generally produce less gastric alcohol dehydrogenase, making female livers more sensitive to alcohol injury at lower daily doses; autoimmune hepatitis and benign focal liver lesions are also more common in women.',
    healthyHabits: [
      'Avoid sugary sodas and high-fructose corn syrup — major drivers of fatty liver (MASLD)',
      'Get vaccinated against Hepatitis A and B, and get a one-time adult Hepatitis C screening test',
      'Respect exact acetaminophen/paracetamol dosing limits (never exceed label max, especially with alcohol)',
    ],
    diseases: [
      OrganDisease(
        name: 'MASLD (Metabolic Dysfunction-Associated Steatotic / Fatty Liver)',
        severity: 'Common',
        summary:
            'Excess fat accumulation inside liver cells linked to insulin resistance, sugary drinks, and central weight.',
        symptoms: [
          'Usually completely silent in early stages',
          'Occasional mild fatigue or dull fullness under right ribs',
          'Elevated ALT/AST enzymes on routine blood tests',
        ],
        redFlags:
            'Yellowing of eyes/skin (jaundice), swollen fluid-filled belly (ascites), confusion, or vomiting blood signals advanced liver failure — urgent hospital care.',
        prevention:
            'Losing even 7–10% body weight via Mediterranean nutrition and regular exercise can completely reverse early fatty liver.',
      ),
      OrganDisease(
        name: 'Viral Hepatitis (A, B, C)',
        severity: 'Chronic',
        summary:
            'Viral liver inflammation ranging from short-term (Hep A) to chronic scarring risks (Hep B & C).',
        symptoms: [
          'Fatigue, poor appetite, nausea, dark tea-colored urine',
          'Pale clay stools and jaundice (yellow eyes/skin)',
          'Chronic Hep B/C often stay silent for decades until screened',
        ],
        redFlags:
            'Sudden drowsiness/confusion with jaundice indicates acute liver failure — emergency care.',
        prevention:
            'Hep A & B vaccination, safe medical/tattoo hygiene, and routine one-time Hepatitis C blood test (now 95%+ curable!).',
      ),
      OrganDisease(
        name: 'Liver Cirrhosis',
        severity: 'Chronic',
        summary:
            'Advanced irreversible scar tissue replacing healthy liver cells and impairing blood flow.',
        symptoms: [
          'Easy bruising, spider-like skin vessels, itchy skin',
          'Ankle/abdominal fluid swelling (ascites)',
          'Brain fog or reversed sleep patterns (hepatic encephalopathy)',
        ],
        redFlags:
            'Vomiting blood, fever with abdominal pain, or sudden confusion requires immediate emergency hospitalization.',
        prevention:
            'Zero alcohol, fatty-liver reversal, and early antiviral treatment for Hepatitis B/C.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Grapefruit',
        imageKey: 'grapefruit',
        keyNutrients: 'Naringenin, Naringin, Vitamin C',
        benefit:
            'Antioxidants naringenin and naringin reduce hepatic inflammation and help limit liver fibrosis in preclinical/clinical research.',
        servingTip: '1/2 fresh ruby grapefruit (NOTE: check drug interactions with statins/BP meds first!).',
      ),
      OrganFruit(
        name: 'Blueberries & Cranberries',
        imageKey: 'blueberry',
        keyNutrients: 'Anthocyanins, Polyphenols, Vitamin C',
        benefit:
            'Support hepatic antioxidant enzymes and reduce oxidative fat stress inside hepatocytes.',
        servingTip: '1 cup fresh or frozen berries daily.',
      ),
      OrganFruit(
        name: 'Apples & Pears',
        imageKey: 'apple',
        keyNutrients: 'Soluble Pectin Fiber, Polyphenols',
        benefit:
            'Soluble fiber binds bile acids and improves insulin sensitivity, helping clear liver fat safely.',
        servingTip: '1 whole fruit daily with skin on (avoid fruit juices high in free fructose).',
      ),
    ],
    nutritionTips: [
      'Unsweetened black coffee (2–3 cups/day) is consistently linked in major hepatology studies with lower liver fibrosis and cirrhosis risk',
      'Eat whole fruits rather than fruit juices to avoid rapid fructose surges to the liver',
    ],
    avoidList: [
      'Excess alcohol, sugary soft drinks, and unregulated "liver detox" herbal pills (a major cause of drug-induced liver injury!)',
      'Overdosing acetaminophen/paracetamol or combining it with heavy drinking',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Direct-Acting Antivirals (Hepatitis C Cure) & Hep B Nucleos(t)ides',
        examples: 'Sofosbuvir-Velpatasvir, Glecaprevir-Pibrentasvir (Hep C); Entecavir, Tenofovir (Hep B)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Cure >95% of Hepatitis C cases in 8–12 weeks or suppress Hepatitis B replication to prevent cirrhosis.',
        doctorGuidance:
            'Prescribed after viral load and fibrosis staging by a physician or hepatologist.',
      ),
      OrganMedicine(
        drugClass: 'MASH / Metabolic Liver Therapies',
        examples: 'Resmetirom (FDA-approved THR-beta agonist for MASH fibrosis), GLP-1 agents / Pioglitazone (when comorbid)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Reduce liver fat inflammation and improve liver scarring alongside lifestyle nutrition/exercise.',
        doctorGuidance:
            'Requires confirmed fibrosis assessment (FibroScan/labs) and specialist follow-up.',
      ),
      OrganMedicine(
        drugClass: 'Hepatitis A & B Vaccines & Cirrhosis Support',
        examples: 'HepA/HepB Vaccines; Lactulose & Rifaximin (encephalopathy); Carvedilol (portal pressure)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Prevent viral liver damage and manage complications safely if cirrhosis is present.',
        doctorGuidance:
            'Always inform every doctor/pharmacist if you have liver disease so medication doses are safely adjusted.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Liver-Fat Burning Brisk Cardio',
        category: 'Cardio',
        durationSeconds: 1800,
        frequency: '5 days/week',
        difficulty: 'Moderate',
        benefit:
            'Directly mobilizes intrahepatic triglycerides even before noticeable scale weight loss occurs.',
        steps: [
          'Start with 3 minutes of light warm-up walking or cycling.',
          'Maintain brisk steady moderate effort for 24 minutes.',
          'Cool down 3 minutes and drink plain water.',
        ],
      ),
      OrganExercise(
        name: 'Full-Body Resistance Circuit (Insulin Sensitivity)',
        category: 'Strength',
        durationSeconds: 600,
        frequency: '2–3 days/week',
        difficulty: 'Moderate',
        benefit:
            'Increases skeletal muscle glucose uptake, taking metabolic burden off the liver.',
        steps: [
          'Perform 12 bodyweight squats (or chair sit-to-stands) with controlled form.',
          'Perform 10 wall or incline push-ups.',
          'Perform 10 alternating reverse lunges or step-ups per leg.',
          'Rest 60 seconds and repeat 2–3 smooth rounds.',
        ],
      ),
    ],
    imageCaption: 'Anatomical location of the liver occupying the upper right abdominal quadrant.',
  ),

  // 19. GALLBLADDER
  OrganInfo(
    id: 'gallbladder',
    name: 'Gallbladder',
    subtitle: 'Bile storage pouch for healthy fat digestion',
    latinName: 'Vesica biliaris',
    system: BodySystem.digestive,
    region: BodyRegion.abdomen,
    visibility: OrganVisibility.both,
    mapX: 0.445,
    mapY: 0.435,
    location: 'Tucked snugly underneath the right lobe of the liver',
    avgMetrics: '7–10 cm pear-shaped sac • Stores 30–50 mL concentrated bile',
    summary:
        'The gallbladder stores and concentrates greenish-gold bile produced by the liver, releasing it into the small intestine after meals to emulsify dietary fats and absorb fat-soluble vitamins A, D, E, and K.',
    keyFunctions: [
      'Concentrates liver bile up to 5–10x by absorbing water and electrolytes',
      'Contracts in response to CCK hormone after fatty meals to eject bile into the duodenum',
      'Enables smooth emulsification of healthy oils, omega-3s, and fat-soluble vitamins',
    ],
    maleNote:
        'Rapid crash-dieting weight loss (>1.5 kg/week) or high-triglyceride diets can precipitate cholesterol gallstones in men; gradual steady weight control protects bile balance.',
    femaleNote:
        'Women develop gallstones 2–3x more often than men because estrogen raises bile cholesterol saturation and progesterone slows gallbladder emptying (especially during pregnancy); fiber-rich meals and regular eating schedules reduce stone risk.',
    healthyHabits: [
      'Avoid extreme fasting or crash diets — regular balanced meals keep bile moving cleanly',
      'Include healthy unsaturated fats (olive oil, avocado, nuts) in moderate amounts so the gallbladder empties regularly',
      'Eat high soluble-fiber meals to bind excess cholesterol in the gut',
    ],
    diseases: [
      OrganDisease(
        name: 'Gallstones (Cholelithiasis) & Biliary Colic',
        severity: 'Common',
        summary:
            'Hardened cholesterol or pigment stones forming inside the gallbladder that can temporarily block its outlet.',
        symptoms: [
          'Steady gripping pain under right ribs or center upper belly 30–90 min after rich meals',
          'Pain radiating to the right shoulder blade or upper back',
          'Nausea or bloating after greasy food',
        ],
        redFlags:
            'Constant pain >4–6 hours with fever, chills, vomiting, or yellowing eyes (jaundice) signals acute cholecystitis or blocked bile duct — urgent ER care.',
        prevention:
            'High-fiber diet, regular exercise, moderate healthy fats, and gradual (never crash) weight loss.',
      ),
      OrganDisease(
        name: 'Acute Cholecystitis',
        severity: 'Urgent',
        summary:
            'Painful inflammation and secondary infection of the gallbladder wall caused by an impacted stone.',
        symptoms: [
          'Severe persistent right-upper-quadrant pain worsened by deep breath (Murphy sign)',
          'Fever, chills, and persistent nausea/vomiting',
        ],
        redFlags:
            'Requires immediate hospital evaluation, IV hydration/antibiotics, and often laparoscopic surgery.',
        prevention:
            'Seek planned evaluation after recurrent biliary colic attacks before complications occur.',
      ),
      OrganDisease(
        name: 'Gallbladder Polyps & Biliary Dyskinesia',
        severity: 'Common',
        summary:
            'Small mucosal growths (usually benign <10 mm) or sluggish gallbladder contraction.',
        symptoms: [
          'Most small polyps cause zero symptoms',
          'Dyskinesia causes post-meal right-sided aching without stones on ultrasound',
        ],
        redFlags:
            'Polyps ≥10 mm are monitored or surgically removed by doctors to prevent rare malignant change.',
        prevention:
            'Routine ultrasound surveillance when advised and metabolic health control.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Apples & Pears',
        imageKey: 'apple',
        keyNutrients: 'Pectin Soluble Fiber, Malic Acid, Polyphenols',
        benefit:
            'Soluble pectin binds bile cholesterol in the intestine, helping reduce cholesterol supersaturation in bile.',
        servingTip: '1 whole crisp apple or pear daily.',
      ),
      OrganFruit(
        name: 'Oranges & Lemons',
        imageKey: 'orange',
        keyNutrients: 'Vitamin C, Citrus Fiber, Water',
        benefit:
            'Vitamin C is a cofactor in converting hepatic cholesterol into bile acids, linked with lower gallstone risk.',
        servingTip: '1 fresh orange daily and lemon water with meals.',
      ),
      OrganFruit(
        name: 'Avocado',
        imageKey: 'avocado',
        keyNutrients: 'Monounsaturated Fats, Fiber, Potassium',
        benefit:
            'Small portions of healthy MUFA stimulate steady physiological gallbladder emptying without saturated-fat overload.',
        servingTip: '1/4 to 1/2 avocado (reduce fat portion size during active stone flares).',
      ),
    ],
    nutritionTips: [
      'High fiber (25–35 g/day) + Vitamin C + regular meal timing are top evidence-based gallstone reducers',
      'Skip deep-fried heavy meals if you have known gallstones to avoid painful contraction spasms',
    ],
    avoidList: [
      'Deep-fried greasy fast foods, heavy cream sauces, and refined white sugars',
      'Extreme starvation diets or skipping meals for prolonged stretches',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Ursodeoxycholic Acid (UDCA)',
        examples: 'Ursodiol (selected small non-calcified cholesterol stones or rapid weight-loss prevention)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Makes bile less cholesterol-saturated to gradually dissolve tiny select stones or prevent new stones.',
        doctorGuidance:
            'Takes months and works only on specific small radiolucent stones; laparoscopic cholecystectomy remains standard for symptomatic stones.',
      ),
      OrganMedicine(
        drugClass: 'Acute Biliary Pain & Infection Care',
        examples: 'Ketorolac / Diclofenac (acute biliary colic), IV Piperacillin-Tazobactam / Ceftriaxone (cholecystitis)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Control acute gallbladder spasm pain and treat infection in hospital care.',
        doctorGuidance:
            'Never self-medicate severe right-rib pain with fever at home; seek urgent medical assessment.',
      ),
      OrganMedicine(
        drugClass: 'Digestive Support (Post-Cholecystectomy Care)',
        examples: 'Cholestyramine (if post-surgery bile-acid diarrhea occurs)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Binds excess continuous bile drip in the minority of patients who experience loose stools after gallbladder removal.',
        doctorGuidance:
            'Take separated by 2–4 hours from other medications and fat-soluble vitamins.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Metabolic Brisk Walk (Gallstone Prevention)',
        category: 'Cardio',
        durationSeconds: 1500,
        frequency: '5 days/week',
        difficulty: 'Beginner',
        benefit:
            'Large prospective cohorts show 30+ minutes of regular endurance exercise cuts symptomatic gallstone risk by ~25–30%.',
        steps: [
          'Walk briskly or cycle smoothly for 25 minutes.',
          'Keep hydrated before and after exercise to maintain thin, free-flowing bile.',
        ],
      ),
      OrganExercise(
        name: 'Gentle Seated Torso Twist',
        category: 'Mobility',
        durationSeconds: 120,
        frequency: 'Daily (before meals)',
        difficulty: 'Beginner',
        benefit:
            'Encourages gentle upper-abdominal mobility and parasympathetic digestive readiness.',
        steps: [
          'Sit tall on a chair with feet planted firmly.',
          'Inhale to lengthen spine; exhale and rotate gently to the right, resting left hand on outer right thigh.',
          'Hold 4 slow breaths, return to center, and gently twist left (3 rounds).',
        ],
      ),
    ],
    imageCaption: 'Gallbladder nestled beneath the liver with bile ducts connecting to liver and duodenum.',
  ),

  // 20. PANCREAS
  OrganInfo(
    id: 'pancreas',
    name: 'Pancreas',
    subtitle: 'Dual master of blood sugar & digestive enzymes',
    latinName: 'Pancreas',
    system: BodySystem.endocrine,
    region: BodyRegion.abdomen,
    visibility: OrganVisibility.both,
    mapX: 0.515,
    mapY: 0.448,
    location: 'Deep upper abdomen horizontally behind the stomach',
    avgMetrics: '15–18 cm long • 70–100 g • ~1 million Islets of Langerhans',
    summary:
        'A remarkable dual-function gland: its exocrine tissue (~95%) releases amylase, lipase, and proteases to digest carbs, fats, and proteins, while its endocrine Islets of Langerhans secrete insulin and glucagon to keep blood sugar tightly balanced.',
    keyFunctions: [
      'Insulin and glucagon release regulating blood glucose 24/7',
      'Secretion of bicarbonate-rich digestive juice (~1.5 L/day) neutralizing stomach acid',
      'Enzyme release (lipase, amylase, trypsin) enabling nutrient absorption in the small intestine',
    ],
    maleNote:
        'Men experience slightly higher rates of acute pancreatitis (linked to heavy alcohol and very high triglycerides) and earlier onset of Type 2 diabetes at lower BMI; routine fasting glucose and HbA1c checks are vital.',
    femaleNote:
        'Gallstone pancreatitis and gestational diabetes during pregnancy require special pancreatic care; women with a history of gestational diabetes benefit from lifelong HbA1c screening and fiber-rich meals.',
    healthyHabits: [
      'Pair carbohydrates with fiber, protein, and healthy fats to avoid sharp post-meal insulin spikes',
      'Avoid tobacco and binge alcohol — the two strongest preventable triggers of pancreatic injury',
      'Walk for 10–15 minutes after meals to let muscles absorb glucose smoothly',
    ],
    diseases: [
      OrganDisease(
        name: 'Type 1 & Type 2 Diabetes Mellitus',
        severity: 'Chronic',
        summary:
            'Autoimmune insulin loss (Type 1) or insulin resistance with progressive beta-cell fatigue (Type 2).',
        symptoms: [
          'Excessive thirst and frequent urination',
          'Fatigue, blurred vision, and slow-healing cuts',
          'Unexplained weight loss (especially Type 1)',
        ],
        redFlags:
            'Fruity breath, rapid deep breathing, vomiting, severe confusion, or blood sugar <54 mg/dL (hypoglycemia) is a life-threatening emergency.',
        prevention:
            'Type 2 prevention: regular strength + cardio exercise, whole-food high-fiber diet, and maintaining healthy visceral weight.',
      ),
      OrganDisease(
        name: 'Acute & Chronic Pancreatitis',
        severity: 'Urgent',
        summary:
            'Painful premature activation of digestive enzymes inside the pancreas causing gland inflammation.',
        symptoms: [
          'Severe boring upper-central belly pain radiating straight through to the back',
          'Pain slightly eased by leaning forward',
          'Persistent nausea, vomiting, and oily floating stools (chronic)',
        ],
        redFlags:
            'Severe upper abdominal pain radiating to the back with vomiting requires immediate ER hospitalization.',
        prevention:
            'Avoid binge drinking, treat symptomatic gallstones, and control severe hypertriglyceridemia (>500 mg/dL).',
      ),
      OrganDisease(
        name: 'Exocrine Pancreatic Insufficiency (EPI)',
        severity: 'Chronic',
        summary:
            'Reduced digestive enzyme output leading to malabsorption of fats and nutrients.',
        symptoms: [
          'Greasy, pale, foul-smelling stools that float',
          'Unexplained weight loss, gas, and abdominal cramping after fatty foods',
        ],
        redFlags:
            'Painless jaundice (yellow eyes/dark urine) with new-onset late-life diabetes or weight loss requires urgent specialist imaging.',
        prevention:
            'Protect the pancreas from chronic alcohol and smoking injury; get fecal elastase testing if persistent steatorrhea occurs.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Blueberries & Raspberries',
        imageKey: 'raspberry',
        keyNutrients: 'High Fiber, Low Glycemic Load, Anthocyanins',
        benefit:
            'Low-glycemic berries blunt post-meal blood glucose spikes and improve peripheral insulin sensitivity.',
        servingTip: '3/4–1 cup fresh berries paired with nuts or plain Greek yogurt.',
      ),
      OrganFruit(
        name: 'Guava',
        imageKey: 'guava',
        keyNutrients: 'Soluble Pectin Fiber, Vitamin C, Low Glycemic Index',
        benefit:
            'Slows carbohydrate absorption smoothly while supporting pancreatic beta-cell antioxidant defense.',
        servingTip: '1/2–1 medium whole guava as a balanced snack.',
      ),
      OrganFruit(
        name: 'Cherries',
        imageKey: 'cherry',
        keyNutrients: 'Anthocyanins, Low Glycemic Index (~22), Fiber',
        benefit:
            'Anthocyanins help reduce inflammatory markers and promote gentle post-meal glucose control.',
        servingTip: '1/2 cup fresh whole cherries (never syruped maraschino cherries).',
      ),
    ],
    nutritionTips: [
      'Choose whole low-glycemic fruits (berries, cherries, apples, pears, guava) over fruit juices',
      'Eat vegetables and protein first in a meal to reduce post-meal glucose surge by up to 30%',
    ],
    avoidList: [
      'Sugary beverages, binge alcohol, smoking, and ultra-high-triglyceride fried snacks',
      'Crash-starving followed by massive refined-carb binges',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'First-Line Type 2 Diabetes Therapies (Metformin, SGLT2i, GLP-1 RA)',
        examples: 'Metformin, Empagliflozin, Semaglutide, Tirzepatide',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Improve insulin sensitivity, protect heart and kidneys, and lower HbA1c safely.',
        doctorGuidance:
            'Take Metformin with meals to ease mild GI upset; GLP-1 agents require physician screening if history of pancreatitis exists.',
      ),
      OrganMedicine(
        drugClass: 'Insulin Replacement Therapy (Type 1 & Advanced Type 2)',
        examples: 'Insulin Glargine / Degludec (basal), Insulin Lispro / Aspart (mealtime)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Life-sustaining hormone replacement when pancreatic beta cells no longer produce adequate insulin.',
        doctorGuidance:
            'Always carry fast-acting glucose (15 g) for low blood sugar and follow CGM/meter targets with an endocrinologist.',
      ),
      OrganMedicine(
        drugClass: 'Pancreatic Enzyme Replacement Therapy (PERT)',
        examples: 'Pancrelipase (lipase, protease, amylase delayed-release capsules)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Replaces missing digestive enzymes in chronic pancreatitis or EPI to restore nutrition.',
        doctorGuidance:
            'Swallow with the first bite of every meal and snack; never chew enteric-coated microspheres.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Post-Meal Glucose-Lowering Walk',
        category: 'Cardio',
        durationSeconds: 900,
        frequency: 'After lunch & dinner',
        difficulty: 'Beginner',
        benefit:
            'Triggers insulin-independent GLUT4 glucose uptake in leg muscles, sparing pancreatic beta cells.',
        steps: [
          'Start walking gently within 15–30 minutes after finishing your meal.',
          'Walk briskly for 15 minutes at a comfortable, enjoyable pace.',
          'If using insulin/sulfonylureas, check glucose and keep a small snack handy.',
        ],
      ),
      OrganExercise(
        name: 'Large-Muscle Resistance Squats & Wall Push-Ups',
        category: 'Strength',
        durationSeconds: 480,
        frequency: '3 days/week',
        difficulty: 'Moderate',
        benefit:
            'Expands muscle glycogen storage capacity, improving insulin sensitivity for up to 48 hours.',
        steps: [
          'Complete 12 slow controlled squats (or chair stands) focusing on steady breathing.',
          'Complete 12 wall or desk push-ups.',
          'Perform 20 seconds of standing calf raises.',
          'Rest 45 seconds and complete 3 smooth circuits.',
        ],
      ),
    ],
    imageCaption: 'Anatomy of the pancreas showing head, body, tail, pancreatic duct, and duodenal connection.',
  ),

  // 21. SMALL INTESTINE
  OrganInfo(
    id: 'small_intestine',
    name: 'Small Intestine',
    subtitle: '6-meter nutrient absorption & microbiome gateway',
    latinName: 'Intestinum tenue',
    system: BodySystem.digestive,
    region: BodyRegion.abdomen,
    visibility: OrganVisibility.both,
    mapX: 0.50,
    mapY: 0.525,
    location: 'Coiled across the central and lower abdomen',
    avgMetrics: '6–7 meters long • Villi & microvilli create ~30–40 m² surface area',
    summary:
        'Comprising the duodenum, jejunum, and ileum, the small intestine absorbs roughly 90% of all vitamins, minerals, amino acids, sugars, and fats while housing Peyer’s patches — a core hub of mucosal immunity.',
    keyFunctions: [
      'Enzymatic final breakdown and absorption of proteins, fats, carbs, iron, folate & B12',
      'Tight-junction mucosal barrier allowing nutrients in while blocking toxins/pathogens',
      'Secretion of gut hormones (CCK, secretin, GLP-1) regulating satiety and digestion',
    ],
    maleNote:
        'Men can have undiagnosed celiac disease or Crohn’s ileitis presenting primarily with unexplained fatigue, iron deficiency, or premature low bone density rather than classic stomach cramps.',
    femaleNote:
        'Women experience slightly slower baseline small-bowel transit and higher rates of celiac disease and SIBO; screening with tTG-IgA blood testing before going gluten-free yields accurate diagnosis.',
    healthyHabits: [
      'Eat a wide diversity of whole plant fibers (aim for 25–30 different plants/week) to strengthen mucosal resilience',
      'Chew food thoroughly so enzymes access nutrients efficiently',
      'Avoid unnecessary broad-spectrum antibiotics that disrupt gut flora',
    ],
    diseases: [
      OrganDisease(
        name: 'Celiac Disease',
        severity: 'Chronic',
        summary:
            'Autoimmune reaction to dietary gluten (wheat, barley, rye) flattening nutrient-absorbing villi.',
        symptoms: [
          'Chronic diarrhea, bloating, gas, or abdominal pain',
          'Iron-deficiency anemia, fatigue, or vitamin D/B12 deficiency',
          'Itchy blistered rash (dermatitis herpetiformis)',
        ],
        redFlags:
            'Severe weight loss, persistent nighttime diarrhea, or blood in stool needs prompt GI evaluation.',
        prevention:
            'Strict lifelong gluten-free diet after formal blood test & biopsy confirmation completely heals the villi.',
      ),
      OrganDisease(
        name: 'Crohn’s Disease (Ileitis)',
        severity: 'Chronic',
        summary:
            'Chronic autoimmune inflammatory bowel disease most commonly affecting the terminal ileum.',
        symptoms: [
          'Cramping lower-right abdominal pain and persistent diarrhea',
          'Fatigue, low-grade fever, or mouth ulcers',
          'Unexplained weight loss or B12/iron deficiency',
        ],
        redFlags:
            'Severe constant pain, inability to pass gas/stool, vomiting, or high fever signals obstruction or abscess — emergency care.',
        prevention:
            'Quit smoking completely (strongly worsens Crohn’s flares) and stay on maintenance biologic therapy.',
      ),
      OrganDisease(
        name: 'Lactose Intolerance & SIBO',
        severity: 'Common',
        summary:
            'Insufficient lactase enzyme or excessive bacterial fermentation inside the small bowel.',
        symptoms: [
          'Rapid bloating within 30–90 minutes of meals',
          'Audible gurgling, gas, and watery cramps after dairy or fermentable carbs',
        ],
        redFlags:
            'Unexplained weight loss or anemia rules out simple intolerance and warrants GI workup.',
        prevention:
            'Space meals 3–4 hours apart to let the cleansing migrating motor complex (MMC) sweep the small bowel.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Papaya',
        imageKey: 'papaya',
        keyNutrients: 'Papain, Soluble Fiber, Folate, Vitamin A',
        benefit:
            'Gentle low-FODMAP tropical fruit supporting enzymatic digestion and soothing sensitive small-bowel mucosa.',
        servingTip: '1 cup ripe papaya cubes — well tolerated even in sensitive IBS/SIBO guts.',
      ),
      OrganFruit(
        name: 'Kiwi',
        imageKey: 'kiwi',
        keyNutrients: 'Actinidin Enzyme, Gentle Soluble Fiber, Vitamin C',
        benefit:
            'Actinidin enhances small-bowel protein breakdown while low-FODMAP fiber supports smooth motility.',
        servingTip: '1–2 green or gold kiwis daily.',
      ),
      OrganFruit(
        name: 'Blueberries',
        imageKey: 'blueberry',
        keyNutrients: 'Polyphenols, Prebiotic Fiber, Low FODMAP',
        benefit:
            'Polyphenols strengthen tight-junction intestinal barrier integrity without causing excessive gas.',
        servingTip: '1/2 cup fresh blueberries daily.',
      ),
    ],
    nutritionTips: [
      'Leave 3–4 hours between meals so the migrating motor complex sweeps debris cleanly down the small bowel',
      'Pair iron-rich plant foods with Vitamin C fruits to boost duodenal iron absorption 2–3x',
    ],
    avoidList: [
      'Unnecessary NSAID painkillers (can cause small-bowel erosions)',
      'Heavy artificial sugar alcohols (sorbitol, mannitol) if prone to bloating/diarrhea',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Digestive Enzymes (Lactase) & Targeted Antibiotics (SIBO)',
        examples: 'Lactase enzyme tablets (OTC); Rifaximin (non-absorbed gut antibiotic for IBS-D/SIBO)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Help digest dairy comfortably or selectively rebalance small-intestinal bacterial overgrowth.',
        doctorGuidance:
            'Rifaximin acts almost entirely inside the gut lumen; prescribe only after clinical/breath-test evaluation.',
      ),
      OrganMedicine(
        drugClass: 'Targeted Biologics & Anti-Inflammatories (Crohn’s Disease)',
        examples: 'Adalimumab, Vedolizumab, Ustekinumab, Risankizumab, Budesonide',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Achieve deep mucosal healing in the small intestine and prevent strictures or surgery.',
        doctorGuidance:
            'Requires gastroenterologist management, TB/hepatitis screening before biologics, and routine monitoring.',
      ),
      OrganMedicine(
        drugClass: 'Targeted Micronutrient Replacement (Malabsorption)',
        examples: 'Oral/IV Iron, Sublingual/IM Vitamin B12, Vitamin D3, Folate',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Correct deficiencies caused by celiac villous blunting or ileal inflammation.',
        doctorGuidance:
            'Base dosing on confirmed serum ferritin, B12, and 25-OH Vitamin D blood labs.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Supine Gentle Spinal Twist',
        category: 'Mobility',
        durationSeconds: 180,
        frequency: 'Daily morning or evening',
        difficulty: 'Beginner',
        benefit:
            'Encourages rhythmic abdominal blood flow and gentle small-bowel peristaltic waves.',
        steps: [
          'Lie comfortably on your back with arms stretched out like a T.',
          'Bend knees and let them drift smoothly to the right while keeping shoulders relaxed on the floor.',
          'Take 6 slow deep belly breaths, then glide knees gently to the left for 6 breaths.',
        ],
      ),
      OrganExercise(
        name: 'Brisk Core-Engaged Walk',
        category: 'Cardio',
        durationSeconds: 1200,
        frequency: '5 days/week',
        difficulty: 'Beginner',
        benefit:
            'Moderate endurance exercise enriches gut microbial diversity and supports healthy bowel transit.',
        steps: [
          'Walk briskly for 20 minutes maintaining relaxed rhythmic breathing.',
          'Stay hydrated with plain water before and after.',
        ],
      ),
    ],
    imageCaption: 'Small intestine anatomy illustrating duodenum, jejunum, ileum, and absorptive villi.',
  ),

  // 22. LARGE INTESTINE (COLON)
  OrganInfo(
    id: 'large_intestine',
    name: 'Large Intestine (Colon)',
    subtitle: 'Microbiome ecosystem, water recovery & waste elimination',
    latinName: 'Intestinum crassum / Colon',
    system: BodySystem.digestive,
    region: BodyRegion.abdomen,
    visibility: OrganVisibility.both,
    mapX: 0.39,
    mapY: 0.545,
    location: 'Frames the outer abdomen (ascending, transverse, descending, sigmoid & rectum)',
    avgMetrics: '1.5 meters long • Hosts ~38 trillion beneficial bacteria',
    summary:
        'The colon absorbs remaining water and electrolytes, synthesizes Vitamin K and B vitamins via trillions of symbiotic microbes, ferments dietary fiber into healing short-chain fatty acids (butyrate), and forms solid stool.',
    keyFunctions: [
      'Fermentation of plant fiber into anti-inflammatory butyrate nourishing colon cells',
      'Recovery of ~1.5 L of water and electrolytes daily to prevent dehydration',
      'Microbiome production of Vitamin K, biotin, and immune-regulating metabolites',
    ],
    maleNote:
        'Men have a slightly higher incidence of colorectal polyps and colorectal cancer; starting routine colon cancer screening at age 45 (colonoscopy or validated stool FIT testing) prevents most colorectal cancers.',
    femaleNote:
        'Women experience constipation-predominant IBS more frequently (influenced by progesterone slowing colonic transit) and higher right-sided polyp proportions; soluble fiber, hydration, and full colonoscopy at age 45+ are key.',
    healthyHabits: [
      'Aim for 25–38 g of diverse dietary fiber daily plus 2+ liters of water',
      'Start colorectal cancer screening at age 45 (or earlier if family history exists)',
      'Elevate feet slightly on a low footstool during bowel movements to relax the puborectalis angle',
    ],
    diseases: [
      OrganDisease(
        name: 'Irritable Bowel Syndrome (IBS) & Chronic Constipation',
        severity: 'Common',
        summary:
            'Disorder of gut-brain interaction causing altered bowel rhythm, cramping, and bloating without structural injury.',
        symptoms: [
          'Recurrent abdominal cramping relieved or altered by bowel movements',
          'Constipation, loose stools, or alternating episodes',
          'Bloating and sensation of incomplete emptying',
        ],
        redFlags:
            'Rectal bleeding, nighttime symptoms waking you from sleep, unexplained weight loss, iron anemia, or new onset after age 50 requires prompt colonoscopy.',
        prevention:
            'Gradual soluble fiber (psyllium/kiwi), hydration, regular walking, and gut-directed stress relaxation.',
      ),
      OrganDisease(
        name: 'Diverticulosis & Diverticulitis',
        severity: 'Common',
        summary:
            'Small outpouchings in the colon wall that can occasionally become inflamed or infected.',
        symptoms: [
          'Steady lower-left abdominal pain and tenderness',
          'Fever, nausea, and sudden change in bowel habits',
        ],
        redFlags:
            'High fever, severe worsening belly rigidity, or persistent vomiting indicates complicated diverticulitis — urgent ER care.',
        prevention:
            'High-fiber plant-rich diet, regular exercise, smoking cessation, and limiting red/processed meats.',
      ),
      OrganDisease(
        name: 'Ulcerative Colitis & Colorectal Polyps',
        severity: 'Chronic',
        summary:
            'Continuous autoimmune colon-lining inflammation (UC) or benign precancerous growths (polyps).',
        symptoms: [
          'Bloody or mucus-containing diarrhea and urgent bowel trips (UC)',
          'Polyps are usually completely silent until found and removed during colonoscopy',
        ],
        redFlags:
            'Any persistent rectal bleeding, pencil-thin stools, or unexplained anemia must be evaluated by a physician.',
        prevention:
            'Age-appropriate colonoscopy removes polyps before they can ever become cancer.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Kiwi',
        imageKey: 'kiwi',
        keyNutrients: 'Water-holding Fiber, Actinidin, Vitamin C',
        benefit:
            'Randomized clinical trials prove 2 green kiwis daily gently relieve constipation with less bloating than psyllium.',
        servingTip: '2 ripe green kiwis every morning.',
      ),
      OrganFruit(
        name: 'Figs & Plums (Prunes)',
        imageKey: 'plum',
        keyNutrients: 'Soluble & Insoluble Fiber, Natural Sorbitol, Polyphenols',
        benefit:
            'Promotes smooth stool moisture, fuels butyrate-producing gut microbes, and supports effortless transit.',
        servingTip: '3–4 dried prunes or 2 fresh plums/figs with a full glass of water.',
      ),
      OrganFruit(
        name: 'Raspberries & Dragonfruit',
        imageKey: 'dragonfruit',
        keyNutrients: 'Prebiotic Oligosaccharides, High Fiber (8 g/cup raspberries)',
        benefit:
            'Nourishes Bifidobacteria and Lactobacillus populations that protect the colonic mucus barrier.',
        servingTip: '1 cup fresh raspberries or diced dragonfruit daily.',
      ),
    ],
    nutritionTips: [
      'Increase fiber gradually over 2–3 weeks alongside extra water so your microbiome adapts smoothly',
      'Include daily fermented foods (plain yogurt, kefir, sauerkraut) to enhance colonic microbial diversity',
    ],
    avoidList: [
      'Processed meats (bacon, hot dogs, deli meats — WHO Group 1 colorectal carcinogen)',
      'Chronic reliance on harsh stimulant laxatives without physician oversight',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Bulk & Osmotic Stool Regulators (Constipation / IBS-C)',
        examples: 'Psyllium Husk (soluble fiber), Polyethylene Glycol (PEG 3350), Linaclotide',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Soften stool gently by drawing water into the colon without causing dependency.',
        doctorGuidance:
            'Drink a full glass of water with psyllium; PEG 3350 is gentle and safe for doctor-monitored chronic use.',
      ),
      OrganMedicine(
        drugClass: '5-Aminosalicylates & Biologics (Ulcerative Colitis)',
        examples: 'Mesalamine (oral/rectal), Vedolizumab, Infliximab',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Directly calm colonic mucosal inflammation and maintain steroid-free remission.',
        doctorGuidance:
            'Consistent adherence prevents flare-ups and reduces long-term colorectal cancer risk in UC.',
      ),
      OrganMedicine(
        drugClass: 'Antispasmodics & Enteric Peppermint Oil (IBS Cramping)',
        examples: 'Enteric-coated Peppermint Oil, Dicyclomine, Hyoscyamine',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Relax painful colonic smooth-muscle spasms during IBS flare-ups.',
        doctorGuidance:
            'Use enteric-coated peppermint capsules so oil releases in the intestines rather than triggering heartburn.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Deep Supported Squat (Malasana Colon Alignment)',
        category: 'Mobility',
        durationSeconds: 120,
        frequency: 'Daily morning',
        difficulty: 'Beginner',
        benefit:
            'Naturally straightens the anorectal angle and engages pelvic/colonic motility.',
        steps: [
          'Stand with feet slightly wider than hips, toes turned out 20 degrees.',
          'Hold a sturdy counter or door frame for balance and lower hips gently into a comfortable squat.',
          'Keep spine long and take 8–10 slow deep belly breaths; rise slowly.',
        ],
      ),
      OrganExercise(
        name: 'Clockwise Abdominal Massage & Brisk Walk',
        category: 'Cardio',
        durationSeconds: 900,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Follows the exact anatomical path of the ascending, transverse, and descending colon to stimulate smooth bowel rhythm.',
        steps: [
          'Spend 2 minutes gently massaging the abdomen in clockwise circles (lower right -> up -> across -> down left).',
          'Follow with a brisk 13-minute morning walk after drinking warm water.',
        ],
      ),
    ],
    imageCaption: 'Anatomy of the human large intestine showing cecum, ascending, transverse, descending, and sigmoid colon.',
  ),

  // 23. APPENDIX
  OrganInfo(
    id: 'appendix',
    name: 'Appendix',
    subtitle: 'Microbiome "safe house" & gut immune reservoir',
    latinName: 'Appendix vermiformis',
    system: BodySystem.lymphatic,
    region: BodyRegion.abdomen,
    visibility: OrganVisibility.both,
    mapX: 0.395,
    mapY: 0.615,
    location: 'Lower right abdomen attached to the base of the cecum',
    avgMetrics: '7–10 cm finger-shaped pouch • Rich in immune lymphoid tissue',
    summary:
        'Once dismissed as vestigial, modern research shows the appendix acts as a sheltered "safe house" storing beneficial gut bacteria and immune lymphoid follicles that help repopulate the colon after severe diarrheal infections.',
    keyFunctions: [
      'Harbors a biofilm reserve of beneficial commensal gut bacteria',
      'Produces IgA antibodies via gut-associated lymphoid tissue (GALT)',
      'Helps reboot healthy colonic microbiome after enteric infections',
    ],
    maleNote:
        'Lifetime risk of acute appendicitis is slightly higher in men (~8.6% vs ~6.7% in women), peaking between ages 10 and 30; knowing classic migrating lower-right belly pain saves hours in emergency care.',
    femaleNote:
        'Lower-right abdominal pain in women can mimic ovarian cysts, ectopic pregnancy, or pelvic infection alongside appendicitis — prompt medical imaging (ultrasound) ensures fast, accurate diagnosis.',
    healthyHabits: [
      'Eat plenty of dietary fiber and hydrate well to prevent hardened fecaliths from obstructing the appendix opening',
      'Never use strong laxatives or heating pads on sudden unexplained lower-right belly pain',
      'Recognize early appendicitis signs promptly so it is treated before rupture',
    ],
    diseases: [
      OrganDisease(
        name: 'Acute Appendicitis',
        severity: 'Urgent',
        summary:
            'Sudden obstruction and bacterial inflammation of the appendix requiring rapid surgical or medical care.',
        symptoms: [
          'Dull ache starting near the belly button that migrates to sharp pain in the lower right abdomen',
          'Loss of appetite, nausea, low-grade fever',
          'Pain sharply worse when coughing, walking, or hitting bumps in a car',
        ],
        redFlags:
            'Sudden worsening widespread belly rigidity, high fever, or brief eerie pain relief followed by worsening agony indicates perforation — call emergency services immediately.',
        prevention:
            'High-fiber diets correlate with lower appendicitis incidence across global population studies.',
      ),
      OrganDisease(
        name: 'Appendiceal Mucocele & Neuroendocrine Lesions',
        severity: 'Chronic',
        summary:
            'Rare mucus-filled enlargement or small slow-growing neuroendocrine tumor found incidentally.',
        symptoms: [
          'Often asymptomatic until spotted on CT or ultrasound',
          'Occasional mild chronic lower-right fullness',
        ],
        redFlags:
            'Any persistent lower-right abdominal mass or unexplained flushing/diarrhea needs specialist imaging.',
        prevention:
            'Timely evaluation of persistent localized abdominal pain.',
      ),
      OrganDisease(
        name: 'Post-Appendectomy Microbiome Recovery',
        severity: 'Common',
        summary:
            'Humans live completely full, healthy lives after appendix removal, though nurturing gut flora after antibiotics helps recovery.',
        symptoms: [
          'Temporary post-surgery bloating or irregular stools for 1–3 weeks',
        ],
        redFlags:
            'Post-surgery fever, wound redness/pus, or worsening abdominal pain requires immediate surgeon contact.',
        prevention:
            'Fiber-rich fruits, fermented foods, and gentle walking once cleared by your surgeon.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Pears',
        imageKey: 'pear',
        keyNutrients: 'Insoluble & Soluble Fiber, Water, Polyphenols',
        benefit:
            'Keeps cecal stool soft and mobile so small hardened plugs (fecaliths) are far less likely to block the appendix.',
        servingTip: '1 ripe unpeeled pear daily.',
      ),
      OrganFruit(
        name: 'Raspberries',
        imageKey: 'raspberry',
        keyNutrients: 'Prebiotic Fiber, Ellagitannins, Vitamin C',
        benefit:
            'Feeds protective commensal gut bacteria stored in cecal and appendiceal biofilms.',
        servingTip: '1 cup fresh or frozen raspberries with yogurt or oats.',
      ),
      OrganFruit(
        name: 'Apples',
        imageKey: 'apple',
        keyNutrients: 'Pectin Prebiotic Fiber, Quercetin',
        benefit:
            'Pectin supports healthy gut mucosa and smooth cecal transit.',
        servingTip: '1 whole apple daily.',
      ),
    ],
    nutritionTips: [
      'High daily fiber + hydration keeps stool soft through the ileocecal junction',
      'Fermented dairy or plant yogurts support gut-associated lymphoid immunity',
    ],
    avoidList: [
      'Ignoring migrating lower-right abdominal pain or taking laxatives/enemas during suspected appendicitis',
      'Low-fiber ultra-processed fast-food diets',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Broad-Spectrum Hospital IV Antibiotics (Acute Appendicitis)',
        examples: 'Piperacillin-Tazobactam, Ceftriaxone + Metronidazole (hospital protocol)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Control appendiceal infection prior to laparoscopic appendectomy or as select doctor-supervised non-operative care in uncomplicated cases.',
        doctorGuidance:
            'Appendicitis is ALWAYS managed under urgent hospital surgical evaluation — never self-treat with home antibiotics.',
      ),
      OrganMedicine(
        drugClass: 'Post-Operative Non-Opioid Pain Care',
        examples: 'Scheduled Acetaminophen, short-term Ibuprofen (surgeon-approved)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Manage surgical incision discomfort smoothly while minimizing constipation.',
        doctorGuidance:
            'Follow exact surgeon discharge instructions and avoid heavy lifting during recovery.',
      ),
      OrganMedicine(
        drugClass: 'Probiotic & Fiber Recovery Support (Post-Antibiotic)',
        examples: 'Saccharomyces boulardii / Lactobacillus strains, Gentle Soluble Fiber',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Helps restore gut microbial balance after hospital antibiotic courses.',
        doctorGuidance:
            'Confirm with your doctor first if you are immunocompromised.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Daily Digestive Mobility Walk',
        category: 'Cardio',
        durationSeconds: 900,
        frequency: 'Daily (when healthy)',
        difficulty: 'Beginner',
        benefit:
            'Promotes smooth cecal and colonic motility to keep waste moving effortlessly.',
        steps: [
          'Walk comfortably for 15 minutes daily.',
          'Note: NEVER exercise through sharp lower-right abdominal pain or fever — seek medical care immediately.',
        ],
      ),
      OrganExercise(
        name: 'Pelvic Tilt & Core Flow',
        category: 'Mobility',
        durationSeconds: 120,
        frequency: 'Daily (when healthy)',
        difficulty: 'Beginner',
        benefit:
            'Maintains flexible lower-abdominal circulation and gentle bowel support.',
        steps: [
          'Lie on your back with knees bent and feet hip-width apart.',
          'Exhale and gently flatten lower back into the mat; inhale to release to neutral.',
          'Repeat 12 smooth, pain-free reps.',
        ],
      ),
    ],
    imageCaption: 'Anatomical position of the vermiform appendix attached to the lower-right cecum.',
  ),

  // 24. KIDNEYS
  OrganInfo(
    id: 'kidneys',
    name: 'Kidneys',
    subtitle: 'Twin precision blood filters & pressure regulators',
    latinName: 'Renes',
    system: BodySystem.urinary,
    region: BodyRegion.abdomen,
    visibility: OrganVisibility.both,
    mapX: 0.615,
    mapY: 0.475,
    location: 'Retroperitoneal flanks on both sides of the spine (T12–L3)',
    avgMetrics: '11 cm bean-shaped pair • ~1 million nephrons/kidney • Filters 180 L/day',
    summary:
        'Each kidney houses a million microscopic nephrons that filter 180 liters of blood plasma daily, excreting waste as urine, balancing sodium/potassium/pH, activating Vitamin D, controlling blood pressure (renin), and stimulating red blood cell production (EPO).',
    keyFunctions: [
      'Continuous blood filtration removing urea, creatinine, and drug metabolites',
      'Fluid, sodium, potassium, calcium, and acid-base homeostasis',
      'Blood pressure regulation via the renin-angiotensin-aldosterone system (RAAS)',
      'Erythropoietin (EPO) release for red blood cells and final Vitamin D activation',
    ],
    maleNote:
        'Men experience kidney stones roughly 1.5–2x more often than women (often linked to dehydration, high-sodium/high-animal-protein diets, and uric acid); drinking enough water to keep urine pale straw-yellow cuts stone recurrence in half.',
    femaleNote:
        'Untreated lower urinary infections can ascend to the kidneys (pyelonephritis) more easily in women, and preeclampsia during pregnancy temporarily stresses kidney filtration — early UTI care and blood pressure checks protect nephrons.',
    healthyHabits: [
      'Drink enough plain water daily so urine stays light pale yellow (typically 2–2.5 L unless fluid-restricted)',
      'Keep blood pressure <120/80 and HbA1c well controlled — hypertension & diabetes cause >70% of kidney failure',
      'Avoid frequent overuse of NSAID painkillers (ibuprofen, naproxen, diclofenac), which constrict kidney blood flow',
    ],
    diseases: [
      OrganDisease(
        name: 'Chronic Kidney Disease (CKD)',
        severity: 'Chronic',
        summary:
            'Gradual silent decline in glomerular filtration rate (eGFR) most commonly driven by diabetes or high blood pressure.',
        symptoms: [
          'Silent in stages 1–3 (detected via simple blood eGFR & urine albumin uACR tests)',
          'Later: foamy urine, ankle/eye puffiness, fatigue, nighttime urination, itching',
        ],
        redFlags:
            'Sudden drop in urine output, severe shortness of breath, chest pain, or confusion requires emergency evaluation.',
        prevention:
            'Control BP and blood sugar, limit sodium (<2,000 mg/day), avoid NSAID overuse, get annual eGFR/uACR if high risk.',
      ),
      OrganDisease(
        name: 'Kidney Stones (Nephrolithiasis)',
        severity: 'Common',
        summary:
            'Mineral crystals (most commonly calcium oxalate or uric acid) forming inside the renal pelvis.',
        symptoms: [
          'Intense wave-like flank or lower-back pain radiating toward the groin',
          'Pink, red, or brown blood-tinged urine',
          'Nausea, restlessness, or burning urination',
        ],
        redFlags:
            'Flank pain paired with fever, chills, or inability to urinate is an obstructive infected stone emergency.',
        prevention:
            'Hydrate to produce ≥2.5 L urine/day, add fresh lemon citrate to water, keep sodium low, and eat normal dietary calcium with meals.',
      ),
      OrganDisease(
        name: 'Pyelonephritis (Kidney Infection)',
        severity: 'Urgent',
        summary:
            'Bacterial infection ascending from the bladder into one or both kidneys.',
        symptoms: [
          'High fever, shaking chills, and flank/back aching',
          'Burning or frequent urination and cloudy/foul urine',
          'Nausea or vomiting',
        ],
        redFlags:
            'Fever + flank pain + vomiting or lightheadedness requires urgent medical/ER antibiotics to prevent sepsis.',
        prevention:
            'Treat bladder UTIs early, stay hydrated, and practice gentle urinary hygiene.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Lemons & Limes',
        imageKey: 'lemon',
        keyNutrients: 'Natural Citrate, Vitamin C, Low Potassium',
        benefit:
            'Urinary citrate binds urinary calcium and is clinically proven to inhibit calcium-oxalate kidney stone formation.',
        servingTip: 'Squeeze 1/2 fresh lemon into 2–3 glasses of plain water daily.',
      ),
      OrganFruit(
        name: 'Blueberries & Red Grapes',
        imageKey: 'blueberry',
        keyNutrients: 'Anthocyanins, Low Potassium & Phosphorus (CKD-friendly)',
        benefit:
            'Kidney-friendly antioxidant fruits protecting delicate glomerular capillaries without overloading potassium.',
        servingTip: '1/2 cup fresh blueberries or grapes daily (confirm potassium targets if advanced CKD).',
      ),
      OrganFruit(
        name: 'Apples',
        imageKey: 'apple',
        keyNutrients: 'Pectin Fiber, Low Sodium/Potassium/Phosphorus',
        benefit:
            'Helps manage cholesterol and blood glucose while remaining gentle on renal electrolyte balance.',
        servingTip: '1 medium crisp apple daily.',
      ),
    ],
    nutritionTips: [
      'Keep sodium below 2,000 mg/day — excess sodium raises blood pressure AND spills calcium into urine (causing stones)',
      'If you have Stage 3–5 CKD, always review personal potassium, phosphorus, and protein limits with a renal dietitian',
    ],
    avoidList: [
      'Chronic daily NSAIDs (ibuprofen/naproxen) and unregulated high-dose herbal/creatine megadoses',
      'Dark phosphoric-acid colas (associated with higher stone & CKD risk)',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'SGLT2 Inhibitors & ACEi/ARBs (Kidney-Protective Pillars)',
        examples: 'Empagliflozin, Dapagliflozin; Losartan, Lisinopril; Finerenone',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Lower intraglomerular pressure, cut urine protein leakage, and dramatically slow CKD progression.',
        doctorGuidance:
            'Requires baseline and follow-up blood creatinine & potassium checks; pause temporarily during severe vomiting/dehydration ("sick day rules") per doctor advice.',
      ),
      OrganMedicine(
        drugClass: 'Alpha-Blockers & Potassium Citrate (Kidney Stones)',
        examples: 'Tamsulosin (helps pass small ureteral stones), Potassium Citrate (stone prevention)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Relax ureteral smooth muscle to ease stone passage or alkalize urine to prevent recurrent stones.',
        doctorGuidance:
            'Strain urine if advised so lab stone composition analysis guides exact long-term prevention.',
      ),
      OrganMedicine(
        drugClass: 'Targeted Antibiotics (Pyelonephritis)',
        examples: 'Ciprofloxacin, Ceftriaxone, Trimethoprim-Sulfamethoxazole (culture-guided)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Rapidly eradicate bacterial kidney infections before kidney scarring or sepsis develops.',
        doctorGuidance:
            'Always complete the full prescribed antibiotic course and follow up if fever persists past 48 hours.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Blood-Pressure Lowering Brisk Walk',
        category: 'Cardio',
        durationSeconds: 1500,
        frequency: '5 days/week',
        difficulty: 'Beginner',
        benefit:
            'Lowers systemic arterial pressure and insulin resistance, preserving nephron filtration rate for decades.',
        steps: [
          'Drink 1 glass of water before stepping out.',
          'Walk at a steady moderate pace for 25 minutes.',
          'Rehydrate calmly afterward (avoid extreme heat dehydration without electrolytes).',
        ],
      ),
      OrganExercise(
        name: 'Gentle Lumbar & Flank Mobility Stretch',
        category: 'Mobility',
        durationSeconds: 150,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Relieves lower-back muscular stiffness around the flank region and promotes calm circulation.',
        steps: [
          'Kneel comfortably into Child’s Pose (or sit and lean gently forward over a table).',
          'Take 8 slow breaths expanding the lower back ribs and flanks gently.',
          'Return upright slowly and sip water.',
        ],
      ),
    ],
    imageCaption: 'Internal anatomy of the human kidney showing cortex, medullary pyramids, calyxes, and ureter.',
  ),

  // 25. URINARY BLADDER
  OrganInfo(
    id: 'urinary_bladder',
    name: 'Urinary Bladder',
    subtitle: 'Expandable muscular reservoir for urinary elimination',
    latinName: 'Vesica urinaria',
    system: BodySystem.urinary,
    region: BodyRegion.pelvis,
    visibility: OrganVisibility.both,
    mapX: 0.50,
    mapY: 0.675,
    location: 'Lower pelvic cavity behind the pubic bone',
    avgMetrics: 'Comfortable capacity 350–500 mL • Urinates 6–8 times/day',
    summary:
        'Lined by waterproof urothelium and wrapped in the detrusor smooth muscle, the bladder stretches effortlessly to store urine arriving from the kidneys and contracts synchronously with pelvic-floor relaxation to empty cleanly.',
    keyFunctions: [
      'Low-pressure elastic urine storage protecting the kidneys from backpressure',
      'Coordinated detrusor contraction and sphincter relaxation for voluntary emptying',
      'Protective glycosaminoglycan mucus lining guarding against urinary bacteria',
    ],
    maleNote:
        'After age 50, age-related prostate enlargement frequently narrows the bladder outlet causing weak stream, hesitancy, or nighttime trips (nocturia); avoiding excess late-evening fluids and seeing a urologist early protects bladder muscle tone.',
    femaleNote:
        'A shorter urethra makes bladder UTIs ~8x more common in women, and childbirth/menopause can weaken pelvic-floor support leading to stress leakage; daily Kegel pelvic-floor training and local vaginal estrogen (post-menopause) are highly effective.',
    healthyHabits: [
      'Empty the bladder calmly every 3–4 hours without chronically holding urine for excessive periods',
      'Relax fully when urinating (avoid rushing or bearing down hard)',
      'Quit smoking — tobacco toxins excreted in urine are the #1 preventable cause of bladder cancer',
    ],
    diseases: [
      OrganDisease(
        name: 'Urinary Tract Infection (Cystitis)',
        severity: 'Common',
        summary:
            'Bacterial colonization (most often E. coli) inflaming the bladder mucosa.',
        symptoms: [
          'Burning or stinging pain during urination (dysuria)',
          'Frequent urgent small-volume trips to the bathroom',
          'Cloudy or strong-smelling urine and lower pelvic pressure',
        ],
        redFlags:
            'Fever, chills, back/flank pain, vomiting, or visible blood in urine requires prompt physician evaluation.',
        prevention:
            'Stay well hydrated, urinate soon after sexual intercourse, wipe front-to-back, and avoid harsh scented soaps.',
      ),
      OrganDisease(
        name: 'Overactive Bladder (OAB) & Stress Incontinence',
        severity: 'Common',
        summary:
            'Sudden involuntary detrusor urgency spasms or leakage during coughing, laughing, or jumping.',
        symptoms: [
          'Sudden compelling urge to urinate difficult to postpone',
          'Waking 2+ times nightly to urinate (nocturia)',
          'Small urine leaks when sneezing or exercising',
        ],
        redFlags:
            'Sudden new incontinence with leg weakness or back pain requires urgent spinal evaluation.',
        prevention:
            'Pelvic-floor (Kegel) training, moderating caffeine/alcohol/carbonated irritants, and bladder retraining.',
      ),
      OrganDisease(
        name: 'Hematuria & Interstitial Cystitis',
        severity: 'Chronic',
        summary:
            'Blood in the urine (always needs evaluation) or chronic non-infectious bladder wall pain syndrome.',
        symptoms: [
          'Pink, red, or cola-colored urine (hematuria)',
          'Chronic pelvic bladder fullness relieved temporarily after voiding (IC)',
        ],
        redFlags:
            'Painless visible blood in the urine ALWAYS warrants prompt urology workup (cystoscopy/imaging) to rule out stones or bladder tumors.',
        prevention:
            'Never smoke, hydrate consistently, and avoid occupational aromatic-amine chemical exposures.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Cranberries',
        imageKey: 'cranberry',
        keyNutrients: 'Type-A Proanthocyanidins (PACs), Vitamin C',
        benefit:
            'Cochrane systematic reviews confirm cranberry PACs help prevent E. coli fimbriae from clinging to the bladder wall, cutting recurrent UTIs.',
        servingTip: 'Unsweetened pure cranberry extract/juice (skip sugary cranberry cocktails).',
      ),
      OrganFruit(
        name: 'Pears',
        imageKey: 'pear',
        keyNutrients: 'High Water, Low Acid, Soluble Fiber',
        benefit:
            'One of the gentlest bladder-soothing fruits (non-acidic, ideal even for sensitive overactive bladders).',
        servingTip: '1 ripe fresh pear daily.',
      ),
      OrganFruit(
        name: 'Watermelon',
        imageKey: 'watermelon',
        keyNutrients: '92% Water, Mild Natural Hydration, Lycopene',
        benefit:
            'Promotes gentle dilute urine flow that naturally flushes bacteria from the lower urinary tract.',
        servingTip: '1–2 cups chilled cubes during daytime hours (avoid late bedtime).',
      ),
    ],
    nutritionTips: [
      'Dilute pale-yellow urine is the single best natural defense against bladder irritation and UTIs',
      'If experiencing bladder urgency, test reducing excess coffee, energy drinks, artificial sweeteners, and spicy foods',
    ],
    avoidList: [
      'Smoking (major bladder carcinogen) and chronic severe dehydration',
      'Pushing or straining hard during bowel movements (weakens pelvic floor supporting the bladder)',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'First-Line UTI Antibiotics (Uncomplicated Cystitis)',
        examples: 'Nitrofurantoin (5 days), Fosfomycin (single dose), Trimethoprim-Sulfamethoxazole',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Quickly eliminate confirmed bacterial bladder infection before it spreads to the kidneys.',
        doctorGuidance:
            'Urine dipstick/culture helps match the right antibiotic; phenazopyridine (OTC) only numbs burning temporarily and does not cure infection.',
      ),
      OrganMedicine(
        drugClass: 'Beta-3 Agonists & Antimuscarinics (Overactive Bladder)',
        examples: 'Mirabegron, Vibegron, Solifenacin, Oxybutynin',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Relax hyperactive bladder smooth muscle to expand holding capacity and reduce sudden urgency.',
        doctorGuidance:
            'Beta-3 agonists avoid dry-mouth and cognitive side effects; mirabegron requires periodic blood pressure monitoring.',
      ),
      OrganMedicine(
        drugClass: 'Topical Vaginal Estrogen (Post-Menopausal Recurrent UTIs)',
        examples: 'Low-dose Estradiol vaginal cream/ring/tablet (female patients)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Restores protective acidic Lactobacillus flora around the urethra, cutting post-menopausal UTIs by ~50%.',
        doctorGuidance:
            'Acts locally with minimal systemic absorption; discuss with your gynecologist or urologist.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Kegel Pelvic Floor Strengthening',
        category: 'Pelvic Floor',
        durationSeconds: 180,
        frequency: 'Daily (3 sets of 10)',
        difficulty: 'Beginner',
        benefit:
            'Strengthens the muscular hammock supporting bladder neck closure and calms urgency signals.',
        steps: [
          'Empty your bladder first, then sit or lie comfortably.',
          'Gently lift and squeeze the pelvic floor muscles (as if stopping urine mid-stream or holding gas) WITHOUT clenching thighs or holding breath.',
          'Hold cleanly for 5 seconds, then completely relax the pelvic floor for 5 full seconds.',
          'Repeat 10 controlled contractions smoothly.',
        ],
      ),
      OrganExercise(
        name: 'Glute Bridge with Pelvic Floor Lift',
        category: 'Pelvic Floor',
        durationSeconds: 150,
        frequency: '4 days/week',
        difficulty: 'Beginner',
        benefit:
            'Integrates pelvic floor stability with glute and deep core muscles.',
        steps: [
          'Lie on your back with knees bent and feet flat hip-width apart.',
          'Exhale, gently lift pelvic floor, and raise hips into a smooth straight line.',
          'Hold 3 seconds at the top, inhale and lower hips slowly while relaxing the pelvic floor (12 reps).',
        ],
      ),
    ],
    imageCaption: 'Anatomy of the urinary bladder, ureters, trigone, and sphincter control.',
  ),

  // 26. PITUITARY GLAND
  OrganInfo(
    id: 'pituitary',
    name: 'Pituitary Gland',
    subtitle: 'Pea-sized "master gland" orchestrating every hormone',
    latinName: 'Hypophysis',
    system: BodySystem.endocrine,
    region: BodyRegion.headNeck,
    visibility: OrganVisibility.both,
    mapX: 0.48,
    mapY: 0.088,
    location: 'Sella turcica bony cradle at base of brain behind the optic chiasm',
    avgMetrics: 'Pea-sized (~0.5 g • 1 cm) • Anterior & posterior lobes',
    summary:
        'Controlled by the hypothalamus just above it, the pituitary gland secretes master signaling hormones (TSH, ACTH, GH, LH, FSH, prolactin, oxytocin, ADH) that direct the thyroid, adrenals, growth, water balance, and reproductive glands.',
    keyFunctions: [
      'Directs thyroid (TSH), adrenal stress response (ACTH), and sex hormones (LH/FSH)',
      'Growth hormone (GH) pulses during deep sleep supporting muscle, bone, and tissue repair',
      'Antidiuretic hormone (ADH/vasopressin) regulating kidney water retention and hydration',
      'Prolactin and oxytocin governing lactation, bonding, and childbirth contractions',
    ],
    maleNote:
        'Pituitary suppression (from chronic opioid/anabolic steroid misuse, severe sleep apnea, or benign prolactinomas) can cause secondary low testosterone and fatigue — never use unprescribed testosterone without checking LH, FSH, and prolactin first.',
    femaleNote:
        'Benign prolactinomas occur more often in reproductive-age women, causing irregular/missed periods or milky nipple discharge; modern dopamine-agonist medication shrinks most prolactinomas effectively without surgery.',
    healthyHabits: [
      'Protect deep slow-wave sleep — ~70% of daily growth hormone pulses release during early-night deep sleep',
      'Avoid head concussions (helmets during cycling/contact sports protect the fragile pituitary stalk)',
      'Never take unprescribed exogenous anabolic steroids or unregulated hormone boosters',
    ],
    diseases: [
      OrganDisease(
        name: 'Benign Pituitary Adenoma (Prolactinoma / Non-Functioning)',
        severity: 'Chronic',
        summary:
            'Non-cancerous slow-growing pituitary nodule that may overproduce a hormone or press on nearby optic nerves.',
        symptoms: [
          'Irregular periods, milky breast discharge, or low libido/erectile changes',
          'Gradual loss of outer peripheral vision ("tunnel vision")',
          'Persistent frontal headaches or unexplained fatigue',
        ],
        redFlags:
            'Sudden severe headache with rapid vision loss or double vision signals pituitary apoplexy — immediate ER emergency.',
        prevention:
            'Early endocrine blood panel and MRI evaluation if unexplained hormone shifts or peripheral vision narrowing appear.',
      ),
      OrganDisease(
        name: 'Hypopituitarism',
        severity: 'Chronic',
        summary:
            'Underproduction of one or more pituitary hormones following head trauma, surgery, radiation, or inflammation.',
        symptoms: [
          'Profound persistent fatigue, cold intolerance, dizziness on standing',
          'Loss of menstrual periods or reduced muscle mass/libido',
          'Excessive thirst and huge pale urine volumes (AVP deficiency / diabetes insipidus)',
        ],
        redFlags:
            'Severe weakness, vomiting, low blood pressure, and confusion indicate adrenal crisis — emergency IV hydrocortisone needed.',
        prevention:
            'Follow up with endocrine lab testing after moderate-to-severe head injury or pituitary surgery.',
      ),
      OrganDisease(
        name: 'Acromegaly & Cushing’s Disease',
        severity: 'Chronic',
        summary:
            'Excess growth hormone (enlarging hands/feet/jaw) or excess ACTH driving high cortisol.',
        symptoms: [
          'Rings or shoe size gradually becoming tight, coarsened facial features (Acromegaly)',
          'Central weight gain, rounded face, purple abdominal stretch marks, high BP (Cushing’s)',
        ],
        redFlags:
            'Severe uncontrolled hypertension, diabetes, or visual field cuts need prompt endocrinologist evaluation.',
        prevention:
            'Early recognition of subtle slow physical changes leads to high cure rates.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Avocado',
        imageKey: 'avocado',
        keyNutrients: 'Healthy Monounsaturated Fats, Vitamin B6, Folate',
        benefit:
            'Supplies essential lipid precursors and Vitamin B6 (a cofactor supporting healthy hypothalamic-pituitary dopamine & prolactin balance).',
        servingTip: '1/2 avocado daily with meals.',
      ),
      OrganFruit(
        name: 'Bananas',
        imageKey: 'banana',
        keyNutrients: 'Vitamin B6, Potassium, Natural Tryptophan',
        benefit:
            'Supports neurotransmitter balance (dopamine/serotonin) regulating hypothalamic-pituitary signaling.',
        servingTip: '1 medium banana with breakfast or post-workout.',
      ),
      OrganFruit(
        name: 'Walnuts & Berries',
        imageKey: 'walnut',
        keyNutrients: 'Omega-3 ALA, Polyphenols, Trace Minerals',
        benefit:
            'Lowers hypothalamic neuroinflammation so endocrine feedback loops stay sensitive and accurate.',
        servingTip: 'Small handful of walnuts paired with fresh blueberries.',
      ),
    ],
    nutritionTips: [
      'Eat balanced protein, healthy fats, and micronutrients (zinc, B6, magnesium) rather than extreme crash calorie restriction (which suppresses LH/FSH)',
      'Keep steady sleep-wake light cues to anchor circadian pituitary rhythms',
    ],
    avoidList: [
      'Unprescribed anabolic steroids, extreme starvation diets, and chronic sleep deprivation',
      'Head trauma without proper protective helmets',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Dopamine Agonists (Prolactinoma Treatment)',
        examples: 'Cabergoline, Bromocriptine',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Normalize high prolactin levels, restore fertility/periods, and shrink prolactin-secreting pituitary adenomas.',
        doctorGuidance:
            'Usually taken once or twice weekly with food at bedtime to minimize mild dizziness/nausea.',
      ),
      OrganMedicine(
        drugClass: 'Targeted Hormone Replacement (Hypopituitarism)',
        examples: 'Hydrocortisone, Levothyroxine, Desmopressin (AVP deficiency), Somatropin',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Precisely replace deficient downstream hormones under endocrinologist oversight.',
        doctorGuidance:
            'Patients on cortisol replacement must learn "stress-dosing" for illness and wear a medical alert ID.',
      ),
      OrganMedicine(
        drugClass: 'Somatostatin Analogs (Acromegaly)',
        examples: 'Octreotide, Lanreotide, Pegvisomant',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Lower excess growth hormone and IGF-1 levels when surgery alone is incomplete.',
        doctorGuidance:
            'Managed by a dedicated pituitary endocrinology team with serial IGF-1 and MRI monitoring.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Compound Strength & Sleep-GH Booster',
        category: 'Strength',
        durationSeconds: 600,
        frequency: '3 days/week',
        difficulty: 'Moderate',
        benefit:
            'Resistance exercise naturally stimulates healthy physiological growth-hormone pulses and deepens restorative sleep.',
        steps: [
          'Perform 10–12 bodyweight squats or dumbbell goblet squats.',
          'Perform 10 incline push-ups or chest presses.',
          'Perform 10 resistance-band rows for upper back.',
          'Rest 60 seconds and complete 3 smooth rounds (finish workouts at least 2 hours before bed).',
        ],
      ),
      OrganExercise(
        name: 'Evening Down-Regulation Breath',
        category: 'Breathing',
        durationSeconds: 180,
        frequency: 'Nightly before sleep',
        difficulty: 'Beginner',
        benefit:
            'Calms hypothalamic-pituitary-adrenal (HPA) evening cortisol so deep nighttime GH recovery peaks.',
        steps: [
          'Dim screens and sit comfortably on the edge of bed.',
          'Inhale quietly through the nose for 4 seconds, exhale effortlessly for 6–8 seconds.',
          'Complete 12 calm breaths to transition smoothly into deep sleep.',
        ],
      ),
    ],
    imageCaption: 'Sagittal brain anatomy illustrating the pituitary gland and hypothalamus beneath the optic chiasm.',
  ),
];
