import 'dart:convert';

/// Matches DB `expenses.split_type`.
enum SplitType {
  allMembers(0),
  selectedMembers(1),
  payerOnly(2);

  const SplitType(this.dbValue);
  final int dbValue;

  static SplitType fromDb(int v) {
    return SplitType.values.firstWhere((e) => e.dbValue == v);
  }
}

class AllocationInput {
  const AllocationInput({
    required this.personId,
    required this.dayIndex,
    required this.amountMinor,
  });

  final int personId;
  final int dayIndex;
  final int amountMinor;
}

/// Splits [totalMinor] across people for [dayIndex] using integer cents.
List<AllocationInput> computeAllocations({
  required int totalMinor,
  required int dayIndex,
  required SplitType splitType,
  required List<int> allPersonIdsOrdered,
  required int payerPersonId,
  List<int>? selectedPersonIds,
}) {
  if (totalMinor <= 0) return [];

  switch (splitType) {
    case SplitType.payerOnly:
      return [
        AllocationInput(
          personId: payerPersonId,
          dayIndex: dayIndex,
          amountMinor: totalMinor,
        ),
      ];
    case SplitType.allMembers:
      return _equalSplit(totalMinor, dayIndex, allPersonIdsOrdered);
    case SplitType.selectedMembers:
      final ids =
          (selectedPersonIds == null || selectedPersonIds.isEmpty)
                ? List<int>.from(allPersonIdsOrdered)
                : List<int>.from(selectedPersonIds)
            ..sort();
      return _equalSplit(totalMinor, dayIndex, ids);
  }
}

List<int> parseSelectedIdsJson(String? json) {
  if (json == null || json.isEmpty) return [];
  final list = jsonDecode(json) as List<dynamic>;
  return list.map((e) => (e as num).toInt()).toList();
}

String encodeSelectedIdsJson(List<int> ids) => jsonEncode(ids);

/// Largest-remainder style: first k persons get +1 cent.
List<AllocationInput> _equalSplit(int totalMinor, int dayIndex, List<int> ids) {
  if (ids.isEmpty) return [];
  final n = ids.length;
  final base = totalMinor ~/ n;
  var rem = totalMinor % n;
  final out = <AllocationInput>[];
  for (var i = 0; i < n; i++) {
    var share = base;
    if (rem > 0) {
      share += 1;
      rem -= 1;
    }
    out.add(
      AllocationInput(personId: ids[i], dayIndex: dayIndex, amountMinor: share),
    );
  }
  return out;
}
