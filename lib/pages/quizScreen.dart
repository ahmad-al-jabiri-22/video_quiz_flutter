import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class Quizscreen extends StatefulWidget {
  const Quizscreen({super.key});

  @override
  State<Quizscreen> createState() => _QuizscreenState();
}

class _QuizscreenState extends State<Quizscreen> {
  final List<Map<String, Object>> _questions = [
    {
      "question": "What does 'SUSTAINABILITY' mean?",
      "answers": [
        {"text": "Using resources responsibly", "correct": true},
        {"text": "Using resources quickly", "correct": false},
        {"text": "Not using resources quickly", "correct": false},
        {"text": "Using more resources", "correct": false},
      ],
    },
    {
      "question": "Which energy source is renewable?",
      "answers": [
        {"text": "Solar", "correct": true},
        {"text": "Coal", "correct": false},
        {"text": "Gasoline", "correct": false},
        {"text": "Diesel", "correct": false},
      ],
    },
    {
      "question": "What is the best anime in the world?",
      "answers": [
        {"text": "One Piece", "correct": true},
        {"text": "Naruto", "correct": false},
        {"text": "Seven Deadly Sins", "correct": false},
        {"text": "Attack on Titan", "correct": false},
      ],
    },
  ];

  int _currentQuestion = 0;
  int _score = 0;

  bool _answered = false;
  int? _selectedIndex;

  late final AudioPlayer _sfxCorrect;
  late final AudioPlayer _sfxWrong;

  @override
  void initState() {
    super.initState();

    _sfxCorrect = AudioPlayer()..setVolume(1.0);
    _sfxWrong = AudioPlayer()..setVolume(1.0);
  }

  @override
  void dispose() {
    _sfxCorrect.dispose();
    _sfxWrong.dispose();
    super.dispose();
  }

  void _answerQuestion(int index, bool isCorrect) {
    if (_answered) return;

    setState(() {
      _answered = true;
      _selectedIndex = index;
      if (isCorrect) _score++;
    });

    // Play SFX (do not await to avoid blocking UI)
    if (isCorrect) {
      _sfxCorrect.stop();
      _sfxCorrect.play(AssetSource("soundEffect/correct.mp3"));
    } else {
      _sfxWrong.stop();
      _sfxWrong.play(AssetSource("soundEffect/wrong.mp3"));
    }

    // Wait a bit so user can see the color feedback, then go next
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      _nextQuestion();
    });
  }

  void _nextQuestion() {
    if (_currentQuestion < _questions.length - 1) {
      setState(() {
        _currentQuestion++;
        _answered = false;
        _selectedIndex = null;
      });
    } else {
      _showResult();
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestion = 0;
      _score = 0;
      _answered = false;
      _selectedIndex = null;
    });
  }

  void _showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Quiz Finished!"),
        content: Text("Your Score: $_score / ${_questions.length}"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _restartQuiz();
            },
            child: const Text("Restart"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  Color? _answerColor({
    required bool isCorrect,
    required bool isSelected,
  }) {
    if (!_answered) return null;

    if (isCorrect) return Colors.green;
    if (isSelected && !isCorrect) return Colors.red;

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_currentQuestion];
    final questionText = q["question"] as String;
    final answers = q["answers"] as List<Map<String, Object>>;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: const Text(
          "Sustainability Quiz",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Optional: Test sound (remove it when you submit)
            const SizedBox(height: 16),

            Text(
              "Question ${_currentQuestion + 1} / ${_questions.length}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Text(
              questionText,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            ...List.generate(answers.length, (i) {
              final isCorrect = answers[i]["correct"] as bool;
              final isSelected = _selectedIndex == i;
              final text = answers[i]["text"] as String;

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: ElevatedButton(
                  onPressed: _answered ? null : () => _answerQuestion(i, isCorrect),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ).copyWith(
                    backgroundColor: WidgetStateProperty.resolveWith<Color?>(
                      (_) => _answerColor(isCorrect: isCorrect, isSelected: isSelected),
                    ),
                    foregroundColor: WidgetStateProperty.resolveWith<Color?>(
                      (_) => _answered ? Colors.white : null,
                    ),
                  ),
                  child: Text(text),
                ),
              );
            }),

            const SizedBox(height: 18),

            Text(
              "Score: $_score",
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
