import 'package:flutter/material.dart';

class ResultBoard extends StatelessWidget {
  final int correctCount;
  final int incorrectCount;
  final bool isGameOver;
  final String finalResult;
  final VoidCallback onReset;

  const ResultBoard({
    super.key,
    required this.correctCount,
    required this.incorrectCount,
    required this.isGameOver,
    required this.finalResult,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Result',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.underline,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Correct : $correctCount',
          style: const TextStyle(fontSize: 20),
        ),
        const SizedBox(height: 6),
        Text(
          'Incorrect : $incorrectCount',
          style: const TextStyle(fontSize: 20),
        ),
        if (isGameOver) ...[
          const SizedBox(height: 28),
          Text(
            finalResult,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: correctCount > incorrectCount ? Colors.green : Colors.red,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onReset,
            icon: const Icon(Icons.refresh),
            label: const Text(
              'Play Again',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ],
    );
  }
}