import 'package:flutter/material.dart';
import 'package:ministry_outreach_network/dataconnect_generated/generated.dart';
import 'package:ministry_outreach_network/theme/app_theme.dart';

enum Need {
  hunger('Food', Icons.restaurant_rounded, ['FoodPantry', 'Distribution', 'Commodities', 'ServedMeals', 'Classes', 'BankVolunteers', 'Garden', 'Gleaning', 'Witness', 'BlessingBox', 'Collection', 'SnackDistribution', 'OtherServedMeals', 'SNAP']),
  literacy('Literacy', Icons.menu_book_rounded, ['OnsiteTutoring', 'OffsiteTutoring', 'ReadingTutoring', 'ReadingTime', 'ImaginationLibrary', 'LittleFree', 'SummerProgram', 'BookClub', 'BookCollectionDistribution', 'EducationPartner', 'Other']),
  stability('Stability', Icons.home_rounded, ['HealthyEating', 'SubstanceAbuse', 'Counseling', 'SkillDevelopment', 'Fostering', 'FamilySupport', 'PhysicalHealth', 'Exercise', 'AlcoholRecovery', 'Referrals', 'Development', 'Other']),
  health('Health', Icons.favorite_rounded, []);
  //district('District', Icons.restaurant_rounded);

  const Need(this.label, this.icon, this.subtags);

  final String label;
  final IconData icon;
  final List<String> subtags;

  bool isServedBy(GetChurchesChurches church) => switch (this) {
    Need.hunger => church.hunger,
    Need.literacy => church.literacy,
    Need.stability => church.stability,
    Need.health => church.health,
  };

  static List<Need> servedBy(GetChurchesChurches church) {
    List<Need> needs = [];

    if (church.health) needs.add(Need.health);
    if (church.hunger) needs.add(Need.hunger);
    if (church.literacy) needs.add(Need.literacy);
    if (church.stability) needs.add(Need.stability);

    return needs;
  }
}

String districtLabel(EnumValue<District> district) {
  final String raw = district.stringValue;

  String line = "";

  for (int i = 0; i < raw.length; i++) {
    if (raw[i].toUpperCase() == raw[i]) {
      line += " ${raw[i].toUpperCase()}";
    } else {
      line += raw[i];
    }
  }

  return line;
}

class MinistryChip extends StatelessWidget {
  const MinistryChip(this.need, {super.key, this.dense = false});

  final Need need;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.brandGreen,
        borderRadius: BorderRadius.circular(1000),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(need.icon, size: 15, color: AppColors.brandGreen),
          const SizedBox(width: 10),
          Text(need.label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}

class NeedChip extends StatelessWidget {
  const NeedChip({required this.need, super.key});

  final Need need;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.brandGreen),
        borderRadius: BorderRadius.circular(1000),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(need.icon, size: 15, color: AppColors.brandGreen),
          const SizedBox(width: 10),
          Text(need.label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}

class DistrictChip extends StatelessWidget {
  const DistrictChip(this.district, {super.key});

  final EnumValue<District> district;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.ink, width: 1.4),
        borderRadius: BorderRadius.circular(1000),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.place_rounded, size: 15, color: AppColors.ink),
          Text(
            districtLabel(district),
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}

class TagChip extends StatelessWidget {
  const TagChip(this.tag, {super.key});

  final String tag;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '#$tag',
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: scheme.onSurfaceVariant),
      ),
    );
  }
}
