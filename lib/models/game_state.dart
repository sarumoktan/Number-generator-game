import 'dart:math';

class GameState {
  final Random _random = Random();
  final int maxRounds;

  int leftNumber = 0;
  int rightNumber = 0;
  int correctCount = 0;
  int incorrectCount = 0;
  int roundsPlayed = 0;
  String lastFeedback = '';

  GameState({this.maxRounds = 10}) {
    generateNumbers();
  }

  bool get isGameOver => roundsPlayed >= maxRounds;

  String get finalResult =>
      correctCount > incorrectCount ? 'You Won!' : 'You Lose!';

  void generateNumbers() {
    int first = _random.nextInt(100) + 1;
    int second = _random.nextInt(100) + 1;

    while (first == second) {
      second = _random.nextInt(100) + 1;
    }

    leftNumber = first;
    rightNumber = second;
  }

  void makeChoice(int chosenNumber, int otherNumber) {
    if (isGameOver) return;

    roundsPlayed++;
    if (chosenNumber > otherNumber) {
      correctCount++;
      lastFeedback = 'Correct!';
    } else {
      incorrectCount++;
      lastFeedback = 'Incorrect!';
    }

    if (!isGameOver) {
      generateNumbers();
    }
  }

  void reset() {
    correctCount = 0;
    incorrectCount = 0;
    roundsPlayed = 0;
    lastFeedback = '';
    generateNumbers();
  }
}