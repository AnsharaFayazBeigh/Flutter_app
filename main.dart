import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'dart:async';

void main() {
  runApp(MeditationApp());
}

class MeditationApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meditation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'Arial',
      ),
      home: MeditationHome(),
    );
  }
}

class MeditationHome extends StatefulWidget {
  @override
  _MeditationHomeState createState() => _MeditationHomeState();
}

class _MeditationHomeState extends State<MeditationHome> with SingleTickerProviderStateMixin {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlayingOcean = false;
  bool isPlayingRain = false;

  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool isBreathing = false;

  // Timer variables
  int _seconds = 0;
  Timer? _timer;
  bool _isTimerRunning = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(seconds: 8),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.6, end: 0.9).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  void _toggleBreathing() {
    setState(() {
      isBreathing = !isBreathing;
      if (isBreathing) {
        _animationController.repeat(reverse: true);
        _startTimer();
      } else {
        _animationController.stop();
        _animationController.reset();
        _stopTimer();
      }
    });
  }

  void _startTimer() {
    _isTimerRunning = true;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _seconds++;
      });
    });
  }

  void _stopTimer() {
    _isTimerRunning = false;
    _timer?.cancel();
  }

  void _resetTimer() {
    _stopTimer();
    setState(() {
      _seconds = 0;
      isBreathing = false;
    });
    _animationController.stop();
    _animationController.reset();
  }

  String _formatTime(int seconds) {
    int mins = seconds ~/ 60;
    int secs = seconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF000000),
              Color(0xFF1a1a1a),
              Color(0xFF0d0d0d),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top - MediaQuery.of(context).padding.bottom,
              ),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    SizedBox(height: 30),

                    // Title
                    Text(
                      'M E D I T A T I O N',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w300,
                        color: Color(0xFFD4AF37),
                        letterSpacing: 4,
                      ),
                    ),

                    SizedBox(height: 30),

                    // Timer Display
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xFFD4AF37).withOpacity(0.3),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        _formatTime(_seconds),
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.w300,
                          color: Color(0xFFD4AF37),
                          letterSpacing: 2,
                        ),
                      ),
                    ),

                    SizedBox(height: 15),

                    // Breathing instruction
                    AnimatedBuilder(
                      animation: _animationController,
                      builder: (context, child) {
                        return Text(
                          isBreathing
                              ? (_animationController.value < 0.5 ? 'Breathe In...' : 'Breathe Out...')
                              : 'Tap Circle to Begin',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w300,
                            color: Color(0xFFD4AF37).withOpacity(0.7),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 30),

                    // Breathing Circle Animation
                    GestureDetector(
                      onTap: _toggleBreathing,
                      child: AnimatedBuilder(
                        animation: _scaleAnimation,
                        builder: (context, child) {
                          return Container(
                            width: 140 * _scaleAnimation.value,
                            height: 140 * _scaleAnimation.value,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  Color(0xFFD4AF37).withOpacity(0.8),
                                  Color(0xFFD4AF37).withOpacity(0.4),
                                  Color(0xFFD4AF37).withOpacity(0.1),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xFFD4AF37).withOpacity(0.4),
                                  blurRadius: 40,
                                  spreadRadius: 10,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    SizedBox(height: 20),

                    // Reset Button
                    Container(
                      height: 30,
                      child: _seconds > 0
                          ? TextButton(
                        onPressed: _resetTimer,
                        child: Text(
                          'Reset Timer',
                          style: TextStyle(
                            color: Color(0xFFD4AF37).withOpacity(0.6),
                            fontSize: 13,
                          ),
                        ),
                      )
                          : SizedBox.shrink(),
                    ),

                    Spacer(),

                    // Professional Meditation Logo
                    Container(
                      width: 100,
                      height: 100,
                      child: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                          Color(0xFFD4AF37),
                          BlendMode.srcIn,
                        ),
                        child: Image.asset(
                          'assets/images/meditation_logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    // Sound Selection
                    Text(
                      'Ambient Sounds',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                        color: Color(0xFFD4AF37).withOpacity(0.5),
                        letterSpacing: 2,
                      ),
                    ),

                    SizedBox(height: 15),

                    // Sound Buttons
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildSoundButton(
                            icon: '🌊',
                            label: 'Ocean',
                            isPlaying: isPlayingOcean,
                            onTap: () async {
                              if (isPlayingOcean) {
                                await _audioPlayer.stop();
                                setState(() {
                                  isPlayingOcean = false;
                                });
                              } else {
                                await _audioPlayer.stop();
                                await _audioPlayer.play(AssetSource('sounds/ocean.mp3'));
                                await _audioPlayer.setReleaseMode(ReleaseMode.loop);
                                setState(() {
                                  isPlayingOcean = true;
                                  isPlayingRain = false;
                                });
                              }
                            },
                          ),

                          _buildSoundButton(
                            icon: '🌧️',
                            label: 'Rain',
                            isPlaying: isPlayingRain,
                            onTap: () async {
                              if (isPlayingRain) {
                                await _audioPlayer.stop();
                                setState(() {
                                  isPlayingRain = false;
                                });
                              } else {
                                await _audioPlayer.stop();
                                await _audioPlayer.play(AssetSource('sounds/rain.mp3'));
                                await _audioPlayer.setReleaseMode(ReleaseMode.loop);
                                setState(() {
                                  isPlayingRain = true;
                                  isPlayingOcean = false;
                                });
                              }
                            },
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSoundButton({
    required String icon,
    required String label,
    required bool isPlaying,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isPlaying
              ? Color(0xFFD4AF37).withOpacity(0.15)
              : Colors.white.withOpacity(0.03),
          border: Border.all(
            color: isPlaying
                ? Color(0xFFD4AF37)
                : Color(0xFFD4AF37).withOpacity(0.3),
            width: 2,
          ),
          boxShadow: isPlaying
              ? [
            BoxShadow(
              color: Color(0xFFD4AF37).withOpacity(0.3),
              blurRadius: 20,
              spreadRadius: 3,
            ),
          ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              icon,
              style: TextStyle(fontSize: 32),
            ),
            SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w300,
                color: isPlaying
                    ? Color(0xFFD4AF37)
                    : Color(0xFFD4AF37).withOpacity(0.6),
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animationController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }
}