import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(CardsRandomApp());
}

class CardsRandomApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CARDS RANDOM',
      debugShowCheckedModeBanner: false,
      home: CardsRandomizer(),
    );
  }
}

class CardsRandomizer extends StatefulWidget {
  @override
  _CardsRandomizerState createState() => _CardsRandomizerState();
}

class _CardsRandomizerState extends State<CardsRandomizer> {
  Timer? _timer;
  bool isShuffling = false;
  bool isCardVisible = false; // чтобы карта появлялась только после старта
  String currentCard = '';
  int secretIndex = 0;

  final List<String> secretCards = [
    'assets/cards/KH.png',
    'assets/cards/JC.png',
    'assets/cards/7S.png',
    'assets/cards/10H.png',
    'assets/cards/AD.png',
  ];

  final List<String> allCards = [
    'assets/cards/2S.png','assets/cards/2H.png','assets/cards/2C.png','assets/cards/2D.png',
    'assets/cards/3S.png','assets/cards/3H.png','assets/cards/3C.png','assets/cards/3D.png',
    'assets/cards/4S.png','assets/cards/4H.png','assets/cards/4C.png','assets/cards/4D.png',
    'assets/cards/5S.png','assets/cards/5H.png','assets/cards/5C.png','assets/cards/5D.png',
    'assets/cards/6S.png','assets/cards/6H.png','assets/cards/6C.png','assets/cards/6D.png',
    'assets/cards/7S.png','assets/cards/7H.png','assets/cards/7C.png','assets/cards/7D.png',
    'assets/cards/8S.png','assets/cards/8H.png','assets/cards/8C.png','assets/cards/8D.png',
    'assets/cards/9S.png','assets/cards/9H.png','assets/cards/9C.png','assets/cards/9D.png',
    'assets/cards/10S.png','assets/cards/10H.png','assets/cards/10C.png','assets/cards/10D.png',
    'assets/cards/JS.png','assets/cards/JH.png','assets/cards/JC.png','assets/cards/JD.png',
    'assets/cards/QS.png','assets/cards/QH.png','assets/cards/QC.png','assets/cards/QD.png',
    'assets/cards/KS.png','assets/cards/KH.png','assets/cards/KC.png','assets/cards/KD.png',
    'assets/cards/AS.png','assets/cards/AH.png','assets/cards/AC.png','assets/cards/AD.png',
  ];

  final AudioPlayer _flipPlayer = AudioPlayer();
  final AudioPlayer _stopPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _flipPlayer.setReleaseMode(ReleaseMode.loop);
  }

  void _startShuffling() async {
    // Создаём новый AudioPlayer для клика, чтобы всегда воспроизводился звук
    final clickPlayer = AudioPlayer();
    await clickPlayer.play(
      AssetSource('sounds/click.mp3'),
      mode: PlayerMode.lowLatency,
    );

    setState(() {
      isShuffling = true;
      isCardVisible = true;
    });

    await _flipPlayer.stop();
    await _flipPlayer.play(AssetSource('sounds/flip.wav'));

    _timer = Timer.periodic(const Duration(milliseconds: 60), (_) {
      setState(() {
        currentCard = (allCards..shuffle()).first;
      });
    });
  }

  void _stopShuffling() async {
    _timer?.cancel();

    setState(() {
      currentCard = secretCards[secretIndex];
      secretIndex = (secretIndex + 1) % secretCards.length;
      isShuffling = false;
    });

    await _flipPlayer.stop();
    await _stopPlayer.stop();
    await _stopPlayer.play(AssetSource('sounds/stop.mp3'));
  }

  void _resetShuffler() {
    _timer?.cancel();
    _flipPlayer.stop();

    setState(() {
      isShuffling = false;
      isCardVisible = false;
      currentCard = '';
    });
  }

  void _startStop() {
    if (isShuffling) {
      _stopShuffling();
    } else {
      _startShuffling();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _flipPlayer.dispose();
    _stopPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/FON.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Center(
                child: (isCardVisible && currentCard.isNotEmpty)
                    ? Image.asset(
                  currentCard,
                  width: 300,
                  height: 450,
                  fit: BoxFit.contain,
                )
                    : const SizedBox(width: 300, height: 450),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 50.0),
              child: GestureDetector(
                onLongPress: _resetShuffler,
                child: ElevatedButton(
                  onPressed: _startStop,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                    textStyle: const TextStyle(fontSize: 24),
                  ),
                  child: Text(isShuffling ? 'Стоп' : 'Начать'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}






















