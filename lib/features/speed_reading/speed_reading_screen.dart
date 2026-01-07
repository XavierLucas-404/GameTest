import 'package:flutter/material.dart';
import 'speed_reading_controller.dart';

class SpeedReadingScreen extends StatefulWidget {
  const SpeedReadingScreen({super.key});

  @override
  State<SpeedReadingScreen> createState() => _SpeedReadingScreenState();
}

class _SpeedReadingScreenState extends State<SpeedReadingScreen> {
  late SpeedReadingController _controller;

  final String _sampleText = '''
A leitura rápida é uma habilidade que pode ser desenvolvida com prática e técnica adequada. O método RSVP apresenta palavras uma de cada vez no centro da sua visão, eliminando a necessidade de movimentos oculares e permitindo que você processe informações mais rapidamente. Estudos mostram que a pessoa média lê entre 200 e 250 palavras por minuto. Com treino, é possível aumentar essa velocidade para 400-600 palavras por minuto.
''';

  @override
  void initState() {
    super.initState();
    _controller = SpeedReadingController();
    _controller.loadText(_sampleText);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leitura Rápida'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, child) {
          return Column(
            children: [
              LinearProgressIndicator(
                value: _controller.progress,
                minHeight: 4,
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Palavra ${_controller.currentWordIndex + 1}/${_controller.words.length}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const Text(' • '),
                    Text(
                      '${_controller.totalWordsRead} palavras lidas',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 2,
                        width: 4,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: 20),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Text(
                          _controller.currentWord,
                          key: ValueKey(_controller.currentWordIndex),
                          style: const TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        height: 2,
                        width: 4,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'Velocidade: ${_controller.wpm} WPM',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: _controller.decreaseWPM,
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        IconButton(
                          onPressed: _controller.increaseWPM,
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                    Slider(
                      value: _controller.wpm.toDouble(),
                      min: 50,
                      max: 1000,
                      divisions: 19,
                      label: '${_controller.wpm} WPM',
                      onChanged: (value) {
                        _controller.setWPM(value.round());
                      },
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        ChoiceChip(
                          label: const Text('Lento (150)'),
                          selected: _controller.wpm == 150,
                          onSelected: (_) => _controller.setWPM(150),
                        ),
                        ChoiceChip(
                          label: const Text('Normal (250)'),
                          selected: _controller.wpm == 250,
                          onSelected: (_) => _controller.setWPM(250),
                        ),
                        ChoiceChip(
                          label: const Text('Rápido (400)'),
                          selected: _controller.wpm == 400,
                          onSelected: (_) => _controller.setWPM(400),
                        ),
                        ChoiceChip(
                          label: const Text('Muito Rápido (600)'),
                          selected: _controller.wpm == 600,
                          onSelected: (_) => _controller.setWPM(600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: _controller.hasPrevious
                              ? _controller.previousWord
                              : null,
                          icon: const Icon(Icons.skip_previous),
                          iconSize: 32,
                        ),
                        const SizedBox(width: 16),
                        FloatingActionButton.large(
                          onPressed: () {
                            if (_controller.isPlaying) {
                              _controller.pause();
                            } else {
                              _controller.play();
                            }
                          },
                          child: Icon(
                            _controller.isPlaying
                                ? Icons.pause
                                : Icons.play_arrow,
                            size: 36,
                          ),
                        ),
                        const SizedBox(width: 16),
                        IconButton(
                          onPressed:
                              _controller.hasNext ? _controller.nextWord : null,
                          icon: const Icon(Icons.skip_next),
                          iconSize: 32,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
