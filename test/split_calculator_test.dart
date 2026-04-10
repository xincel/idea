import 'package:flutter_test/flutter_test.dart';
import 'package:travel_budget_app/domain/split_calculator.dart';

void main() {
  test('payer only assigns full amount', () {
    final a = computeAllocations(
      totalMinor: 100,
      dayIndex: 2,
      splitType: SplitType.payerOnly,
      allPersonIdsOrdered: [1, 2, 3],
      payerPersonId: 2,
    );
    expect(a.length, 1);
    expect(a.first.personId, 2);
    expect(a.first.dayIndex, 2);
    expect(a.first.amountMinor, 100);
  });

  test('all members splits with remainder to first ids', () {
    final a = computeAllocations(
      totalMinor: 101,
      dayIndex: 0,
      splitType: SplitType.allMembers,
      allPersonIdsOrdered: [10, 20, 30],
      payerPersonId: 10,
    );
    expect(a.length, 3);
    final sum = a.fold<int>(0, (s, x) => s + x.amountMinor);
    expect(sum, 101);
    expect(a[0].amountMinor, 34);
    expect(a[1].amountMinor, 34);
    expect(a[2].amountMinor, 33);
  });

  test('selected members uses subset', () {
    final a = computeAllocations(
      totalMinor: 100,
      dayIndex: 1,
      splitType: SplitType.selectedMembers,
      allPersonIdsOrdered: [1, 2, 3, 4],
      payerPersonId: 1,
      selectedPersonIds: [1, 3],
    );
    expect(a.length, 2);
    expect(a.fold<int>(0, (s, x) => s + x.amountMinor), 100);
  });
}
