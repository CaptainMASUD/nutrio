import 'package:flutter/material.dart';

class ChatBotPage extends StatefulWidget {
  const ChatBotPage({super.key});

  @override
  State<ChatBotPage> createState() => _ChatBotPageState();
}

class _ChatMessage {
  _ChatMessage({required this.text, required this.fromBot});

  final String text;
  final bool fromBot;
}

class _ChatBotPageState extends State<ChatBotPage> {
  final List<_ChatMessage> _messages = [];
  final TextEditingController _inputController = TextEditingController();

  // Simple health questionnaire
  final List<String> _questions = const [
    'How many hours do you sleep per night on average?',
    'How many glasses of water do you drink per day?',
    'How many days per week do you exercise?',
    'Do you smoke? (yes/no)',
    'How many servings of fruits and vegetables do you eat per day?',
  ];

  final Map<int, String> _answers = {};
  int _currentQuestionIndex = 0;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _addBotMessage(
      'Hi, I\'m your Nutrio health buddy 🩺\n'
          'I\'ll ask a few quick questions and then give a simple health summary.',
    );
    _askCurrentQuestion();
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _addBotMessage(String text) {
    setState(() {
      _messages.add(_ChatMessage(text: text, fromBot: true));
    });
  }

  void _addUserMessage(String text) {
    setState(() {
      _messages.add(_ChatMessage(text: text, fromBot: false));
    });
  }

  void _askCurrentQuestion() {
    if (_currentQuestionIndex < _questions.length) {
      _addBotMessage(_questions[_currentQuestionIndex]);
    }
  }

  void _handleSubmit() {
    final input = _inputController.text.trim();
    if (input.isEmpty || _finished) return;

    _inputController.clear();
    _addUserMessage(input);
    _answers[_currentQuestionIndex] = input;

    if (_currentQuestionIndex < _questions.length - 1) {
      _currentQuestionIndex++;
      _askCurrentQuestion();
    } else {
      _finished = true;
      _showResult();
    }
  }

  void _showResult() {
    // Very simple scoring system
    int score = 0;

    // Sleep
    final sleepStr = _answers[0] ?? '0';
    final sleep = int.tryParse(RegExp(r'\d+').stringMatch(sleepStr) ?? '') ?? 0;
    if (sleep >= 7 && sleep <= 9) score++;

    // Water
    final waterStr = _answers[1] ?? '0';
    final water = int.tryParse(RegExp(r'\d+').stringMatch(waterStr) ?? '') ?? 0;
    if (water >= 6) score++;

    // Exercise
    final exerciseStr = _answers[2] ?? '0';
    final exercise = int.tryParse(RegExp(r'\d+').stringMatch(exerciseStr) ?? '') ?? 0;
    if (exercise >= 3) score++;

    // Smoking
    final smokeAns = (_answers[3] ?? '').toLowerCase();
    final smokes = smokeAns.contains('yes') || smokeAns == 'y';
    if (!smokes) score++;

    // Fruits/veggies
    final fvStr = _answers[4] ?? '0';
    final fruitsVeg = int.tryParse(RegExp(r'\d+').stringMatch(fvStr) ?? '') ?? 0;
    if (fruitsVeg >= 3) score++;

    String verdict;
    String details;

    if (score >= 4) {
      verdict = 'Overall you look **quite healthy** 🎉';
      details =
      'Keep it up! Your sleep, hydration and habits are on a solid track.\n'
          'Try to keep this routine consistent over time.';
    } else if (score >= 2) {
      verdict = 'You\'re **on the right track**, but there\'s room to improve 🙂';
      details =
      'Small changes in sleep, water, movement or food quality can make a big difference.\n'
          'Pick 1–2 areas to focus on this week.';
    } else {
      verdict = 'Your answers show **some health risks** ⚠️';
      details =
      'Consider improving sleep, drinking more water, moving more, and avoiding smoking.\n'
          'If you\'re worried about your health, talk to a doctor or nutrition professional.';
    }

    _addBotMessage(
      '$verdict\n\n'
          '$details\n\n'
          'Remember: this is just a simple check, not medical advice.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nutrio Health Check'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final align =
                msg.fromBot ? Alignment.centerLeft : Alignment.centerRight;
                final bubbleColor =
                msg.fromBot ? cs.surfaceVariant : cs.primaryContainer;
                final textColor =
                msg.fromBot ? cs.onSurfaceVariant : cs.onPrimaryContainer;

                return Align(
                  alignment: align,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: bubbleColor,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      msg.text,
                      style: TextStyle(color: textColor),
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          SafeArea(
            top: false,
            child: Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _inputController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _handleSubmit(),
                      decoration: InputDecoration(
                        hintText: _finished
                            ? 'Assessment finished'
                            : 'Type your answer…',
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                      enabled: !_finished,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send_rounded),
                    onPressed: _finished ? null : _handleSubmit,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
