import 'package:material_ui/material_ui.dart';
import '../models/family_models.dart';
import '../models/health_profile.dart';
import '../models/organ_models.dart';
import '../state/atlas_controller.dart';
import '../theme/vita_theme.dart';

class FamilyMemberDialog extends StatefulWidget {
  const FamilyMemberDialog({
    super.key,
    required this.controller,
    this.editingMember,
  });

  final AtlasController controller;
  final FamilyMemberAccount? editingMember;

  static Future<void> show(
    BuildContext context, {
    required AtlasController controller,
    FamilyMemberAccount? editingMember,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => FamilyMemberDialog(
        controller: controller,
        editingMember: editingMember,
      ),
    );
  }

  @override
  State<FamilyMemberDialog> createState() => _FamilyMemberDialogState();
}

class _FamilyMemberDialogState extends State<FamilyMemberDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _ageCtrl;
  late FamilyRelation _relation;
  late BiologicalSex _sex;
  late BloodGroup _bloodGroup;
  late int _colorValue;
  String? _error;

  bool get _isEditing => widget.editingMember != null;

  @override
  void initState() {
    super.initState();
    final m = widget.editingMember;
    _nameCtrl = TextEditingController(text: m?.profile.name ?? '');
    _ageCtrl = TextEditingController(text: m?.profile.age?.toString() ?? '');
    _relation = m?.relation ?? FamilyRelation.spouse;
    _sex = m?.sex ?? BiologicalSex.female;
    _bloodGroup = m?.profile.bloodGroup ?? BloodGroup.unknown;
    _colorValue = m?.avatarColorValue ??
        FamilyMemberAccount.paletteColors[
            widget.controller.familyMembers.length %
                FamilyMemberAccount.paletteColors.length];
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      setState(() => _error = 'Please enter a name for this family member.');
      return;
    }
    final age = int.tryParse(_ageCtrl.text.trim());
    if (_isEditing) {
      final m = widget.editingMember!;
      await widget.controller.updateFamilyMemberMeta(
        memberId: m.id,
        relation: _relation,
        sex: _sex,
        avatarColorValue: _colorValue,
        name: name,
      );
      if (m.id == widget.controller.activeMember.id) {
        await widget.controller.updateHealthProfile(
          widget.controller.healthProfile.copyWith(
            name: name,
            age: age,
            bloodGroup: _bloodGroup,
          ),
        );
      }
    } else {
      await widget.controller.addFamilyMember(
        name: name,
        relation: _relation,
        sex: _sex,
        age: age,
        bloodGroup: _bloodGroup,
        avatarColorValue: _colorValue,
      );
    }
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final m = widget.editingMember;
    if (m == null) return;
    await widget.controller.deleteFamilyMember(m.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final canDelete =
        _isEditing && widget.controller.familyMembers.length > 1;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      title: Row(
        children: [
          CircleAvatar(
            backgroundColor: Color(_colorValue),
            radius: 18,
            child: Icon(_relation.icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _isEditing ? 'Edit Family Member' : 'Add Family Member',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _nameCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Name',
                        hintText: 'e.g. Priya, Dad, Mom',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _ageCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Age',
                        hintText: '32',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Biological Anatomy Mode',
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              SegmentedButton<BiologicalSex>(
                segments: const [
                  ButtonSegment(
                    value: BiologicalSex.male,
                    icon: Icon(Icons.male_rounded),
                    label: Text('Male (35)'),
                  ),
                  ButtonSegment(
                    value: BiologicalSex.female,
                    icon: Icon(Icons.female_rounded),
                    label: Text('Female (35)'),
                  ),
                ],
                selected: {_sex},
                onSelectionChanged: (s) => setState(() => _sex = s.first),
              ),
              const SizedBox(height: 12),
              const Text(
                'Relationship',
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: FamilyRelation.values.map((rel) {
                  return ChoiceChip(
                    visualDensity: VisualDensity.compact,
                    label: Text(rel.label, style: const TextStyle(fontSize: 12)),
                    selected: _relation == rel,
                    onSelected: (_) => setState(() => _relation = rel),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              const Text(
                'Blood Group (optional)',
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: BloodGroup.values.map((bg) {
                  return ChoiceChip(
                    visualDensity: VisualDensity.compact,
                    label: Text(bg.label, style: const TextStyle(fontSize: 11.5)),
                    selected: _bloodGroup == bg,
                    onSelected: (_) => setState(() => _bloodGroup = bg),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              const Text(
                'Profile Color',
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 10,
                children: FamilyMemberAccount.paletteColors.map((hex) {
                  final selected = _colorValue == hex;
                  return GestureDetector(
                    onTap: () => setState(() => _colorValue = hex),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Color(hex),
                        shape: BoxShape.circle,
                        border: selected
                            ? Border.all(color: Colors.white, width: 2.5)
                            : null,
                        boxShadow: selected
                            ? [
                                BoxShadow(
                                  color: Color(hex).withValues(alpha: 0.6),
                                  blurRadius: 8,
                                ),
                              ]
                            : null,
                      ),
                      child: selected
                          ? const Icon(Icons.check_rounded,
                              color: Colors.white, size: 17)
                          : null,
                    ),
                  );
                }).toList(),
              ),
              if (_error != null) ...[
                const SizedBox(height: 10),
                Text(
                  _error!,
                  style: const TextStyle(
                    color: VitaTheme.alertRed,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        if (canDelete)
          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: VitaTheme.alertRed),
            onPressed: _delete,
            icon: const Icon(Icons.delete_outline_rounded, size: 18),
            label: const Text('Remove'),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          onPressed: _save,
          icon: const Icon(Icons.check_rounded, size: 18),
          label: Text(_isEditing ? 'Save Changes' : 'Add Profile'),
        ),
      ],
    );
  }
}

class ReminderEditorDialog extends StatefulWidget {
  const ReminderEditorDialog({
    super.key,
    required this.controller,
    this.initialCategory = ReminderCategory.water,
  });

  final AtlasController controller;
  final ReminderCategory initialCategory;

  static Future<void> show(
    BuildContext context, {
    required AtlasController controller,
    ReminderCategory initialCategory = ReminderCategory.water,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => ReminderEditorDialog(
        controller: controller,
        initialCategory: initialCategory,
      ),
    );
  }

  @override
  State<ReminderEditorDialog> createState() => _ReminderEditorDialogState();
}

class _ReminderEditorDialogState extends State<ReminderEditorDialog> {
  late ReminderCategory _category;
  late TextEditingController _titleCtrl;
  late TextEditingController _bodyCtrl;
  late TimeOfDay _time;

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory;
    _titleCtrl = TextEditingController(text: _category.defaultTitle);
    _bodyCtrl = TextEditingController(text: _category.defaultBody);
    _time = switch (_category) {
      ReminderCategory.water => const TimeOfDay(hour: 10, minute: 0),
      ReminderCategory.medicine => const TimeOfDay(hour: 8, minute: 30),
      ReminderCategory.exercise => const TimeOfDay(hour: 18, minute: 0),
    };
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _bodyCtrl.dispose();
    super.dispose();
  }

  void _selectCategory(ReminderCategory cat) {
    setState(() {
      _category = cat;
      _titleCtrl.text = cat.defaultTitle;
      _bodyCtrl.text = cat.defaultBody;
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
    );
    if (picked != null) {
      setState(() => _time = picked);
    }
  }

  Future<void> _save() async {
    await widget.controller.addReminder(
      title: _titleCtrl.text.trim(),
      body: _bodyCtrl.text.trim(),
      category: _category,
      hour: _time.hour,
      minute: _time.minute,
      enabled: true,
    );
    if (mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Daily ${_category.label} reminder scheduled for ${_time.format(context)}!',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final medsRaw = widget.controller.healthProfile.currentMedications.trim();
    final medSuggestions = medsRaw.isEmpty
        ? const <String>[]
        : medsRaw
            .split(RegExp(r'[,;\n]+'))
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .take(5)
            .toList();

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _category.color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(_category.icon, color: _category.color, size: 20),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'New Daily Reminder',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: ReminderCategory.values.map((c) {
                  return ChoiceChip(
                    avatar: Icon(c.icon, size: 16, color: c.color),
                    label: Text(c.label),
                    selected: _category == c,
                    onSelected: (_) => _selectCategory(c),
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),

              // Time Picker Tile
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: _pickTime,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: _category.color.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: _category.color.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.access_time_rounded, color: _category.color),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Daily Notification Time',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              _time.format(context),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: _category.color,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Text(
                        'Change',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              if (_category == ReminderCategory.medicine &&
                  medSuggestions.isNotEmpty) ...[
                const Text(
                  'Quick-fill from your recorded medications:',
                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: medSuggestions.map((med) {
                    return ActionChip(
                      visualDensity: VisualDensity.compact,
                      label: Text(med, style: const TextStyle(fontSize: 11.5)),
                      onPressed: () {
                        setState(() {
                          _titleCtrl.text = 'Take $med';
                          _bodyCtrl.text =
                              'Scheduled daily dose of $med as directed by your doctor.';
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
              ],

              TextField(
                controller: _titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Reminder Title',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _bodyCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Notification Message',
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: _category.color,
            foregroundColor: Colors.white,
          ),
          onPressed: _save,
          icon: const Icon(Icons.notifications_active_rounded, size: 18),
          label: const Text('Schedule Daily'),
        ),
      ],
    );
  }
}
