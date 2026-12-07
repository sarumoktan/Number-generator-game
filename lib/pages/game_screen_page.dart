import 'package:flutter/material.dart';
import '../models/game_state.dart';
import '../widgets/number_button.dart';
import '../widgets/result_board.dart';

class GameScreenPage extends StatefulWidget {
  const GameScreenPage({super.key});

  @override
  State<GameScreenPage> createState() => _GameScreenPageState();
}

class _GameScreenPageState extends State<GameScreenPage> {
  final GameState _game = GameState(maxRounds: 10);

  void _onNumberTap(int chosen, int other) {
    setState(() {
      _game.makeChoice(chosen, other);
    });
  }

  void _onReset() {
    setState(() {
      _game.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFD1DC),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Number Generator',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Round: ${_game.roundsPlayed} / ${_game.maxRounds}',
                  style: const TextStyle(fontSize: 18, color: Colors.grey),
                ),
                const SizedBox(height: 36),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    NumberButton(
                      number: _game.leftNumber,
                      onPressed: _game.isGameOver
                          ? null
                          : () => _onNumberTap(
                                _game.leftNumber,
                                _game.rightNumber,
                              ),
                    ),
                    NumberButton(
                      number: _game.rightNumber,
                      onPressed: _game.isGameOver
                          ? null
                          : () => _onNumberTap(
                                _game.rightNumber,
                                _game.leftNumber,
                              ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 30,
                  child: Text(
                    _game.lastFeedback,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: _game.lastFeedback == 'Correct!'
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ResultBoard(
                  correctCount: _game.correctCount,
                  incorrectCount: _game.incorrectCount,
                  isGameOver: _game.isGameOver,
                  finalResult: _game.finalResult,
                  onReset: _onReset,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}