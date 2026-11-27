import 'package:flutter_test/flutter_test.dart';
import 'package:my_practice/practice/arrays/q2_move_zeroes.dart' as move_zeroes;
import 'package:my_practice/practice/arrays/q7_reverse_in_groups.dart'
    as rev_groups;
import 'package:my_practice/practice/binary_search/q3_first_and_last_position.dart'
    as first_last;
import 'package:my_practice/practice/binary_search/q8_capacity_to_ship_packages.dart'
    as ship_pkg;
import 'package:my_practice/practice/hashing/q2_contains_duplicate.dart'
    as dup;
import 'package:my_practice/practice/sliding_window/q1_longest_substring_without_repeating.dart'
    as longest_sub;
import 'package:my_practice/practice/stack/q1_daily_temperatures.dart'
    as daily_temp;

void main() {
  group('DSA Practice Solutions (Brute & Optimal)', () {
    test('Move Zeroes brute & optimal produce identical results', () {
      final input = [1, 0, 2, 3, 0, 4, 0, 1];
      final expected = [1, 2, 3, 4, 1, 0, 0, 0];
      expect(move_zeroes.moveZeroesBrute(input), equals(expected));
      expect(move_zeroes.moveZeroesOptimal(List.of(input)), equals(expected));
    });

    test('Reverse Array in Groups reverses chunks of k', () {
      expect(
        rev_groups.reverseInGroups([1, 2, 3, 4, 5], 3),
        equals([3, 2, 1, 5, 4]),
      );
      expect(
        rev_groups.reverseInGroups([5, 6, 8, 9], 5),
        equals([9, 8, 6, 5]),
      );
    });

    test('First and Last Position brute & optimal match', () {
      final nums = [5, 7, 7, 8, 8, 8, 10];
      expect(first_last.firstAndLastBrute(nums, 8), equals([3, 5]));
      expect(first_last.firstAndLastOptimal(nums, 8), equals([3, 5]));
      expect(first_last.firstAndLastOptimal(nums, 6), equals([-1, -1]));
    });

    test('Capacity to Ship Packages brute & optimal match', () {
      final weights1 = [5, 4, 5, 2, 3, 4, 5, 6];
      expect(ship_pkg.shipWithinDaysBrute(weights1, 5), equals(9));
      expect(ship_pkg.shipWithinDaysOptimal(weights1, 5), equals(9));
      expect(ship_pkg.shipWithinDaysOptimal([1, 2, 3, 4, 5], 2), equals(9));
    });

    test('Contains Duplicate brute, map, and set agree', () {
      expect(dup.containsDuplicateBrute([1, 2, 3, 1]), isTrue);
      expect(dup.containsDuplicateMap([1, 2, 3, 4]), isFalse);
      expect(dup.containsDuplicateSet([1, 1, 1, 3, 3, 4]), isTrue);
    });

    test('Longest Substring Without Repeating Characters brute & optimal match', () {
      for (final s in ['abcabcbb', 'bbbbb', 'pwwkew', '']) {
        expect(
          longest_sub.longestSubstringOptimal(s),
          equals(longest_sub.longestSubstringBrute(s)),
        );
      }
      expect(longest_sub.longestSubstringOptimal('abcabcbb'), equals(3));
      expect(longest_sub.longestSubstringOptimal('pwwkew'), equals(3));
    });

    test('Daily Temperatures brute & monotonic stack optimal match', () {
      final temps = [73, 74, 75, 71, 69, 72, 76, 73];
      final expected = [1, 1, 4, 2, 1, 1, 0, 0];
      expect(daily_temp.dailyTemperaturesBrute(temps), equals(expected));
      expect(daily_temp.dailyTemperaturesOptimal(temps), equals(expected));
      expect(
        daily_temp.dailyTemperaturesOptimal([30, 40, 50, 60]),
        equals([1, 1, 1, 0]),
      );
    });
  });
}
