import 'package:flutter/material.dart';
import 'grade.dart';

void main() {
  runApp(const GradeApp());
}

const double breakpoint = 600;

final List<Student> students = [
  Student(name: 'Nok Srisuk', nickname: null, score: 85.0),
  Student(name: 'Chai', nickname: null, score: 79.5),
  Student(
    name: 'Supitcha Wongsawat-Rattanaporn Na Ayutthaya',
    nickname: null,
    score: 49.5,
  ),
];

class GradeApp extends StatelessWidget {
  const GradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: GradePage(),
    );
  }
}

class GradePage extends StatelessWidget {
  const GradePage({super.key});

  @override
  Widget build(BuildContext context) {
    final avg = average(students);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab L2 · 67190561'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Average: ${avg.toStringAsFixed(1)} · ${gradeFor(avg)}'),
            const SizedBox(height: 16),
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) {
                  final cards = [
                    for (final s in students) ResultCard(student: s),
                  ];
                  if (box.maxWidth > breakpoint) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final c in cards) Expanded(child: c),
                      ],
                    );
                  }
                  return Column(
                    children: cards,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              child: Text(student.grade),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(student.displayName),
                  Text('Score: ${student.score.toStringAsFixed(1)}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}