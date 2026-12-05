import '../models/organ_models.dart';

const List<OrganInfo> organsPart1 = [
  // 1. BRAIN
  OrganInfo(
    id: 'brain',
    name: 'Brain',
    subtitle: 'Central command for cognition, memory & movement',
    latinName: 'Encephalon',
    system: BodySystem.nervous,
    region: BodyRegion.headNeck,
    visibility: OrganVisibility.both,
    mapX: 0.50,
    mapY: 0.065,
    location: 'Cranial cavity inside the skull',
    avgMetrics: '1,300–1,450 g • ~86 billion neurons',
    summary:
        'The brain coordinates thought, memory, emotion, speech, sensory processing, and voluntary and involuntary bodily functions. Though only about 2% of body weight, it consumes roughly 20% of resting oxygen and glucose.',
    keyFunctions: [
      'Executive decision-making, memory consolidation, and language processing',
      'Motor coordination, balance, and fine muscle control via the cerebellum',
      'Autonomic regulation of breathing, heart rate, and blood pressure via the brainstem',
      'Sensory integration of sight, sound, touch, smell, and taste',
    ],
    maleNote:
        'Men experience higher age-adjusted stroke incidence earlier in midlife and higher rates of traumatic brain injury; controlling blood pressure, sleep apnea, and LDL cholesterol is critical for neuroprotection.',
    femaleNote:
        'Women experience migraines roughly 3x more often (often linked to estrogen shifts) and face higher lifetime Alzheimer’s risk, making aerobic exercise, restorative sleep, and midlife vascular care especially valuable.',
    healthyHabits: [
      'Prioritize 7–9 hours of consistent sleep to support glymphatic waste clearance',
      'Keep blood pressure below 120/80 mmHg to protect cerebral microvessels',
      'Engage in lifelong learning, social connection, and dual-task movement',
    ],
    diseases: [
      OrganDisease(
        name: 'Ischemic & Hemorrhagic Stroke',
        severity: 'Urgent',
        summary:
            'Sudden interruption of blood flow or bleeding inside brain tissue causing rapid neuronal injury.',
        symptoms: [
          'Sudden facial drooping on one side',
          'Arm or leg weakness/numbness',
          'Slurred speech or trouble understanding words',
          'Sudden severe headache or vision loss',
        ],
        redFlags:
            'FAST emergency: Face drooping, Arm weakness, Speech difficulty — call emergency services immediately.',
        prevention:
            'Control hypertension, atrial fibrillation, diabetes, avoid tobacco, and exercise regularly.',
      ),
      OrganDisease(
        name: 'Migraine Disorder',
        severity: 'Common',
        summary:
            'Recurrent neurovascular headaches characterized by throbbing unilateral pain and sensory sensitivity.',
        symptoms: [
          'Pulsating moderate-to-severe head pain',
          'Light (photophobia) and sound sensitivity',
          'Nausea or visual aura (flashing zigzags)',
        ],
        redFlags:
            'Sudden "thunderclap" worst headache of life, fever with stiff neck, or new headache after age 50 requires urgent ER evaluation.',
        prevention:
            'Maintain steady sleep/meal schedules, hydrate well, track food/stress triggers, and manage magnesium intake.',
      ),
      OrganDisease(
        name: 'Alzheimer’s Disease & Cognitive Decline',
        severity: 'Chronic',
        summary:
            'Progressive neurodegenerative condition involving amyloid plaques, tau tangles, and memory loss.',
        symptoms: [
          'Short-term memory loss affecting daily tasks',
          'Difficulty finding words or planning',
          'Disorientation to time or familiar places',
        ],
        redFlags:
            'Rapid confusion over hours to days signals delirium, infection, or stroke — seek immediate medical evaluation.',
        prevention:
            'Mediterranean-MIND diet, regular aerobic exercise, hearing correction, blood pressure control, and quality sleep.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Blueberries',
        imageKey: 'blueberry',
        keyNutrients: 'Anthocyanins, Vitamin C, Manganese',
        benefit:
            'Anthocyanins cross the blood-brain barrier, lowering neuroinflammation and supporting synaptic memory signaling.',
        servingTip: '1/2 to 1 cup fresh or frozen daily with oats or yogurt.',
      ),
      OrganFruit(
        name: 'Avocado',
        imageKey: 'avocado',
        keyNutrients: 'Monounsaturated fats, Folate, Lutein, Potassium',
        benefit:
            'Supports healthy cerebral blood flow and myelin sheath integrity while supplying brain-active lutein.',
        servingTip: '1/2 medium avocado on whole-grain toast or in salads.',
      ),
      OrganFruit(
        name: 'Walnuts',
        imageKey: 'walnut',
        keyNutrients: 'Plant Omega-3 (ALA), Polyphenols, Vitamin E',
        benefit:
            'Rich in neuroprotective polyphenols and alpha-linolenic acid associated with improved cognitive scores.',
        servingTip: 'A small handful (28 g / ~14 halves) as an afternoon snack.',
      ),
    ],
    nutritionTips: [
      'Follow the MIND diet emphasizing berries, leafy greens, fatty fish, and extra-virgin olive oil',
      'Stay hydrated — even 2% dehydration impairs working memory and focus',
    ],
    avoidList: [
      'Excess refined sugar and ultra-processed trans fats',
      'Heavy alcohol intake and smoking, which accelerate brain atrophy',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Triptans & CGRP Inhibitors (Migraine)',
        examples: 'Sumatriptan, Rizatriptan, Rimegepant, Erenumab',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Abort acute migraine attacks or reduce monthly migraine frequency by modulating serotonin and CGRP pathways.',
        doctorGuidance:
            'Avoid triptans in uncontrolled hypertension or coronary artery disease; limit acute pain relievers to prevent rebound headaches.',
      ),
      OrganMedicine(
        drugClass: 'Antiplatelets & Anticoagulants (Stroke Prevention)',
        examples: 'Low-dose Aspirin, Clopidogrel, Apixaban',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Prevent clot formation in patients with prior TIA/stroke or atrial fibrillation.',
        doctorGuidance:
            'Never start daily aspirin or stop anticoagulants without physician direction due to bleeding risk.',
      ),
      OrganMedicine(
        drugClass: 'Cholinesterase Inhibitors (Cognitive Care)',
        examples: 'Donepezil, Rivastigmine, Memantine',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Boost acetylcholine or modulate glutamate signaling to support memory and daily function in dementia.',
        doctorGuidance:
            'Requires neurologist or geriatrician evaluation, ECG screening when indicated, and ongoing follow-up.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Brisk Aerobic Brain Walk',
        category: 'Cardio',
        durationSeconds: 1200,
        frequency: '5 days/week',
        difficulty: 'Beginner',
        benefit:
            'Elevates BDNF (brain-derived neurotrophic factor) and increases hippocampal blood flow.',
        steps: [
          'Warm up with 2 minutes of easy walking and relaxed shoulder rolls.',
          'Increase pace to brisk walking where you can speak in short sentences.',
          'Focus on upright posture, natural arm swing, and rhythmic nasal breathing.',
          'Cool down for 2 minutes at a slow stroll and hydrate.',
        ],
      ),
      OrganExercise(
        name: 'Dual-Task Balance & Recall Drill',
        category: 'Balance',
        durationSeconds: 180,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Simultaneously engages cerebellum, motor cortex, and prefrontal working memory.',
        steps: [
          'Stand near a wall or sturdy chair for safety.',
          'Lift one foot 2 inches off the floor and balance for 30 seconds.',
          'While balancing, count backwards from 100 by 3s or name 10 fruits.',
          'Switch legs and repeat for 3 smooth rounds.',
        ],
      ),
    ],
    imageCaption: 'Lateral anatomical view of the human brain lobes and cerebellum.',
  ),

  // 2. SPINAL CORD
  OrganInfo(
    id: 'spinal_cord',
    name: 'Spinal Cord',
    subtitle: 'Neural highway connecting brain & body',
    latinName: 'Medulla spinalis',
    system: BodySystem.nervous,
    region: BodyRegion.headNeck,
    visibility: OrganVisibility.both,
    mapX: 0.50,
    mapY: 0.21,
    location: 'Vertebral canal from brainstem to L1–L2 vertebra',
    avgMetrics: '42–45 cm long • 31 pairs of spinal nerves',
    summary:
        'Protected inside the bony spinal column, the spinal cord carries motor commands from the brain to muscles, relays sensory signals back to the brain, and executes rapid protective reflexes.',
    keyFunctions: [
      'Bidirectional transmission of nerve impulses between brain and limbs/organs',
      'Execution of rapid spinal reflexes (e.g., pulling away from heat)',
      'Autonomic nerve distribution controlling bladder, bowel, and blood vessel tone',
    ],
    maleNote:
        'Heavy lifting, contact sports, and lumbar disc strain are frequent causes of cervical/lumbar nerve compression in men; core bracing and ergonomic lifting prevent herniations.',
    femaleNote:
        'Pregnancy shifts center of gravity and loosens spinal ligaments, while post-menopausal vertebral bone loss raises compression fracture risk; core stabilization and vitamin D/calcium protect spinal alignment.',
    healthyHabits: [
      'Avoid prolonged hunched neck posture ("tech neck") at screens',
      'Lift heavy objects by hinging at the hips and knees, not rounding the spine',
      'Sleep on a supportive mattress keeping the neck aligned with the thoracic spine',
    ],
    diseases: [
      OrganDisease(
        name: 'Herniated Disc & Sciatica',
        severity: 'Common',
        summary:
            'Bulging intervertebral disc pressing on adjacent spinal nerve roots, causing radiating pain.',
        symptoms: [
          'Sharp shooting pain from lower back down the buttock and leg',
          'Tingling, numbness, or pins-and-needles in a limb',
          'Pain aggravated by sitting or coughing',
        ],
        redFlags:
            'Loss of bowel/bladder control, saddle numbness, or sudden foot drop indicates cauda equina syndrome — emergency hospital care required.',
        prevention:
            'Strengthen deep core stabilizers, avoid prolonged sitting, and keep healthy body weight.',
      ),
      OrganDisease(
        name: 'Spinal Stenosis',
        severity: 'Chronic',
        summary:
            'Narrowing of the spinal canal that puts pressure on the cord or nerve roots.',
        symptoms: [
          'Leg cramping or heaviness when walking (relieved by leaning forward)',
          'Neck stiffness or hand clumsiness in cervical stenosis',
          'Balance instability',
        ],
        redFlags:
            'Progressive gait instability, hand weakness, or urinary urgency requires prompt neurosurgical or orthopedic assessment.',
        prevention:
            'Low-impact mobility work, smoking cessation (protects disc blood supply), and posture care.',
      ),
      OrganDisease(
        name: 'Peripheral & Spinal Myelopathy',
        severity: 'Urgent',
        summary:
            'Compression or inflammation of the spinal cord impairing coordination and sensation.',
        symptoms: [
          'Difficulty buttoning shirts or fine finger movements',
          'Electric-shock sensation down spine when bending neck',
          'Unsteady wide-based walk',
        ],
        redFlags:
            'Rapidly worsening weakness or numbness in both legs requires emergency MRI evaluation.',
        prevention:
            'Use seatbelts, avoid diving into shallow water, and address severe vitamin B12 deficiency early.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Tart Cherries',
        imageKey: 'cherry',
        keyNutrients: 'Anthocyanins, Melatonin, Vitamin C',
        benefit:
            'Natural anti-inflammatory compounds help reduce musculoskeletal and nerve-root inflammation.',
        servingTip: '1/2 cup fresh cherries or unsweetened tart cherry juice post-activity.',
      ),
      OrganFruit(
        name: 'Pineapple',
        imageKey: 'pineapple',
        keyNutrients: 'Bromelain, Manganese, Vitamin C',
        benefit:
            'Bromelain enzyme supports soft-tissue recovery and vitamin C fuels collagen in intervertebral discs.',
        servingTip: '1 cup fresh pineapple chunks with breakfast or snacks.',
      ),
      OrganFruit(
        name: 'Avocado',
        imageKey: 'avocado',
        keyNutrients: 'Vitamin B6, Potassium, Healthy Fats',
        benefit:
            'Provides B vitamins and lipid building blocks essential for healthy nerve myelin and muscle relaxation.',
        servingTip: '1/2 avocado daily alongside leafy greens or eggs.',
      ),
    ],
    nutritionTips: [
      'Ensure adequate Vitamin B12 (critical for spinal cord myelin integrity) and Vitamin D',
      'Stay well hydrated — spinal discs are over 70% water and rehydrate overnight',
    ],
    avoidList: [
      'Tobacco smoke, which constricts microvessels nourishing spinal discs',
      'Prolonged sedentary sitting without 30-minute movement breaks',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'NSAIDs (Short-Term Anti-Inflammatory)',
        examples: 'Ibuprofen, Naproxen, Celecoxib',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Reduce inflammation around irritated spinal nerve roots and facet joints.',
        doctorGuidance:
            'Take with food at lowest effective dose; avoid chronic use if you have kidney disease, stomach ulcers, or heart risk.',
      ),
      OrganMedicine(
        drugClass: 'Neuropathic Pain Modulators',
        examples: 'Gabapentin, Pregabalin, Duloxetine',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Calm hyperactive nerve-pain firing in sciatica, radiculopathy, and chronic neuropathic pain.',
        doctorGuidance:
            'Titrate gradually under physician care; may cause drowsiness and should never be stopped abruptly.',
      ),
      OrganMedicine(
        drugClass: 'Targeted Epidural Corticosteroids / B12 Therapy',
        examples: 'Methylprednisolone (oral/epidural), Cyanocobalamin',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Rapidly decrease severe nerve root swelling or correct B12-deficiency myelopathy.',
        doctorGuidance:
            'Administered only after clinical exam and imaging diagnosis by a spine specialist or physician.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Cat-Cow Spinal Mobility',
        category: 'Mobility',
        durationSeconds: 120,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Gently decompresses intervertebral discs and improves cerebrospinal & segmental mobility.',
        steps: [
          'Start on hands and knees with wrists under shoulders and knees under hips.',
          'Inhale: gently drop belly, lift chest and gaze forward (Cow).',
          'Exhale: round upper back smoothly toward the ceiling and tuck chin (Cat).',
          'Move slowly for 10–12 smooth, pain-free breaths.',
        ],
      ),
      OrganExercise(
        name: 'McGill Bird-Dog Core Brace',
        category: 'Strength',
        durationSeconds: 180,
        frequency: '4–5 days/week',
        difficulty: 'Beginner',
        benefit:
            'Stabilizes lumbar vertebrae without heavy spinal compression.',
        steps: [
          'Begin on hands and knees with a neutral, flat back.',
          'Gently brace your abdominal muscles as if preparing for a light tap.',
          'Extend right arm forward and left leg straight back without twisting hips.',
          'Hold 6 seconds, return smoothly, and alternate sides for 10 reps each.',
        ],
      ),
    ],
    imageCaption: 'Spinal cord anatomy showing vertebral protection and spinal nerve roots.',
  ),

  // 3. EYES
  OrganInfo(
    id: 'eyes',
    name: 'Eyes',
    subtitle: 'Optical vision organs with light-sensing retina',
    latinName: 'Oculus',
    system: BodySystem.sensory,
    region: BodyRegion.headNeck,
    visibility: OrganVisibility.both,
    mapX: 0.445,
    mapY: 0.088,
    location: 'Bony orbital cavities of the anterior skull',
    avgMetrics: '~24 mm diameter • ~126 million photoreceptors/eye',
    summary:
        'The eyes focus light through the cornea and crystalline lens onto the retina, where rods and cones convert photons into electrical signals transmitted along the optic nerve to the visual cortex.',
    keyFunctions: [
      'High-acuity color and night vision via retinal cones and rods',
      'Dynamic focus adjustment (accommodation) for near and distant objects',
      'Depth perception through binocular stereoscopic vision',
      'Tear-film lubrication protecting the cornea from microbes and dryness',
    ],
    maleNote:
        'X-linked red-green color vision deficiency affects ~8% of men, and occupational eye injuries are more common in men — ANSI-rated safety eyewear during power-tool or sports use is essential.',
    femaleNote:
        'Women have higher rates of dry eye syndrome (especially around hormonal transitions and menopause) and slightly higher autoimmune uveitis incidence; preservative-free lubricating drops and omega-3s help.',
    healthyHabits: [
      'Follow the 20-20-20 rule during screen use (every 20 min, look 20 ft away for 20 sec)',
      'Wear UV400 sunglasses outdoors to reduce cataract and macular damage',
      'Get comprehensive dilated eye exams every 1–2 years (annually if diabetic)',
    ],
    diseases: [
      OrganDisease(
        name: 'Glaucoma',
        severity: 'Chronic',
        summary:
            'Optic nerve damage commonly linked to elevated intraocular pressure causing gradual peripheral vision loss.',
        symptoms: [
          'Often completely symptom-free in early stages',
          'Slow loss of peripheral side vision',
          'Halos around lights or severe eye ache in acute angle-closure',
        ],
        redFlags:
            'Sudden severe eye pain, nausea, blurred vision, and rainbow halos around lights is an ocular emergency.',
        prevention:
            'Routine eye pressure and optic nerve checks, aerobic exercise, and controlling blood pressure.',
      ),
      OrganDisease(
        name: 'Cataracts',
        severity: 'Common',
        summary:
            'Progressive clouding of the eye’s natural lens causing glare and faded colors.',
        symptoms: [
          'Cloudy, dim, or yellowish vision',
          'Increased glare and halos while night driving',
          'Frequent eyeglass prescription changes',
        ],
        redFlags:
            'Sudden curtain-like shadow or burst of new floaters/flashes signals retinal detachment — seek urgent care.',
        prevention:
            'Wear UV-blocking sunglasses, avoid smoking, and keep blood glucose well controlled.',
      ),
      OrganDisease(
        name: 'Age-Related Macular Degeneration (AMD) & Dry Eye',
        severity: 'Chronic',
        summary:
            'Central retinal deterioration (AMD) or tear-film instability causing gritty, burning eyes.',
        symptoms: [
          'Wavy or distorted straight lines (Amsler grid changes)',
          'Blurry central reading spot',
          'Stinging, redness, or watering eyes during screen work',
        ],
        redFlags:
            'Sudden distortion of straight lines or central blind spot requires prompt retinal specialist evaluation.',
        prevention:
            'Lutein/zeaxanthin-rich diet, smoking cessation, and regular blinking during screen time.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Blueberries',
        imageKey: 'blueberry',
        keyNutrients: 'Anthocyanins, Vitamin C, Resveratrol',
        benefit:
            'Supports retinal capillary health and reduces oxidative stress in photoreceptors.',
        servingTip: '1/2 cup daily with breakfast or yogurt.',
      ),
      OrganFruit(
        name: 'Mango',
        imageKey: 'mango',
        keyNutrients: 'Beta-carotene (Vitamin A), Lutein, Zeaxanthin',
        benefit:
            'Supplies vitamin A precursors vital for night vision (rhodopsin) and macular pigment protection.',
        servingTip: '1/2 cup fresh sliced mango 3–4 times per week.',
      ),
      OrganFruit(
        name: 'Oranges & Citrus',
        imageKey: 'orange',
        keyNutrients: 'Vitamin C, Flavonoids, Folate',
        benefit:
            'High ocular Vitamin C levels protect the crystalline lens from oxidative cataract formation.',
        servingTip: '1 whole fresh orange daily (better fiber than juice).',
      ),
    ],
    nutritionTips: [
      'Pair colorful fruits with dark leafy greens (spinach/kale) for macular lutein and zeaxanthin',
      'Include dietary omega-3 fatty acids to support healthy meibomian tear-film glands',
    ],
    avoidList: [
      'Smoking, which doubles AMD and cataract risk',
      'Sleeping in contact lenses or rubbing eyes with unwashed hands',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Prostaglandin Analog Eye Drops (Glaucoma)',
        examples: 'Latanoprost, Bimatoprost, Timolol',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Lower intraocular pressure by improving fluid drainage or reducing aqueous humor production.',
        doctorGuidance:
            'Use consistently at prescribed times daily; skipping doses allows silent optic nerve damage.',
      ),
      OrganMedicine(
        drugClass: 'Preservative-Free Artificial Tears & Cyclosporine',
        examples: 'Carboxymethylcellulose, Sodium Hyaluronate, Cyclosporine 0.05%',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Lubricate the corneal surface and reduce chronic ocular surface inflammation in dry eye disease.',
        doctorGuidance:
            'Choose preservative-free single-use vials if applying drops more than 4 times per day.',
      ),
      OrganMedicine(
        drugClass: 'AREDS2 Nutritional Formula (Moderate AMD)',
        examples: 'Lutein 10 mg, Zeaxanthin 2 mg, Vit C/E, Zinc, Copper',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Clinically proven in NEI trials to slow progression of intermediate dry macular degeneration.',
        doctorGuidance:
            'Confirm suitability with your ophthalmologist; beta-carotene versions should be avoided by smokers.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: '20-20-20 Focus Reset & Blink Drill',
        category: 'Visual/Sensory',
        durationSeconds: 60,
        frequency: 'Every 20 min of screen time',
        difficulty: 'Beginner',
        benefit:
            'Relaxes ciliary focusing muscles and restores tear-film coverage across the cornea.',
        steps: [
          'Look away from your screen toward an object at least 20 feet (6 meters) away.',
          'Hold soft distant gaze for 20 full seconds without squinting.',
          'Perform 10 slow, complete blinks to spread fresh meibomian oils across the eye.',
          'Finish by relaxing shoulders and jaw before returning to near focus.',
        ],
      ),
      OrganExercise(
        name: 'Near-Far Accommodation Shift',
        category: 'Visual/Sensory',
        durationSeconds: 90,
        frequency: 'Twice daily',
        difficulty: 'Beginner',
        benefit:
            'Maintains flexible eye-muscle focus coordination and reduces digital eye strain.',
        steps: [
          'Hold your thumb 10 inches (25 cm) in front of your nose.',
          'Focus sharply on your thumbnail for 5 seconds.',
          'Shift gaze smoothly to a distant landmark across the room for 5 seconds.',
          'Alternate gently for 8 cycles, then rest closed eyes for 15 seconds.',
        ],
      ),
    ],
    imageCaption: 'Cross-sectional anatomy of the human eye showing cornea, lens, retina, and optic nerve.',
  ),

  // 4. EARS
  OrganInfo(
    id: 'ears',
    name: 'Ears',
    subtitle: 'Hearing & vestibular balance system',
    latinName: 'Auris',
    system: BodySystem.sensory,
    region: BodyRegion.headNeck,
    visibility: OrganVisibility.both,
    mapX: 0.568,
    mapY: 0.092,
    location: 'Temporal bones on both sides of the skull',
    avgMetrics: 'Outer, middle & inner ear • ~15,000 cochlear hair cells',
    summary:
        'The ear translates sound pressure waves through the eardrum and three tiny ossicles into fluid waves inside the cochlea, while the semicircular canals sense head rotation and gravity for balance.',
    keyFunctions: [
      'Sound amplification and frequency decoding from 20 Hz to 20,000 Hz',
      'Equilibrium, posture control, and gaze stabilization via the vestibular labyrinth',
      'Middle-ear pressure equalization through the Eustachian tube',
    ],
    maleNote:
        'Men experience higher rates of noise-induced high-frequency hearing loss from occupational machinery, power tools, and loud audio; wearing NRR-rated ear protection preserves irreversible hair cells.',
    femaleNote:
        'Benign paroxysmal positional vertigo (BPPV) and autoimmune inner-ear disorders occur more frequently in women, especially after age 50; prompt ENT evaluation and canalith maneuvers bring fast relief.',
    healthyHabits: [
      'Follow the 60/60 headphone rule: max 60% volume for no more than 60 minutes at a stretch',
      'Never insert cotton swabs deep into the ear canal (causes wax impaction or eardrum tears)',
      'Dry outer ears gently after swimming to prevent swimmer’s ear infections',
    ],
    diseases: [
      OrganDisease(
        name: 'Otitis Media & Otitis Externa (Ear Infections)',
        severity: 'Common',
        summary:
            'Bacterial or viral inflammation of the middle ear behind the eardrum or outer ear canal.',
        symptoms: [
          'Throbbing earache and feeling of fullness',
          'Muffled hearing or fluid drainage',
          'Fever or tenderness when tugging the outer ear',
        ],
        redFlags:
            'Swelling/redness behind the ear (mastoiditis), severe dizziness, facial weakness, or high fever warrants urgent care.',
        prevention:
            'Keep canals dry after swimming, manage nasal allergies, and avoid smoke exposure.',
      ),
      OrganDisease(
        name: 'Sensorineural Hearing Loss & Tinnitus',
        severity: 'Chronic',
        summary:
            'Damage to cochlear hair cells or auditory nerve leading to reduced hearing or persistent ringing.',
        symptoms: [
          'Difficulty understanding speech in noisy rooms',
          'Ringing, buzzing, or hissing sound (tinnitus)',
          'Frequently increasing TV or phone volume',
        ],
        redFlags:
            'Sudden one-sided hearing loss over <72 hours is an ENT emergency — early steroids can save hearing.',
        prevention:
            'Use earplugs at concerts/machinery (>85 dB) and control cardiovascular risk factors.',
      ),
      OrganDisease(
        name: 'Vertigo (BPPV & Ménière’s Disease)',
        severity: 'Common',
        summary:
            'Inner-ear vestibular disturbance causing spinning sensations when turning the head or fluid pressure surges.',
        symptoms: [
          'Brief intense room-spinning when rolling over in bed',
          'Nausea and unsteady balance',
          'Ear fullness or fluctuating hearing (Ménière’s)',
        ],
        redFlags:
            'Vertigo paired with double vision, slurred speech, limb weakness, or inability to walk may be a brainstem stroke — call emergency services.',
        prevention:
            'Stay hydrated, maintain adequate Vitamin D, and limit high-sodium spikes if prone to Ménière’s.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Bananas',
        imageKey: 'banana',
        keyNutrients: 'Potassium, Magnesium, Vitamin B6',
        benefit:
            'Potassium regulates inner-ear endolymph fluid critical for converting sound waves into nerve impulses.',
        servingTip: '1 medium banana daily with breakfast or post-workout.',
      ),
      OrganFruit(
        name: 'Oranges',
        imageKey: 'orange',
        keyNutrients: 'Folate, Vitamin C, Potassium',
        benefit:
            'Folate supports cochlear microcirculation and antioxidant Vitamin C protects inner-ear hair cells.',
        servingTip: '1 whole orange or freshly segmented citrus salad.',
      ),
      OrganFruit(
        name: 'Avocado',
        imageKey: 'avocado',
        keyNutrients: 'Magnesium, Folate, Vitamin E',
        benefit:
            'Magnesium helps shield cochlear hair cells from noise-induced oxidative free radicals.',
        servingTip: '1/2 avocado added to salads, bowls, or smoothies.',
      ),
    ],
    nutritionTips: [
      'Prioritize magnesium, potassium, zinc, and folate to support delicate inner-ear microcirculation',
      'Limit excessive sodium intake if you experience inner-ear fullness or Ménière’s symptoms',
    ],
    avoidList: [
      'Unprotected exposure to sounds above 85 decibels',
      'Ototoxic excess aspirin/NSAID overuse without doctor guidance',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Antibiotic / Corticosteroid Ear Drops',
        examples: 'Ciprofloxacin-Dexamethasone, Ofloxacin otic drops',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Treat bacterial swimmer’s ear (otitis externa) and reduce painful ear-canal swelling.',
        doctorGuidance:
            'Have a doctor inspect the eardrum first before putting drops into a draining or painful ear.',
      ),
      OrganMedicine(
        drugClass: 'Oral Antibiotics (Acute Bacterial Otitis Media)',
        examples: 'Amoxicillin, Amoxicillin-Clavulanate',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Clear confirmed bacterial middle-ear infections when watchful waiting is not appropriate.',
        doctorGuidance:
            'Complete the prescribed course; many mild viral earaches resolve without antibiotics.',
      ),
      OrganMedicine(
        drugClass: 'Vestibular Suppressants & Cerumen Softeners',
        examples: 'Meclizine (short-term vertigo), Carbamide Peroxide drops (wax)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Ease acute spinning nausea briefly or soften impacted earwax safely.',
        doctorGuidance:
            'Do not use wax drops if you have ear tubes or a perforated eardrum; physical repositioning (Epley maneuver) is preferred over prolonged sedatives for BPPV.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Gaze Stabilization (VOR x1)',
        category: 'Balance',
        durationSeconds: 120,
        frequency: 'Once daily',
        difficulty: 'Beginner',
        benefit:
            'Strengthens the vestibulo-ocular reflex connecting inner-ear balance canals with eye tracking.',
        steps: [
          'Sit comfortably and hold a single letter card at eye level, arm’s length away.',
          'Keep eyes locked sharply on the letter while turning your head gently left and right.',
          'Maintain crisp focus for 30 seconds at a comfortable speed.',
          'Rest 15 seconds, then repeat nodding gently up and down.',
        ],
      ),
      OrganExercise(
        name: 'Tandem Heel-to-Toe Balance Walk',
        category: 'Balance',
        durationSeconds: 150,
        frequency: '4–5 days/week',
        difficulty: 'Beginner',
        benefit:
            'Calibrates inner-ear semicircular canals and proprioceptive ankle stability.',
        steps: [
          'Stand beside a hallway wall or kitchen counter for light fingertip support.',
          'Place the heel of your front foot directly in front of the toes of your back foot.',
          'Walk 10 slow, controlled steps looking straight ahead (not down at feet).',
          'Turn carefully and walk back for 3 steady rounds.',
        ],
      ),
    ],
    imageCaption: 'Detailed anatomy of the outer, middle, and inner ear including cochlea and semicircular canals.',
  ),

  // 5. NOSE & SINUSES
  OrganInfo(
    id: 'nose_sinuses',
    name: 'Nose & Sinuses',
    subtitle: 'Air filtration, olfaction & paranasal cavities',
    latinName: 'Nasus et Sinus paranasales',
    system: BodySystem.sensory,
    region: BodyRegion.headNeck,
    visibility: OrganVisibility.both,
    mapX: 0.50,
    mapY: 0.112,
    location: 'Central face and surrounding frontal, maxillary, ethmoid & sphenoid skull cavities',
    avgMetrics: '4 pairs of air-filled sinuses • ~400 olfactory receptor types',
    summary:
        'The nasal cavity warms, humidifies, and filters inhaled air through mucus and microscopic cilia while housing the olfactory epithelium for smell and nitric oxide production that boosts lung oxygenation.',
    keyFunctions: [
      'Filtration of dust, allergens, and microbes via mucociliary clearance',
      'Warming and humidifying inhaled air before it reaches the lungs',
      'Sense of smell (olfaction) which drives ~80% of perceived food flavor',
      'Sinus production of antimicrobial nitric oxide and voice resonance',
    ],
    maleNote:
        'Deviated nasal septum from sports injuries and obstructive sleep apnea are more common in men; nasal breathing rehabilitation and structural ENT review significantly improve sleep quality.',
    femaleNote:
        'Hormonal fluctuations during pregnancy ("pregnancy rhinitis") can cause benign nasal congestion; drug-free isotonic saline rinses provide safe, effective relief.',
    healthyHabits: [
      'Breathe calmly through the nose at rest and during light exercise',
      'Use distilled or boiled-and-cooled water only for saline nasal irrigation',
      'Maintain indoor humidity around 40–50% to keep nasal mucosa hydrated',
    ],
    diseases: [
      OrganDisease(
        name: 'Allergic Rhinitis (Hay Fever)',
        severity: 'Common',
        summary:
            'IgE-mediated immune reaction to pollen, dust mites, or pet dander causing nasal inflammation.',
        symptoms: [
          'Sneezing fits and clear watery nasal discharge',
          'Itchy nose, roof of mouth, and eyes',
          'Nasal stuffiness and post-nasal drip',
        ],
        redFlags:
            'Wheezing, throat tightness, or lip swelling suggests anaphylaxis — seek emergency medical care immediately.',
        prevention:
            'HEPA filtration, shower after high-pollen outdoor exposure, and saline rinses.',
      ),
      OrganDisease(
        name: 'Acute & Chronic Sinusitis',
        severity: 'Common',
        summary:
            'Inflammation and blocked drainage of the paranasal sinuses causing facial pressure.',
        symptoms: [
          'Cheek, forehead, or bridge-of-nose pressure worse when bending forward',
          'Thick nasal discharge and reduced smell',
          'Fatigue or upper-tooth ache',
        ],
        redFlags:
            'Swelling around an eye, double vision, severe headache, or high fever requires emergency evaluation.',
        prevention:
            'Treat allergies early, stay hydrated, avoid cigarette smoke, and use steam/saline.',
      ),
      OrganDisease(
        name: 'Nasal Polyps & Anosmia (Smell Loss)',
        severity: 'Chronic',
        summary:
            'Soft, non-cancerous inflammatory growths obstructing sinus airflow and olfactory detection.',
        symptoms: [
          'Persistent nasal blockage and mouth breathing',
          'Diminished or absent sense of smell',
          'Frequent sinus infections or snoring',
        ],
        redFlags:
            'One-sided persistent bleeding or unilateral nasal mass should be evaluated promptly by an ENT specialist.',
        prevention:
            'Consistent anti-inflammatory nasal management and smell-retraining exercises after viral illness.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Pineapple',
        imageKey: 'pineapple',
        keyNutrients: 'Bromelain, Vitamin C, Manganese',
        benefit:
            'Bromelain helps thin thick nasal mucus and ease paranasal sinus tissue swelling.',
        servingTip: '1 cup fresh pineapple chunks or blended into a smoothie.',
      ),
      OrganFruit(
        name: 'Kiwi',
        imageKey: 'kiwi',
        keyNutrients: 'Vitamin C, Vitamin E, Polyphenols',
        benefit:
            'Concentrated Vitamin C supports mucosal barrier immunity and helps temper histamine release.',
        servingTip: '1–2 ripe kiwis daily with breakfast.',
      ),
      OrganFruit(
        name: 'Apples',
        imageKey: 'apple',
        keyNutrients: 'Quercetin (in peel), Vitamin C, Pectin',
        benefit:
            'Quercetin acts as a natural mast-cell stabilizer that helps calm seasonal nasal allergy symptoms.',
        servingTip: '1 crisp unpeeled apple daily (wash thoroughly).',
      ),
    ],
    nutritionTips: [
      'Drink warm fluids (herbal tea, clear broth) to thin mucociliary secretions',
      'Include quercetin-rich fruits (apples, berries, grapes) and vitamin C daily',
    ],
    avoidList: [
      'Cigarette smoke, vaping aerosols, and harsh chemical fragrances',
      'Overusing topical decongestant sprays (oxymetazoline) past 3 days (causes rebound congestion)',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Intranasal Corticosteroid Sprays',
        examples: 'Fluticasone, Mometasone, Budesonide nasal spray',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'First-line doctor-recommended treatment to shrink mucosal swelling in allergic rhinitis and sinusitis.',
        doctorGuidance:
            'Aim nozzle slightly outward away from the central nasal septum to avoid nosebleeds; takes 1–2 weeks for full effect.',
      ),
      OrganMedicine(
        drugClass: 'Second-Generation Non-Drowsy Antihistamines',
        examples: 'Cetirizine, Loratadine, Fexofenadine, Azelastine spray',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Block H1 histamine receptors to relieve sneezing, itching, and watery discharge without sedation.',
        doctorGuidance:
            'Preferred over first-generation diphenhydramine for daytime safety and cognition.',
      ),
      OrganMedicine(
        drugClass: 'Isotonic Saline Irrigation & Targeted Antibiotics',
        examples: '0.9% Sterile Saline Rinse; Amoxicillin-Clavulanate (bacterial sinusitis)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Saline flushes allergens mechanically; antibiotics are reserved strictly for persistent (>10 days) bacterial sinusitis.',
        doctorGuidance:
            'Never use tap water for sinus rinses — always use distilled, sterile, or previously boiled water.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Alternate Nostril Breathing (Nadi Shodhana)',
        category: 'Breathing',
        durationSeconds: 180,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Promotes balanced nasal airflow, raises sinus nitric oxide, and calms autonomic congestion.',
        steps: [
          'Sit tall with relaxed jaw and shoulders.',
          'Gently close right nostril with right thumb and inhale slowly through left nostril for 4 seconds.',
          'Close left nostril with ring finger, release thumb, and exhale smoothly through right nostril for 4 seconds.',
          'Inhale right, switch, and exhale left; repeat calmly for 6–8 cycles.',
        ],
      ),
      OrganExercise(
        name: 'Humming Sinus Resonance (Bhramari)',
        category: 'Breathing',
        durationSeconds: 120,
        frequency: 'Twice daily',
        difficulty: 'Beginner',
        benefit:
            'Acoustic vibration increases sinus nitric oxide release and promotes natural sinus ventilation.',
        steps: [
          'Inhale quietly through the nose for 4 seconds.',
          'Keep lips softly closed and exhale with a steady, low "mmm" hum for 6–8 seconds.',
          'Feel gentle vibration across the cheekbones and nasal bridge.',
          'Perform 8 calm rounds without straining.',
        ],
      ),
    ],
    imageCaption: 'Sagittal anatomy of the nasal cavity, turbinates, and paranasal sinus drainage.',
  ),

  // 6. TONGUE & ORAL CAVITY
  OrganInfo(
    id: 'tongue_oral',
    name: 'Tongue & Oral Cavity',
    subtitle: 'Taste, speech articulation & early digestion',
    latinName: 'Lingua et Cavitas oris',
    system: BodySystem.digestive,
    region: BodyRegion.headNeck,
    visibility: OrganVisibility.both,
    mapX: 0.455,
    mapY: 0.132,
    location: 'Floor of the oral cavity between teeth and pharynx',
    avgMetrics: '8 interwoven muscles • 2,000–8,000 taste buds',
    summary:
        'A remarkably agile muscular organ studded with taste papillae and bathed by salivary glands, the tongue shapes speech, detects sweet/sour/salty/bitter/umami flavors, and forms swallowed food boluses.',
    keyFunctions: [
      'Chemical taste perception guiding nutrition and toxin avoidance',
      'Articulation of speech consonants and vowels',
      'Chewing guidance, saliva mixing (amylase digestion), and swallowing reflex',
      'Oral microbiome balance and mucosal immune defense',
    ],
    maleNote:
        'Oropharyngeal and tongue cancers occur significantly more often in men, linked to tobacco, alcohol, and HPV; HPV vaccination and routine dental oral-cancer screenings are highly protective.',
    femaleNote:
        'Iron, folate, or B12 deficiency can cause smooth, tender tongue inflammation (glossitis), and hormonal shifts can increase gum sensitivity; consistent oral hygiene and micronutrient checks help.',
    healthyHabits: [
      'Brush twice daily with fluoride toothpaste, floss daily, and gently clean the tongue',
      'Schedule preventive dental cleanings and oral mucosal checks every 6 months',
      'Stay hydrated so saliva continuously washes acids and bacteria away',
    ],
    diseases: [
      OrganDisease(
        name: 'Oral Thrush (Candidiasis) & Aphthous Ulcers',
        severity: 'Common',
        summary:
            'Fungal overgrowth producing creamy white patches or recurrent painful canker sores.',
        symptoms: [
          'White cottage-cheese-like coating that wipes off leaving redness (thrush)',
          'Small round painful white/yellow sores inside lips or tongue (canker sores)',
          'Altered taste or cotton-mouth sensation',
        ],
        redFlags:
            'Any non-healing tongue/mouth ulcer, red/white patch, or lump lasting over 2 weeks requires prompt dental or ENT biopsy evaluation.',
        prevention:
            'Rinse mouth after using steroid inhalers, manage blood sugar, and avoid SLS toothpaste if prone to canker sores.',
      ),
      OrganDisease(
        name: 'Glossitis & Burning Mouth Syndrome',
        severity: 'Common',
        summary:
            'Inflamed, swollen, or painful tongue often linked to B12/iron/folate deficiency or dry mouth.',
        symptoms: [
          'Smooth, glossy, beefy-red tongue surface',
          'Scalding or tingling sensation on tongue tip',
          'Sensitivity to spicy or acidic foods',
        ],
        redFlags:
            'Rapid tongue swelling interfering with breathing or swallowing is a life-threatening allergic/angioedema emergency.',
        prevention:
            'Screen for B12, iron, zinc, and folate deficiencies; review medications causing dry mouth.',
      ),
      OrganDisease(
        name: 'Periodontitis & Dry Mouth (Xerostomia)',
        severity: 'Chronic',
        summary:
            'Gum-supporting tissue inflammation or reduced saliva accelerating decay and systemic inflammation.',
        symptoms: [
          'Bleeding gums when brushing or flossing',
          'Persistent bad breath (halitosis)',
          'Sticky dry mouth and difficulty swallowing dry foods',
        ],
        redFlags:
            'Spreading facial swelling, fever, or jaw-opening difficulty indicates a deep dental abscess needing urgent care.',
        prevention:
            'Daily interdental cleaning, sugar-free xylitol gum, and regular dental care.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Strawberries',
        imageKey: 'strawberry',
        keyNutrients: 'Vitamin C, Folate, Ellagic Acid',
        benefit:
            'Vitamin C strengthens gum collagen and mucosal healing, while polyphenols support oral tissue health.',
        servingTip: '1 cup fresh strawberries; rinse mouth with water afterward to protect enamel.',
      ),
      OrganFruit(
        name: 'Apples',
        imageKey: 'apple',
        keyNutrients: 'Crunchy Fiber, Polyphenols, Water',
        benefit:
            'Crisp chewing stimulates protective saliva flow that buffers oral acids naturally.',
        servingTip: 'Enjoy sliced crisp apple after meals as a natural palate cleanser.',
      ),
      OrganFruit(
        name: 'Guava',
        imageKey: 'guava',
        keyNutrients: 'High Vitamin C (4x orange), Folate, Potassium',
        benefit:
            'Exceptional Vitamin C density helps prevent bleeding gums and supports rapid oral mucosal repair.',
        servingTip: '1/2 fresh ripe guava sliced as a nutrient-dense snack.',
      ),
    ],
    nutritionTips: [
      'Ensure adequate Vitamin B12, iron, zinc, and Vitamin C to keep taste buds and gums resilient',
      'Sip plain water after acidic fruits to protect tooth enamel',
    ],
    avoidList: [
      'Tobacco, betel nut/gutka, and heavy alcohol (major oral cancer drivers)',
      'Frequent sipping of sugary sodas or sucking acidic candies',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Topical Antifungals (Oral Thrush)',
        examples: 'Nystatin oral suspension, Clotrimazole troches, Fluconazole',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Eliminate Candida fungal overgrowth on the tongue and oral mucosa.',
        doctorGuidance:
            'Swish thoroughly for 1–2 minutes before swallowing as directed; disinfect dentures nightly.',
      ),
      OrganMedicine(
        drugClass: 'Topical Oral Corticosteroids & Antiseptic Rinses',
        examples: 'Triamcinolone dental paste, Chlorhexidine 0.12% rinse',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Reduce painful inflammation in severe aphthous ulcers or acute periodontal disease.',
        doctorGuidance:
            'Use chlorhexidine only for short doctor-prescribed periods to prevent temporary tooth staining.',
      ),
      OrganMedicine(
        drugClass: 'Saliva Substitutes & Oral Soothers',
        examples: 'Carboxymethylcellulose oral gel, Xylitol lozenges, Benzocaine (short-term)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Relieve chronic dry mouth discomfort and temporarily numb painful mouth sores.',
        doctorGuidance:
            'Avoid benzocaine in children under 2; consult a dentist if dry mouth persists.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Oropharyngeal Tongue Tone Drill',
        category: 'Mobility',
        durationSeconds: 120,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Strengthens tongue and soft-palate muscles to support clearer speech, swallowing, and reduced snoring.',
        steps: [
          'Press the entire flat surface of your tongue firmly up against the roof of your mouth.',
          'Hold steady suction for 5 seconds, then release with a crisp click.',
          'Slide the tip of your tongue gently backward along the palate 10 times.',
          'Finish by pushing the tongue tip against the back of lower front teeth while flattening the back of the tongue.',
        ],
      ),
      OrganExercise(
        name: 'Jaw & Articulation Release',
        category: 'Mobility',
        durationSeconds: 90,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Relieves temporomandibular (TMJ) tightness and improves vocal clarity.',
        steps: [
          'Rest tongue tip lightly on the ridge behind upper front teeth.',
          'Slowly open and close the jaw vertically without letting the tongue detach (8 reps).',
          'Exaggerate clear vowel sounds ("A-E-I-O-U") smoothly for 30 seconds.',
        ],
      ),
    ],
    imageCaption: 'Anatomy of the oral cavity, tongue papillae, palate, and salivary structures.',
  ),

  // 7. LARYNX (VOICE BOX)
  OrganInfo(
    id: 'larynx',
    name: 'Larynx (Voice Box)',
    subtitle: 'Vocal cords & airway protector',
    latinName: 'Larynx',
    system: BodySystem.respiratory,
    region: BodyRegion.headNeck,
    visibility: OrganVisibility.both,
    mapX: 0.50,
    mapY: 0.165,
    location: 'Anterior neck between pharynx and trachea (C3–C6)',
    avgMetrics: '4–5 cm tall • 9 cartilage structures & 2 vocal folds',
    summary:
        'The larynx houses the vocal folds that vibrate to generate human speech while the leaf-shaped epiglottis seals the airway during swallowing to prevent food from entering the lungs.',
    keyFunctions: [
      'Voice pitch and volume production via vibrating vocal folds',
      'Airway protection during swallowing via the epiglottis reflex',
      'Regulation of airflow and cough reflex generation to clear irritants',
    ],
    maleNote:
        'During puberty testosterone lengthens and thickens male vocal folds (~17–25 mm) and enlarges the thyroid cartilage ("Adam’s apple"), creating deeper vocal pitch; smoking raises male laryngeal cancer risk sharply.',
    femaleNote:
        'Shorter, thinner vocal folds (~12.5–17.5 mm) vibrate at higher pitch and are slightly more susceptible to vocal fold nodules among teachers, singers, and heavy voice users.',
    healthyHabits: [
      'Hydrate continuously — vocal folds need thin surface mucus to vibrate without friction',
      'Avoid whispering (which strains vocal folds more than soft normal speech) and shouting',
      'Avoid late-night heavy meals within 3 hours of bedtime to prevent silent acid reflux irritation',
    ],
    diseases: [
      OrganDisease(
        name: 'Acute & Chronic Laryngitis',
        severity: 'Common',
        summary:
            'Swelling of the vocal folds from viral infections, voice overuse, or acid reflux.',
        symptoms: [
          'Hoarse, raspy, or weak voice',
          'Tickling throat soreness and frequent throat clearing',
          'Temporary voice loss',
        ],
        redFlags:
            'Hoarseness persisting longer than 2–3 weeks (especially in smokers), noisy breathing (stridor), or coughing blood requires ENT laryngoscopy.',
        prevention:
            'Rest voice during colds, hydrate, use steam inhalation, and manage GERD/LPR.',
      ),
      OrganDisease(
        name: 'Vocal Fold Nodules & Polyps',
        severity: 'Common',
        summary:
            'Benign callus-like thickenings on vocal folds caused by repetitive high-impact vocal strain.',
        symptoms: [
          'Breathy, rough voice quality and vocal fatigue',
          'Difficulty hitting high notes or projecting voice',
          'Neck muscle tension while speaking',
        ],
        redFlags:
            'Difficulty swallowing or breathing alongside persistent hoarseness warrants prompt specialist exam.',
        prevention:
            'Warm up voice before speaking/singing, use microphone amplification, and take vocal rest breaks.',
      ),
      OrganDisease(
        name: 'Laryngopharyngeal Reflux (Silent Reflux)',
        severity: 'Chronic',
        summary:
            'Stomach acid and pepsin reaching the delicate laryngeal lining without classic heartburn.',
        symptoms: [
          'Chronic throat clearing and lump-in-throat sensation (globus)',
          'Morning hoarseness and dry chronic cough',
          'Bitter taste on waking',
        ],
        redFlags:
            'Food sticking while swallowing or unintentional weight loss requires urgent GI/ENT workup.',
        prevention:
            'Elevate head of bed, avoid late meals, limit caffeine/alcohol/spicy triggers.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Pears',
        imageKey: 'pear',
        keyNutrients: 'High Water, Soluble Fiber, Vitamin C',
        benefit:
            'Gentle, low-acid hydrating fruit that soothes dry throat mucosa without aggravating reflux.',
        servingTip: '1 ripe fresh or lightly poached pear daily.',
      ),
      OrganFruit(
        name: 'Watermelon',
        imageKey: 'watermelon',
        keyNutrients: '92% Water, Lycopene, Electrolytes',
        benefit:
            'Deep systemic hydration keeps vocal fold mucosa supple and lowers phonation threshold pressure.',
        servingTip: '1–2 cups chilled cubes on active speaking days.',
      ),
      OrganFruit(
        name: 'Ginger',
        imageKey: 'ginger',
        keyNutrients: 'Gingerols, Shogaols, Antioxidants',
        benefit:
            'Warm ginger infusion eases mild upper-airway irritation and supports anti-inflammatory throat comfort.',
        servingTip: 'Steep 3–4 thin slices of fresh ginger in warm (not scalding) water.',
      ),
    ],
    nutritionTips: [
      'Aim for steady room-temperature water throughout the day rather than gulping once',
      'Choose low-acid hydrating fruits (pears, melons, bananas) if prone to silent reflux',
    ],
    avoidList: [
      'Smoking, secondhand smoke, and drying menthol cough-drop overuse',
      'Habitual hard throat clearing (try a gentle sip of water or silent swallow instead)',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Proton Pump Inhibitors / Alginate Barriers (Reflux Laryngitis)',
        examples: 'Omeprazole, Famotidine, Sodium Alginate suspension',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Protect delicate vocal fold tissue from stomach acid and pepsin reflux.',
        doctorGuidance:
            'Use under clinician guidance for confirmed LPR/GERD; lifestyle timing of evening meals is equally crucial.',
      ),
      OrganMedicine(
        drugClass: 'Short-Course Oral Corticosteroids (Severe Vocal Edema)',
        examples: 'Prednisone, Methylprednisolone (doctor-directed)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Rapidly shrink acute severe laryngeal swelling or croup/allergic airway edema.',
        doctorGuidance:
            'Strictly prescribed after ENT/physician evaluation; never use steroids to "push through" vocal strain.',
      ),
      OrganMedicine(
        drugClass: 'Demulcent Glycerin Lozenges & Steam Hydration',
        examples: 'Glycerin-pectin pastilles, Warm isotonic saline nebulization',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Coat and humidify dry laryngeal tissues safely without numbing vocal feedback.',
        doctorGuidance:
            'Avoid numbing anesthetic throat sprays before speaking, as masking pain can worsen vocal fold injury.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Straw Phonation (Semi-Occluded Vocal Warmup)',
        category: 'Breathing',
        durationSeconds: 120,
        frequency: 'Daily before heavy speaking',
        difficulty: 'Beginner',
        benefit:
            'Creates gentle back-pressure that massages vocal folds and lowers vocal impact collision.',
        steps: [
          'Place a standard drinking straw between relaxed lips.',
          'Inhale gently through your nose, then hum smoothly through the straw.',
          'Glide pitch slowly up and down like a gentle siren for 60 seconds.',
          'Remove the straw and notice how effortless and resonant your speaking voice feels.',
        ],
      ),
      OrganExercise(
        name: 'Gentle Lip Trills',
        category: 'Breathing',
        durationSeconds: 90,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Balances breath support with relaxed laryngeal muscles to prevent hoarseness.',
        steps: [
          'Relax cheeks and jaw, gently bringing lips together.',
          'Exhale steady air so lips vibrate in a soft "brrr" flutter.',
          'Add an easy hum on a comfortable pitch, gliding up and down softly for 6 breaths.',
        ],
      ),
    ],
    imageCaption: 'Upper respiratory anatomy highlighting the larynx, epiglottis, and vocal fold region.',
  ),

  // 8. TRACHEA & BRONCHI
  OrganInfo(
    id: 'trachea_bronchi',
    name: 'Trachea & Bronchi',
    subtitle: 'Cartilage windpipe & branching airways',
    latinName: 'Trachea et Bronchi',
    system: BodySystem.respiratory,
    region: BodyRegion.chest,
    visibility: OrganVisibility.both,
    mapX: 0.50,
    mapY: 0.245,
    location: 'Midline neck descending into upper chest behind the sternum',
    avgMetrics: '10–12 cm windpipe • 16–20 C-shaped cartilage rings',
    summary:
        'The trachea and its branching bronchial tree conduct oxygen-rich air smoothly into the lungs while C-shaped cartilage prevents collapse and ciliated mucus sweeps inhaled particles upward.',
    keyFunctions: [
      'Unobstructed air conduction from larynx to both lungs',
      'Mucociliary escalator sweeping dust, pollen, and microbes away from alveoli',
      'Bronchial smooth-muscle tone regulating airflow resistance',
    ],
    maleNote:
        'Larger airway caliber in adult men provides higher peak expiratory flow, though higher historical smoking and industrial dust exposure elevate chronic bronchitis risk.',
    femaleNote:
        'Smaller relative airway cross-sectional area means airway inflammation (asthma or smoke exposure) can cause earlier wheezing and cough sensitivity; clean indoor air and asthma control are vital.',
    healthyHabits: [
      'Avoid tobacco smoke, biomass smoke, and dusty environments without N95 protection',
      'Stay up to date on influenza, pneumococcal, and RSV vaccinations as advised by your doctor',
      'Hydrate well so airway mucus stays thin and easy for cilia to clear',
    ],
    diseases: [
      OrganDisease(
        name: 'Acute & Chronic Bronchitis',
        severity: 'Common',
        summary:
            'Inflammation of bronchial tubes leading to persistent cough and excess mucus production.',
        symptoms: [
          'Productive cough with clear, yellow, or green sputum',
          'Chest tightness or mild wheezing',
          'Fatigue and shortness of breath on exertion',
        ],
        redFlags:
            'High fever, coughing up blood, bluish lips, or shortness of breath at rest requires immediate medical attention.',
        prevention:
            'Quit smoking, wash hands frequently, and limit air-pollution exposure.',
      ),
      OrganDisease(
        name: 'Bronchial Asthma',
        severity: 'Chronic',
        summary:
            'Reversible hyper-responsiveness and narrowing of bronchial airways triggered by allergens, exercise, or viruses.',
        symptoms: [
          'Expiratory wheezing and chest tightness',
          'Nighttime or early-morning coughing fits',
          'Shortness of breath during triggers',
        ],
        redFlags:
            'Inability to speak full sentences, rapid breathing, or rescue inhaler failing to relieve tightness is a medical emergency.',
        prevention:
            'Identify triggers, use prescribed daily controller inhaler consistently, and follow an Asthma Action Plan.',
      ),
      OrganDisease(
        name: 'Bronchiectasis',
        severity: 'Chronic',
        summary:
            'Permanent widening and weakening of bronchial walls causing chronic mucus pooling and recurrent infections.',
        symptoms: [
          'Daily productive cough with large amounts of phlegm',
          'Recurrent chest infections',
          'Shortness of breath and fatigue',
        ],
        redFlags:
            'Significant coughing of blood (hemoptysis) or acute breathing distress needs urgent care.',
        prevention:
            'Daily airway-clearance breathing exercises, vaccinations, and early treatment of chest infections.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Apples',
        imageKey: 'apple',
        keyNutrients: 'Quercetin, Vitamin C, Catechins',
        benefit:
            'Epidemiological studies associate regular apple intake with lower asthma incidence and slower airway decline.',
        servingTip: '1 whole apple daily with skin on.',
      ),
      OrganFruit(
        name: 'Elderberries',
        imageKey: 'elderberry',
        keyNutrients: 'Anthocyanins, Vitamin C, Flavonols',
        benefit:
            'Concentrated polyphenol antioxidants support seasonal upper- and lower-airway immune defense.',
        servingTip: 'Use only cooked/standardized preparations (never raw unripe berries).',
      ),
      OrganFruit(
        name: 'Grapes',
        imageKey: 'grape',
        keyNutrients: 'Resveratrol, Proanthocyanidins, Water',
        benefit:
            'Resveratrol helps modulate airway smooth-muscle inflammation and oxidative stress.',
        servingTip: '1 cup fresh red or dark purple grapes as a hydrating snack.',
      ),
    ],
    nutritionTips: [
      'Eat colorful antioxidant fruits and vitamin D sources to strengthen bronchial epithelial immunity',
      'Warm herbal teas and broths help loosen stubborn bronchial secretions',
    ],
    avoidList: [
      'Cigarettes, e-cigarettes/vapes, and indoor chemical aerosol sprays',
      'Outdoor heavy exercise during severe AQI air-pollution alerts',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Inhaled Corticosteroids & Bronchodilators (Asthma/COPD)',
        examples: 'Budesonide-Formoterol, Fluticasone, Albuterol (Salbutamol)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Calm chronic bronchial wall inflammation and relax tightened airway smooth muscle.',
        doctorGuidance:
            'Use proper spacer technique and rinse mouth with water after every inhaled corticosteroid dose.',
      ),
      OrganMedicine(
        drugClass: 'Leukotriene Modifiers',
        examples: 'Montelukast',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Block inflammatory leukotriene signals in allergic or exercise-induced bronchospasm.',
        doctorGuidance:
            'Discuss benefit-risk profile and report any mood or sleep changes promptly to your physician.',
      ),
      OrganMedicine(
        drugClass: 'Expectorants & Mucolytics',
        examples: 'Guaifenesin, N-Acetylcysteine (doctor-guided)',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Thin tenacious bronchial mucus so natural coughing clears airways more easily.',
        doctorGuidance:
            'Pair with plenty of water; avoid cough suppressants if you need to clear productive mucus.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Active Cycle Airway Clearance (Huff Cough)',
        category: 'Breathing',
        durationSeconds: 180,
        frequency: 'Daily when congested',
        difficulty: 'Beginner',
        benefit:
            'Mobilizes mucus gently from smaller bronchi up the trachea without harsh throat trauma.',
        steps: [
          'Take 4 relaxed, slow breaths focusing on a soft abdomen.',
          'Take 3 deeper breaths in through the nose, holding 2 seconds at the top.',
          'Inhale mid-volume, open mouth into an "O", and exhale briskly as if fogging a mirror ("huff").',
          'Return to gentle relaxed breathing for 30 seconds before repeating.',
        ],
      ),
      OrganExercise(
        name: 'Thoracic Open-Book Expansion',
        category: 'Mobility',
        durationSeconds: 150,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Opens rib cage mechanics so upper and lower bronchi ventilate evenly.',
        steps: [
          'Sit or stand tall with fingers interlaced lightly behind your head.',
          'Inhale deeply through your nose while opening elbows wide and lifting chest.',
          'Exhale slowly through pursed lips while gently bringing elbows forward.',
          'Complete 10 slow, unhurried breaths.',
        ],
      ),
    ],
    imageCaption: 'Trachea cartilage rings bifurcating into primary and secondary bronchi.',
  ),

  // 9. LUNGS
  OrganInfo(
    id: 'lungs',
    name: 'Lungs',
    subtitle: 'Spongy gas-exchange organs powering every cell',
    latinName: 'Pulmones',
    system: BodySystem.respiratory,
    region: BodyRegion.chest,
    visibility: OrganVisibility.both,
    mapX: 0.37,
    mapY: 0.285,
    location: 'Left and right pleural cavities of the rib cage',
    avgMetrics: '~1,000–1,200 g total • ~300–500 million alveoli',
    summary:
        'The paired spongy lungs (3 lobes on the right, 2 on the left to accommodate the heart) deliver oxygen from inhaled air into the bloodstream and expel carbon dioxide ~20,000 times daily.',
    keyFunctions: [
      'Alveolar gas exchange transferring oxygen into hemoglobin and clearing CO₂',
      'Blood pH (acid-base) regulation via breathing rate adjustments',
      'Filtration of micro-clots and conversion of angiotensin I to II (ACE)',
    ],
    maleNote:
        'Men typically have ~20–25% larger total lung capacity (5.5–6.5 L), but smoking and occupational dust/asbestos exposures remain leading preventable causes of COPD and lung cancer.',
    femaleNote:
        'Women have slightly smaller lung volumes and develop COPD/lung injury at lower lifetime smoke exposure; even non-smoking women benefit from home radon testing and clean kitchen ventilation.',
    healthyHabits: [
      'Zero tobacco or vaping — lungs begin clearing tar and healing cilia within weeks of quitting',
      'Check indoor radon and use kitchen range hoods when cooking at high heat',
      'Build cardiorespiratory endurance through regular aerobic exercise',
    ],
    diseases: [
      OrganDisease(
        name: 'Pneumonia',
        severity: 'Urgent',
        summary:
            'Bacterial, viral, or fungal infection filling microscopic alveoli with fluid or pus.',
        symptoms: [
          'Fever, chills, and productive cough',
          'Sharp chest pain that worsens with deep breaths',
          'Shortness of breath and marked fatigue',
        ],
        redFlags:
            'Rapid breathing, confusion, oxygen saturation <92%, or bluish lips requires immediate hospital care.',
        prevention:
            'Pneumococcal, flu, and COVID vaccines, hand hygiene, and smoking cessation.',
      ),
      OrganDisease(
        name: 'COPD (Emphysema & Chronic Bronchitis)',
        severity: 'Chronic',
        summary:
            'Progressive airflow limitation caused by alveolar wall breakdown and chronic airway inflammation.',
        symptoms: [
          'Gradually worsening breathlessness with stairs or walking',
          'Chronic morning smoker’s cough with mucus',
          'Frequent chest flare-ups',
        ],
        redFlags:
            'Sudden worsening breathlessness, severe chest pain, or drowsiness warrants urgent emergency care.',
        prevention:
            'Smoking cessation, clean air, pulmonary rehabilitation, and early spirometry testing.',
      ),
      OrganDisease(
        name: 'Pulmonary Embolism (PE)',
        severity: 'Urgent',
        summary:
            'Blood clot (often traveling from a leg vein) blocking a pulmonary artery.',
        symptoms: [
          'Sudden unexplained shortness of breath',
          'Sharp stabbing chest pain on inhalation',
          'Rapid heart rate or lightheadedness',
        ],
        redFlags:
            'Any sudden breathlessness, fainting, or leg swelling with chest pain is a 911/emergency crisis.',
        prevention:
            'Walk and flex calves hourly on long flights/drives, hydrate, and follow post-surgery clot prevention.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Tomatoes',
        imageKey: 'tomato',
        keyNutrients: 'Lycopene, Vitamin C, Potassium',
        benefit:
            'Clinical lung-function cohorts link tomato and apple consumption with slower age-related lung function decline.',
        servingTip: '1 cup fresh cherry tomatoes or lightly cooked tomato sauce with olive oil.',
      ),
      OrganFruit(
        name: 'Blueberries',
        imageKey: 'blueberry',
        keyNutrients: 'Anthocyanins, Vitamin C, Polyphenols',
        benefit:
            'High anthocyanin intake is associated with preserved FEV₁ lung capacity and lower alveolar oxidative injury.',
        servingTip: '1/2–1 cup fresh or frozen blueberries daily.',
      ),
      OrganFruit(
        name: 'Pomegranate',
        imageKey: 'pomegranate',
        keyNutrients: 'Punicalagins, Ellagic Acid, Vitamin C',
        benefit:
            'Potent anti-inflammatory polyphenols support pulmonary vascular circulation and tissue defense.',
        servingTip: '1/2 cup fresh ruby arils tossed over salads or yogurt.',
      ),
    ],
    nutritionTips: [
      'Eat at least 2 servings of antioxidant-rich fruits (apples, berries, tomatoes) daily',
      'Maintain healthy Vitamin D levels to help lower respiratory infection severity',
    ],
    avoidList: [
      'Smoking, vaping, secondhand smoke, and unvented indoor fumes',
      'Processed cured meats high in nitrites (associated with worse COPD flare-ups)',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Long-Acting Bronchodilators (LAMA / LABA)',
        examples: 'Tiotropium, Umeclidinium, Salmeterol, Indacaterol',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Keep airways open for 12–24 hours in COPD and persistent asthma to reduce breathlessness.',
        doctorGuidance:
            'Designed for daily maintenance, not sudden rescue; review inhaler technique with your doctor or pharmacist.',
      ),
      OrganMedicine(
        drugClass: 'Targeted Antibiotics & Antivirals (Pneumonia)',
        examples: 'Amoxicillin, Doxycycline, Azithromycin, Oseltamivir (flu)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Eradicate confirmed bacterial or early influenza respiratory pathogens.',
        doctorGuidance:
            'Never take leftover antibiotics without diagnosis; viral pneumonia requires supportive or antiviral care.',
      ),
      OrganMedicine(
        drugClass: 'Anticoagulants (Pulmonary Embolism Treatment)',
        examples: 'Apixaban, Rivaroxaban, Enoxaparin',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Prevent new clot growth while the body dissolves dangerous pulmonary blood clots.',
        doctorGuidance:
            'Requires immediate medical supervision and strict adherence to dosing schedule.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Pursed-Lip Breathing',
        category: 'Breathing',
        durationSeconds: 180,
        frequency: 'Daily (or anytime winded)',
        difficulty: 'Beginner',
        benefit:
            'Keeps tiny airways gently pressurized on exhalation, emptying trapped stale air and improving oxygenation.',
        steps: [
          'Relax neck and shoulders while seated upright.',
          'Inhale quietly through your nose for 2 full seconds.',
          'Pucker your lips as if gently blowing a candle flame without extinguishing it.',
          'Exhale slowly and evenly for 4 seconds; repeat for 12–15 calming breaths.',
        ],
      ),
      OrganExercise(
        name: 'Zone-2 Cardiopulmonary Conditioning',
        category: 'Cardio',
        durationSeconds: 1200,
        frequency: '4–5 days/week',
        difficulty: 'Moderate',
        benefit:
            'Improves alveolar-capillary oxygen extraction and strengthens respiratory muscles.',
        steps: [
          'Warm up for 3 minutes with easy walking, cycling, or marching in place.',
          'Maintain steady moderate effort where breathing is deeper but you can speak in phrases.',
          'Keep shoulders down and avoid shallow upper-chest gasping.',
          'Cool down gradually over 3 minutes with slow deep nasal breaths.',
        ],
      ),
    ],
    imageCaption: 'Anterior illustration of the human lungs, lobes, and bronchial tree.',
  ),

  // 10. DIAPHRAGM
  OrganInfo(
    id: 'diaphragm',
    name: 'Diaphragm',
    subtitle: 'Dome-shaped primary muscle of respiration',
    latinName: 'Diaphragma thoracis',
    system: BodySystem.respiratory,
    region: BodyRegion.chest,
    visibility: OrganVisibility.both,
    mapX: 0.50,
    mapY: 0.345,
    location: 'Separating the thoracic (chest) and abdominal cavities',
    avgMetrics: '2–4 mm thick dome • Drives 70–80% of resting breath work',
    summary:
        'This thin, parachute-shaped sheet of skeletal muscle contracts downward on inhalation to draw air into the lungs, stabilizes core pressure, aids lymphatic return, and acts as an anti-reflux valve around the esophagus.',
    keyFunctions: [
      'Generates negative chest pressure to fill the lungs smoothly on each inhale',
      'Forms the upper roof of core intra-abdominal stability for spinal support',
      'Pinches around the lower esophagus to help prevent stomach acid reflux',
      'Stimulates vagus-nerve relaxation during slow abdominal exhalations',
    ],
    maleNote:
        'Excess visceral abdominal fat pushes upward against the diaphragm, restricting deep lung expansion and worsening snoring/reflux; waist reduction immediately improves breathing mechanics.',
    femaleNote:
        'During late pregnancy the growing uterus elevates the diaphragm by up to 4 cm, making rib-cage lateral breathing and upright posture essential for comfortable breath flow.',
    healthyHabits: [
      'Practice 5 minutes of slow belly breathing daily to release neck-breathing tension',
      'Avoid tight belts or restrictive waistbands right after meals',
      'Keep core strong and flexible without chronically "sucking in" the stomach',
    ],
    diseases: [
      OrganDisease(
        name: 'Hiatal Hernia',
        severity: 'Common',
        summary:
            'Upper portion of the stomach protrudes upward through the diaphragmatic esophageal hiatus.',
        symptoms: [
          'Heartburn and sour acid regurgitation after meals',
          'Chest pressure or early fullness when eating',
          'Worse discomfort when lying flat or bending over',
        ],
        redFlags:
            'Severe sudden chest/upper abdominal pain with inability to vomit or pass gas signals strangulated hernia — emergency care.',
        prevention:
            'Eat smaller meals, avoid lying down for 3 hours after dinner, maintain healthy weight, avoid straining.',
      ),
      OrganDisease(
        name: 'Diaphragmatic Paralysis / Phrenic Nerve Weakness',
        severity: 'Chronic',
        summary:
            'Weakness of one or both halves of the diaphragm impairing full lung expansion.',
        symptoms: [
          'Shortness of breath that worsens immediately when lying flat (orthopnea)',
          'Breathlessness when standing chest-deep in water',
          'Daytime fatigue from shallow sleep breathing',
        ],
        redFlags:
            'Progressive severe breathlessness or morning headaches from CO₂ retention requires pulmonology care.',
        prevention:
            'Manage diabetes and neck spine health; perform physician-guided inspiratory muscle training.',
      ),
      OrganDisease(
        name: 'Persistent Hiccups & Side-Stitch Spasm',
        severity: 'Common',
        summary:
            'Involuntary spasmodic contractions of the diaphragm triggered by rapid eating, reflux, or intense running.',
        symptoms: [
          'Rhythmic "hic" sounds from sudden glottis closure',
          'Sharp transient cramp under the right lower rib during running',
        ],
        redFlags:
            'Hiccups lasting longer than 48 hours warrant medical evaluation for underlying reflux, nerve, or metabolic causes.',
        prevention:
            'Eat calmly, pace breathing during cardio, and warm up before vigorous running.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Bananas',
        imageKey: 'banana',
        keyNutrients: 'Potassium, Magnesium, Gentle Carbohydrates',
        benefit:
            'Electrolytes prevent diaphragmatic cramping while low-acid starch soothes hiatal-hernia reflux.',
        servingTip: '1 medium banana 30–60 minutes before cardio workouts.',
      ),
      OrganFruit(
        name: 'Papaya',
        imageKey: 'papaya',
        keyNutrients: 'Papain Enzyme, Vitamin C, Potassium',
        benefit:
            'Supports smooth gastric emptying so an overly full stomach does not press upward on the diaphragm.',
        servingTip: '1 cup ripe papaya cubes after heavier meals.',
      ),
      OrganFruit(
        name: 'Cantaloupe',
        imageKey: 'cantaloupe',
        keyNutrients: 'Potassium, Water, Beta-carotene',
        benefit:
            'Alkaline, easily digested hydration fruit well tolerated even with hiatal reflux.',
        servingTip: '1 cup fresh melon cubes mid-morning.',
      ),
    ],
    nutritionTips: [
      'Favor smaller, well-chewed meals to avoid upward gastric pressure against the diaphragm',
      'Maintain magnesium and potassium intake for smooth respiratory muscle contraction',
    ],
    avoidList: [
      'Large carbonated meals right before exercise or bedtime',
      'Heavy straining during lifting while holding breath (Valsalva overload)',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Acid-Suppressing Therapy (Hiatal Hernia Reflux)',
        examples: 'Omeprazole, Esomeprazole, Famotidine',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Reduce acid irritation of the esophageal lining passing through the diaphragmatic hiatus.',
        doctorGuidance:
            'Take PPIs 30–60 minutes before breakfast; review long-term need periodically with your doctor.',
      ),
      OrganMedicine(
        drugClass: 'Antispasmodic / Neuromodulators (Intractable Hiccups)',
        examples: 'Baclofen, Chlorpromazine, Metoclopramide',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Calm refractory phrenic-vagal reflex arcs in persistent hiccups lasting >48 hours.',
        doctorGuidance:
            'Strictly physician-prescribed after identifying and treating underlying causes.',
      ),
      OrganMedicine(
        drugClass: 'Electrolyte & Magnesium Support (Muscle Cramp Care)',
        examples: 'Magnesium Glycinate (dietary/supplemental), Oral Rehydration Salts',
        rxStatus: 'OTC / Doctor-Guided',
        purpose:
            'Correct electrolyte depletion that predisposes respiratory muscles to spasm.',
        doctorGuidance:
            'Check kidney function with your clinician before taking magnesium or potassium supplements.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: '360° Diaphragmatic Belly Breathing',
        category: 'Breathing',
        durationSeconds: 240,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Strengthens diaphragmatic excursion, activates vagal calm, and reduces upper-neck strain.',
        steps: [
          'Lie comfortably on your back with knees bent, one hand on chest and one on lower ribs/belly.',
          'Inhale slowly through the nose for 4 seconds, letting lower ribs and belly expand outward while chest stays calm.',
          'Exhale smoothly through slightly parted lips for 6 seconds as the belly gently lowers.',
          'Continue steadily for 4 minutes, letting shoulders melt downward.',
        ],
      ),
      OrganExercise(
        name: 'Box Breathing (4-4-4-4 Control)',
        category: 'Breathing',
        durationSeconds: 180,
        frequency: 'Daily or during stress',
        difficulty: 'Beginner',
        benefit:
            'Builds diaphragmatic endurance, improves CO₂ tolerance, and steadies heart rate.',
        steps: [
          'Inhale deeply into the lower ribs through the nose for 4 seconds.',
          'Hold comfortably with relaxed throat for 4 seconds.',
          'Exhale evenly for 4 seconds.',
          'Pause empty gently for 4 seconds, then repeat 8–10 smooth rounds.',
        ],
      ),
    ],
    imageCaption: 'Thoracic diaphragm movement during inhalation and exhalation.',
  ),

  // 11. HEART
  OrganInfo(
    id: 'heart',
    name: 'Heart',
    subtitle: 'Four-chambered muscular pump of life',
    latinName: 'Cor',
    system: BodySystem.cardiovascular,
    region: BodyRegion.chest,
    visibility: OrganVisibility.both,
    mapX: 0.56,
    mapY: 0.295,
    location: 'Mediastinum slightly left of center behind the breastbone',
    avgMetrics: '250–350 g • ~100,000 beats & ~7,200 L pumped/day',
    summary:
        'A tireless four-chambered muscular engine driven by its own electrical pacemaker (SA node), the heart pumps deoxygenated blood to the lungs and oxygen-rich blood throughout every organ in the body.',
    keyFunctions: [
      'Continuous double-circuit circulation (pulmonary + systemic blood flow)',
      'One-way precision blood flow via 4 valves (tricuspid, pulmonary, mitral, aortic)',
      'Intrinsic electrical rhythm generation and adaptive heart-rate response',
      'Secretion of natriuretic peptides (ANP/BNP) that regulate fluid and blood pressure',
    ],
    maleNote:
        'Men develop coronary plaque about 7–10 years earlier on average and more commonly present with classic crushing substernal chest pressure radiating to the left arm; baseline lipid, ApoB, and BP checks by age 30–35 save lives.',
    femaleNote:
        'Heart disease is also the #1 killer of women; female heart attacks more frequently present with atypical signs like jaw/back/neck pain, sudden severe fatigue, nausea, or shortness of breath without classic chest crushing — risk accelerates after menopause.',
    healthyHabits: [
      'Know your core numbers: blood pressure (<120/80), LDL/ApoB, fasting glucose/HbA1c',
      'Complete 150+ minutes/week of aerobic movement plus 2 strength sessions',
      'Zero tobacco, limit sodium (<2,300 mg/day), and prioritize restorative sleep',
    ],
    diseases: [
      OrganDisease(
        name: 'Coronary Artery Disease & Heart Attack',
        severity: 'Urgent',
        summary:
            'Cholesterol-plaque narrowing or sudden clot blockage of arteries feeding heart muscle.',
        symptoms: [
          'Chest pressure, squeezing, fullness, or burning on exertion',
          'Pain radiating to left arm, jaw, neck, upper back, or stomach',
          'Shortness of breath, cold sweats, dizziness, or nausea',
        ],
        redFlags:
            'Chest pressure lasting >5 minutes, cold sweat, or jaw/arm pain — call emergency services immediately (do not drive yourself).',
        prevention:
            'Heart-healthy fiber-rich diet, regular exercise, BP/cholesterol/diabetes control, no smoking.',
      ),
      OrganDisease(
        name: 'Atrial Fibrillation (AFib) & Arrhythmias',
        severity: 'Chronic',
        summary:
            'Irregular electrical signals causing rapid, chaotic upper-chamber quivering and stroke risk.',
        symptoms: [
          'Fluttering, racing, or skipped heartbeat sensation',
          'Fatigue, lightheadedness, or reduced exercise tolerance',
          'Shortness of breath',
        ],
        redFlags:
            'Fainting, chest pain, or rapid pulse >140 bpm at rest requires urgent ER assessment.',
        prevention:
            'Treat sleep apnea, limit alcohol, control hypertension, and maintain healthy weight.',
      ),
      OrganDisease(
        name: 'Heart Failure',
        severity: 'Chronic',
        summary:
            'Weakened or stiffened heart muscle unable to pump enough blood to meet body demands efficiently.',
        symptoms: [
          'Shortness of breath when lying flat or walking short distances',
          'Swelling in ankles, feet, or abdomen',
          'Rapid unexplained fluid weight gain and fatigue',
        ],
        redFlags:
            'Sudden severe breathlessness with pink frothy sputum requires immediate emergency care.',
        prevention:
            'Early hypertension control, prompt coronary care, sodium moderation, and guideline-directed therapy.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Pomegranate',
        imageKey: 'pomegranate',
        keyNutrients: 'Punicalagins, Anthocyanins, Potassium',
        benefit:
            'Enhances endothelial nitric oxide bioavailability, supporting arterial elasticity and healthy blood pressure.',
        servingTip: '1/2 cup fresh pomegranate arils daily.',
      ),
      OrganFruit(
        name: 'Blueberries & Strawberries',
        imageKey: 'blueberry',
        keyNutrients: 'Anthocyanins, Soluble Fiber, Vitamin C',
        benefit:
            'Large cohort studies link 3+ weekly berry servings with significantly lower myocardial infarction risk.',
        servingTip: '1 cup mixed fresh or frozen berries daily.',
      ),
      OrganFruit(
        name: 'Avocado',
        imageKey: 'avocado',
        keyNutrients: 'Oleic Acid (MUFA), Potassium, Plant Sterols',
        benefit:
            'Helps lower oxidized LDL cholesterol while supplying more potassium per gram than bananas.',
        servingTip: '1/2 medium avocado daily in place of butter or processed spreads.',
      ),
    ],
    nutritionTips: [
      'Follow DASH or Mediterranean dietary patterns rich in soluble fiber (oats, berries, legumes)',
      'Replace saturated/trans fats with extra-virgin olive oil, nuts, and fatty fish',
    ],
    avoidList: [
      'Trans fats, excess processed meats, and high-sodium packaged foods',
      'Smoking, vaping, and heavy binge alcohol drinking ("holiday heart" AFib trigger)',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Statins & Lipid-Lowering Therapies',
        examples: 'Atorvastatin, Rosuvastatin, Ezetimibe',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Lower LDL cholesterol and stabilize arterial plaques to dramatically cut heart attack and stroke risk.',
        doctorGuidance:
            'Take consistently as prescribed; report unusual persistent muscle aches to your physician rather than stopping abruptly.',
      ),
      OrganMedicine(
        drugClass: 'ACE Inhibitors, ARBs & Beta-Blockers',
        examples: 'Lisinopril, Losartan, Metoprolol, Carvedilol',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Lower blood pressure, ease heart pumping workload, and protect heart muscle remodeling.',
        doctorGuidance:
            'Monitor home blood pressure and pulse; never stop beta-blockers suddenly (can cause rebound tachycardia).',
      ),
      OrganMedicine(
        drugClass: 'Antiplatelets & SGLT2 Inhibitors',
        examples: 'Low-dose Aspirin (secondary prevention), Empagliflozin, Dapagliflozin',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Prevent coronary clots in established heart disease and reduce heart-failure hospitalizations.',
        doctorGuidance:
            'Prescribed strictly based on individual cardiovascular risk score and clinical guidelines.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Heart-Healthy Brisk Aerobic Cardio',
        category: 'Cardio',
        durationSeconds: 1800,
        frequency: '5 days/week (150 min/wk)',
        difficulty: 'Moderate',
        benefit:
            'Strengthens left ventricular stroke volume, lowers resting heart rate, and boosts HDL.',
        steps: [
          'Begin with 3–5 minutes of gentle warm-up walking or cycling.',
          'Build to 20–25 minutes at 60–75% max heart rate (can talk, cannot easily sing).',
          'Keep steady smooth breathing — never hold your breath.',
          'Finish with a 3–5 minute gradual cooldown to prevent post-exercise dizziness.',
        ],
      ),
      OrganExercise(
        name: 'Gentle Interval Pace Walk (4x2)',
        category: 'Cardio',
        durationSeconds: 960,
        frequency: '2 days/week',
        difficulty: 'Active',
        benefit:
            'Safely improves VO₂ max and vascular endothelial responsiveness.',
        steps: [
          'Warm up at an easy walk for 3 minutes.',
          'Walk briskly (challenging yet controlled) for 2 minutes, then easy recovery pace for 2 minutes.',
          'Repeat 3–4 smooth intervals and finish with a slow cooldown.',
        ],
      ),
    ],
    imageCaption: 'Sectional anatomy of the human heart showing chambers, valves, aorta, and vena cava.',
  ),

  // 12. BLOOD VESSELS (ARTERIES & VEINS)
  OrganInfo(
    id: 'blood_vessels',
    name: 'Blood Vessels',
    subtitle: '100,000 km network of arteries, veins & capillaries',
    latinName: 'Vasa sanguinea',
    system: BodySystem.cardiovascular,
    region: BodyRegion.systemic,
    visibility: OrganVisibility.both,
    mapX: 0.72,
    mapY: 0.36,
    location: 'Permeating every tissue from head to toe',
    avgMetrics: '~96,000 km total length • Endothelium = vital endocrine lining',
    summary:
        'Elastic arteries deliver pressurized oxygenated blood outward, microscopic capillaries exchange nutrients and oxygen with tissues, and one-way valved veins return blood smoothly back to the heart.',
    keyFunctions: [
      'Oxygen, glucose, hormone, and immune-cell delivery to every organ',
      'Blood pressure modulation through endothelial nitric oxide vasodilation',
      'Thermoregulation by widening (cooling) or narrowing (conserving heat) skin vessels',
      'Clotting hemostasis when injured while maintaining smooth non-clotting flow',
    ],
    maleNote:
        'Abdominal aortic aneurysm (AAA) occurs ~4x more often in men aged 65–75 who have ever smoked — a single painless ultrasound screen is guideline-recommended; erectile dysfunction is also an early marker of vascular endothelial disease.',
    femaleNote:
        'Varicose veins and Raynaud’s vasospasm occur more frequently in women due to hormonal and pregnancy-related venous valve pressure; calf-pump movement and compression stockings protect leg veins.',
    healthyHabits: [
      'Avoid sitting immobile for >60 minutes — stand and pump calves to drive venous return',
      'Keep blood pressure, blood glucose, and LDL well controlled to protect the endothelial lining',
      'Stay well hydrated to maintain healthy blood viscosity',
    ],
    diseases: [
      OrganDisease(
        name: 'Hypertension (High Blood Pressure)',
        severity: 'Chronic',
        summary:
            'Persistently elevated arterial pressure (≥130/80 mmHg) silently damaging vessels, brain, heart, and kidneys.',
        symptoms: [
          'Typically completely silent ("silent killer")',
          'Occasional morning headache, vision blur, or flushing only at very high readings',
        ],
        redFlags:
            'Blood pressure ≥180/120 mmHg with chest pain, shortness of breath, neurological symptoms, or severe headache is a hypertensive emergency.',
        prevention:
            'DASH diet, potassium-rich fruits, sodium <2,000 mg/day, exercise, stress management.',
      ),
      OrganDisease(
        name: 'Atherosclerosis & Peripheral Artery Disease (PAD)',
        severity: 'Chronic',
        summary:
            'Lipid-rich plaque buildup stiffening and narrowing arteries to the heart, brain, or legs.',
        symptoms: [
          'Calf or thigh cramping during walking that stops with rest (claudication)',
          'Cold feet, slow-healing toe sores, or weak foot pulses',
        ],
        redFlags:
            'Sudden pale, ice-cold, painful, numb limb signals acute arterial occlusion — emergency care.',
        prevention:
            'Quit smoking completely, walk daily, manage cholesterol and blood glucose.',
      ),
      OrganDisease(
        name: 'Deep Vein Thrombosis (DVT) & Varicose Veins',
        severity: 'Urgent',
        summary:
            'Blood clot forming in a deep leg vein (DVT) or dilated superficial veins from leaky valves.',
        symptoms: [
          'One-sided calf swelling, warmth, redness, and throbbing tenderness (DVT)',
          'Twisted bulging leg veins and evening ankle aching (varicose)',
        ],
        redFlags:
            'Sudden one-sided leg swelling/pain — especially with shortness of breath — requires urgent ultrasound/ER care.',
        prevention:
            'Move hourly during travel, stay hydrated, elevate legs in evening, wear compression if advised.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Watermelon',
        imageKey: 'watermelon',
        keyNutrients: 'L-Citrulline, Lycopene, Potassium',
        benefit:
            'L-citrulline converts to L-arginine and nitric oxide, naturally relaxing arterial walls and lowering blood pressure.',
        servingTip: '1.5–2 cups fresh watermelon slices on warm or active days.',
      ),
      OrganFruit(
        name: 'Pomegranate',
        imageKey: 'pomegranate',
        keyNutrients: 'Polyphenols, Nitrates, Potassium',
        benefit:
            'Shields LDL cholesterol from oxidation and improves carotid and peripheral vascular flow.',
        servingTip: '1/2 cup fresh arils or 120 mL pure unsweetened juice.',
      ),
      OrganFruit(
        name: 'Red Grapes',
        imageKey: 'grape',
        keyNutrients: 'Resveratrol, Flavonoids, Potassium',
        benefit:
            'Supports capillary wall strength, healthy venous tone, and endothelial nitric oxide synthesis.',
        servingTip: '1 cup fresh red or black seeded/seedless grapes.',
      ),
    ],
    nutritionTips: [
      'Boost dietary potassium (avocado, banana, citrus, leafy greens) to counter sodium’s pressure effect',
      'Include nitrate-rich beets and dark berries for daily endothelial nitric oxide support',
    ],
    avoidList: [
      'Tobacco smoke (immediately damages endothelial lining and causes arterial spasm)',
      'Excess sodium (>2,300 mg/day) and sugary drinks driving arterial stiffness',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Calcium Channel Blockers & ACE/ARB Antihypertensives',
        examples: 'Amlodipine, Lisinopril, Losartan, Chlorthalidone',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Relax arterial smooth muscle and maintain safe blood pressure to protect organ vessels.',
        doctorGuidance:
            'Track home readings in a log; report ankle swelling (amlodipine) or dry cough (ACEi) so your doctor can fine-tune therapy.',
      ),
      OrganMedicine(
        drugClass: 'Antiplatelets & Vascular Flow Agents',
        examples: 'Clopidogrel, Cilostazol (PAD claudication), Statins',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Prevent plaque clot formation and improve walking distance in peripheral artery disease.',
        doctorGuidance:
            'Cilostazol is avoided in heart failure; pair medications with supervised walking therapy.',
      ),
      OrganMedicine(
        drugClass: 'Direct Oral Anticoagulants (DVT Treatment)',
        examples: 'Apixaban, Rivaroxaban, Dabigatran',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Stop deep vein clots from growing or breaking loose to the lungs.',
        doctorGuidance:
            'Do not miss doses and watch for unusual bruising or bleeding; confirm duration with your physician.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Calf-Pump Venous Return Drill',
        category: 'Mobility',
        durationSeconds: 120,
        frequency: 'Every 1–2 hours when seated',
        difficulty: 'Beginner',
        benefit:
            'Activates the "second heart" calf muscle pump to propel venous blood upward and prevent pooling/clots.',
        steps: [
          'Stand holding a chair back (or sit tall during flights/desk work).',
          'Slowly rise up onto the balls of your feet, squeezing calves for 2 seconds.',
          'Lower heels smoothly with control; complete 20 slow repetitions.',
          'Follow with 15 brisk ankle circles in each direction.',
        ],
      ),
      OrganExercise(
        name: 'Supervised Walking Progression',
        category: 'Cardio',
        durationSeconds: 1200,
        frequency: '5 days/week',
        difficulty: 'Beginner',
        benefit:
            'Stimulates collateral blood vessel growth and lowers systolic blood pressure by 5–8 mmHg.',
        steps: [
          'Walk at a steady rhythmic pace on level ground for 20 minutes.',
          'Maintain brisk heel-to-toe push-off to engage leg circulation.',
          'Rest briefly if mild calf ache occurs, then resume gently.',
        ],
      ),
    ],
    imageCaption: 'Microscopic cross-section of arterial wall layers and vascular endothelium.',
  ),

  // 13. SPLEEN
  OrganInfo(
    id: 'spleen',
    name: 'Spleen',
    subtitle: 'Blood filter & rapid immune command center',
    latinName: 'Splen / Lien',
    system: BodySystem.lymphatic,
    region: BodyRegion.abdomen,
    visibility: OrganVisibility.both,
    mapX: 0.645,
    mapY: 0.395,
    location: 'Upper left abdomen tucked beneath ribs 9–11',
    avgMetrics: '11–12 cm long • 150–200 g • Filters ~250 mL blood/min',
    summary:
        'The largest lymphatic organ in the body, the spleen filters aging or damaged red blood cells, recycles iron, stores emergency platelets and monocytes, and mounts rapid antibody defense against encapsulated bacteria.',
    keyFunctions: [
      'Removes worn-out red blood cells and recycles heme iron to bone marrow',
      'Produces B- and T-lymphocytes targeting blood-borne bacteria (pneumococcus, meningococcus)',
      'Acts as a reserve bank storing ~30% of the body’s platelets and immune monocytes',
    ],
    maleNote:
        'Contact sports and motor accidents account for higher traumatic splenic injury rates in young men; anyone recovering from mononucleosis must avoid contact sports for at least 3–4 weeks until cleared by a doctor.',
    femaleNote:
        'Autoimmune conditions such as lupus (SLE) and immune thrombocytopenia (ITP) affect women more frequently and can involve splenic enlargement or platelet destruction; regular hematology follow-up helps.',
    healthyHabits: [
      'Avoid contact sports during viral mononucleosis (EBV) when the spleen is temporarily swollen and fragile',
      'Maintain liver health (portal hypertension from liver disease backs pressure up into the spleen)',
      'If you have had a splenectomy, stay strictly current on encapsulated-bacteria vaccines',
    ],
    diseases: [
      OrganDisease(
        name: 'Splenomegaly (Enlarged Spleen)',
        severity: 'Chronic',
        summary:
            'Swelling of the spleen due to viral infections (mono), liver cirrhosis, or blood disorders.',
        symptoms: [
          'Fullness or dull ache under the left lower ribs',
          'Feeling full quickly after eating small meals (stomach pressure)',
          'Fatigue, frequent infections, or easy bruising',
        ],
        redFlags:
            'Sudden sharp left-upper abdominal pain, left shoulder-tip pain (Kehr sign), or dizziness after trauma indicates splenic rupture — call emergency services immediately.',
        prevention:
            'Protect liver health, wear seatbelts, and avoid impact trauma when ill with mono.',
      ),
      OrganDisease(
        name: 'Hypersplenism & Immune Thrombocytopenia (ITP)',
        severity: 'Chronic',
        summary:
            'Overactive splenic destruction of platelets or red blood cells lowering blood counts.',
        symptoms: [
          'Pinpoint red/purple skin spots (petechiae) or spontaneous bruising',
          'Frequent nosebleeds or bleeding gums',
          'Anemia-related pale skin and fatigue',
        ],
        redFlags:
            'Uncontrolled bleeding, blood in urine/stool, or severe headache with low platelets requires immediate ER evaluation.',
        prevention:
            'Prompt evaluation of unexplained bruising via a simple CBC blood test.',
      ),
      OrganDisease(
        name: 'Splenic Infarction / Infection Risk (Asplenia)',
        severity: 'Urgent',
        summary:
            'Blocked splenic blood supply or heightened sepsis vulnerability in people lacking a functioning spleen.',
        symptoms: [
          'Sudden left upper quadrant abdominal pain',
          'Fever, chills, and rapid illness progression (in asplenia)',
        ],
        redFlags:
            'Any fever ≥38°C (100.4°F) in someone without a spleen is a medical emergency needing urgent antibiotics.',
        prevention:
            'Pneumococcal, Hib, meningococcal, and annual flu vaccinations for asplenic individuals.',
      ),
    ],
    fruits: [
      OrganFruit(
        name: 'Pomegranate',
        imageKey: 'pomegranate',
        keyNutrients: 'Vitamin C, Folate, Polyphenols, Iron-Absorption Aid',
        benefit:
            'Vitamin C enhances dietary iron absorption supporting healthy red blood cell turnover managed by the spleen.',
        servingTip: '1/2 cup fresh arils with meals.',
      ),
      OrganFruit(
        name: 'Papaya',
        imageKey: 'papaya',
        keyNutrients: 'Vitamin C, Folate, Beta-carotene',
        benefit:
            'Nutrient-dense folate and antioxidants support healthy hematopoiesis and immune-cell signaling.',
        servingTip: '1 cup fresh papaya chunks at breakfast.',
      ),
      OrganFruit(
        name: 'Amla (Indian Gooseberry)',
        imageKey: 'amla',
        keyNutrients: 'Ultra-high Vitamin C, Tannins, Flavonoids',
        benefit:
            'Exceptional antioxidant capacity supporting innate immune function and vascular protection.',
        servingTip: '1–2 fresh berries or diluted pure unsweetened amla shot.',
      ),
    ],
    nutritionTips: [
      'Pair iron-rich foods (lentils, spinach, lean protein) with Vitamin C fruits to support blood renewal',
      'Stay well hydrated to keep splenic microcirculation smooth',
    ],
    avoidList: [
      'Excess alcohol (drives liver cirrhosis and portal hypertension that enlarges the spleen)',
      'Unnecessary NSAID/aspirin use if platelet counts are low',
    ],
    medicines: [
      OrganMedicine(
        drugClass: 'Encapsulated-Bacteria Vaccines (Asplenia / Functional Hyposplenism)',
        examples: 'PCV20/PPSV23 (Pneumococcal), MenACWY & MenB, Hib',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Provide life-saving immunity when splenic filtration of encapsulated bacteria is reduced or absent.',
        doctorGuidance:
            'Follow your hematologist’s booster schedule strictly and carry a medical alert card if asplenic.',
      ),
      OrganMedicine(
        drugClass: 'Corticosteroids & IVIG (Autoimmune ITP)',
        examples: 'Prednisone, Dexamethasone, IV Immunoglobulin, Eltrombopag',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Slow immune-mediated platelet destruction in the spleen and stimulate marrow platelet production.',
        doctorGuidance:
            'Managed exclusively by a hematologist with regular CBC platelet count monitoring.',
      ),
      OrganMedicine(
        drugClass: 'Supportive Hydration & Targeted Antimicrobials',
        examples: 'Amoxicillin-Clavulanate (emergency standby in asplenia)',
        rxStatus: 'Prescription (Rx)',
        purpose:
            'Treat bacterial infections promptly before bloodstream spread can occur.',
        doctorGuidance:
            'Avoid aspirin/NSAIDs during mono or low platelets; use acetaminophen only as directed.',
      ),
    ],
    exercises: [
      OrganExercise(
        name: 'Gentle Walking & Deep Rib Breathing',
        category: 'Cardio',
        durationSeconds: 900,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Promotes smooth lymphatic and venous circulation without abdominal impact trauma.',
        steps: [
          'Walk comfortably outdoors or indoors for 15 minutes.',
          'Take slow deep nasal breaths every few minutes to gently massage abdominal lymphatics.',
          'Stop and consult a doctor if you ever feel sharp left-rib pain.',
        ],
      ),
      OrganExercise(
        name: 'Seated Side-Body Lymphatic Stretch',
        category: 'Mobility',
        durationSeconds: 120,
        frequency: 'Daily',
        difficulty: 'Beginner',
        benefit:
            'Encourages gentle ribcage decompression around the upper left abdominal quadrant.',
        steps: [
          'Sit tall with both feet flat on the floor.',
          'Raise left arm overhead and lean softly to the right while breathing deeply into the left ribs (hold 20 sec).',
          'Switch sides slowly; complete 3 gentle cycles without crunching the torso.',
        ],
      ),
    ],
    imageCaption: 'Anatomical position of the spleen beneath the left rib cage adjacent to stomach and kidney.',
  ),
];
