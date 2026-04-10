import 'package:flutter/material.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

/// Keys persisted in [TripPlanDay.travelMode]. Material icons only (no emoji)
/// so they never clash with expense category emoji.
const kPlanTravelModeKeys = [
  'plane',
  'high_speed_rail',
  'train',
  'self_drive',
  'tour_group',
  'other',
];

String planTravelModeLabel(BuildContext context, String key) {
  final l = AppLocalizations.of(context)!;
  return switch (key) {
    'plane' => l.planTravelMode_plane,
    'high_speed_rail' => l.planTravelMode_high_speed_rail,
    'train' => l.planTravelMode_train,
    'self_drive' => l.planTravelMode_self_drive,
    'tour_group' => l.planTravelMode_tour_group,
    'other' => l.planTravelMode_other,
    _ => key,
  };
}

IconData planTravelModeIcon(String key) {
  return switch (key) {
    'plane' => Icons.flight,
    'high_speed_rail' => Icons.train_outlined,
    'train' => Icons.tram_outlined,
    'self_drive' => Icons.directions_car_outlined,
    'tour_group' => Icons.map_outlined,
    'other' => Icons.more_horiz,
    _ => Icons.help_outline,
  };
}
