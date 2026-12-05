import '../models/organ_models.dart';
import 'organs_part1.dart';
import 'organs_part2.dart';
import 'organs_part3.dart';

class OrgansRepository {
  static final List<OrganInfo> allOrgans = List<OrganInfo>.unmodifiable([
    ...organsPart1,
    ...organsPart2,
    ...organsPart3,
  ]);

  static List<OrganInfo> organsForSex(BiologicalSex sex) {
    return allOrgans.where((o) => o.isVisibleFor(sex)).toList(growable: false);
  }

  static OrganInfo? byId(String id) {
    for (final organ in allOrgans) {
      if (organ.id == id) return organ;
    }
    return null;
  }

  static int sharedCount() =>
      allOrgans.where((o) => o.visibility == OrganVisibility.both).length;

  static int maleOnlyCount() =>
      allOrgans.where((o) => o.visibility == OrganVisibility.maleOnly).length;

  static int femaleOnlyCount() =>
      allOrgans.where((o) => o.visibility == OrganVisibility.femaleOnly).length;
}
