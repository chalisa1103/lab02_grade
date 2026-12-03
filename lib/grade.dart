// Lab L2 · grade logic. Pure Dart: no widgets, so it is easy to trace and
// to unit-test (test/grade_test.dart).
//
// The bodies below are placeholders so that the project and the tests
// compile. Replace them as the lab slides say.

// TODO(Step 1): Write gradeFor() with the COE67-332 grading scale:
//   A 80–100 · B+ 75–<80 · B 70–<75 · C+ 65–<70 · C 60–<65 ·
//   D+ 55–<60 · D 50–<55 · F below 50
// 1. If score < 0 or score > 100: throw RangeError.range(score, 0, 100, 'score');
// 2. Then one `if (score >= …) return '…';` per band, from A down to D.
// 3. Last line: return 'F';
// Then delete the `skip:` of the gradeFor group in test/grade_test.dart.
String gradeFor(double score) {
  if (score < 0 || score > 100) {
    throw RangeError.range(score, 0, 100, 'score');
  }
  if (score >= 80) return 'A';
  if (score >= 75) return 'B+';
  if (score >= 70) return 'B';
  if (score >= 65) return 'C+';
  if (score >= 60) return 'C';
  if (score >= 55) return 'D+';
  if (score >= 50) return 'D';
  return 'F';
}

/// One student's result. The fields and the constructor are given.
class Student {
  const Student({required this.name, required this.score, this.nickname});

  final String name;
  final double score;

  /// Optional: may be null.
  final String? nickname;

  // TODO(Step 2): return the nickname, or the name when nickname is null.
  // One expression with ?? (no if needed).
  String get displayName => nickname ?? name;

  // TODO(Step 2): return gradeFor(score).
  String get grade => gradeFor(score);
}

// TODO(Step 2): return the mean score of [students]; 0 for an empty list.
// Use a for-in loop to add up s.score, then divide by students.length.
// Then delete the `skip:` of the Student group in test/grade_test.dart.
double average(List<Student> students) {
  if (students.isEmpty) return 0;
  var total = 0.0;
  for (final s in students) {
    total += s.score;
  }
  return total / students.length;
}
```[cite: 7]

### โค้ดเต็ม `test/grade_test.dart` (เปิดเทสต์ครบทั้ง Step 1 และ Step 2)
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:lab02_grade/grade.dart';

// Unit tests for lib/grade.dart. They run on the PC, no device needed.
// Each group is skipped until you finish its step: delete the `skip:` part of
// a group when the TODO it names is done, then run `flutter test`.
void main() {
  group('gradeFor (Step 1)', () {
    test('normal: 85 gives A', () {
      expect(gradeFor(85), 'A');
    });

    test('boundary: 100 and 80 give A, 79.9 gives B+', () {
      expect(gradeFor(100), 'A');
      expect(gradeFor(80), 'A');
      expect(gradeFor(79.9), 'B+');
    });

    test('band edges: 75 B+, 74.9 B, 70 B, 65 C+, 60 C, 55 D+, 50 D', () {
      expect(gradeFor(75), 'B+');
      expect(gradeFor(74.9), 'B');
      expect(gradeFor(70), 'B');
      expect(gradeFor(69.9), 'C+');
      expect(gradeFor(65), 'C+');
      expect(gradeFor(60), 'C');
      expect(gradeFor(59.9), 'D+');
      expect(gradeFor(55), 'D+');
      expect(gradeFor(54.9), 'D');
      expect(gradeFor(50), 'D');
    });

    test('boundary: 49.9 and 0 give F', () {
      expect(gradeFor(49.9), 'F');
      expect(gradeFor(0), 'F');
    });

    test('failure: -1 and 100.5 throw a RangeError', () {
      expect(() => gradeFor(-1), throwsRangeError);
      expect(() => gradeFor(100.5), throwsRangeError);
    });
  });

  group('Student and average (Step 2)', () {
    test('displayName is the nickname when there is one', () {
      const s = Student(name: 'Somchai Jaidee', nickname: 'Chai', score: 79.5);
      expect(s.displayName, 'Chai');
      expect(s.grade, 'B+');
    });

    test('displayName falls back to the name when nickname is null', () {
      const s = Student(name: 'Nok Srisuk', score: 85);
      expect(s.displayName, 'Nok Srisuk');
      expect(s.grade, 'A');
    });

    test('average of 80 and 70 is 75; an empty list gives 0', () {
      const a = Student(name: 'A', score: 80);
      const b = Student(name: 'B', score: 70);
      expect(average([a, b]), 75);
      expect(average([]), 0);
    });
  });
}
```[cite: 7]

