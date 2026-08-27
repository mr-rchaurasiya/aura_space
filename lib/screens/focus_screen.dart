import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_provider.dart';
import '../state/journal_provider.dart';
import '../widgets/circular_timer.dart';
import '../widgets/glass_card.dart';

class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> with SingleTickerProviderStateMixin {
  Timer? _timer;
  int _totalSeconds = 1500; // 25 minutes default
  int _secondsRemaining = 1500;
  bool _isRunning = false;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  void _startTimer() {
    if (_isRunning) return;

    setState(() {
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        _sessionCompleted();
      }
    });
  }

  void _pauseTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _secondsRemaining = _totalSeconds;
    });
  }

  void _setPreset(int minutes) {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _totalSeconds = minutes * 60;
      _secondsRemaining = _totalSeconds;
    });
  }

  void _sessionCompleted() {
    _timer?.cancel();
    final focusMinutes = _totalSeconds ~/ 60;

    Provider.of<JournalProvider>(context, listen: false)
        .addFocusMinutes(focusMinutes);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Wonderful! You completed $focusMinutes minutes of deep focus. 🧘',
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.teal.shade800,
        behavior: SnackBarBehavior.floating,
      ),
    );

    setState(() {
      _isRunning = false;
      _secondsRemaining = _totalSeconds;
    });
  }

  String _formatTime() {
    final minutes = _secondsRemaining ~/ 60;
    final seconds = _secondsRemaining % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final auraTheme = Provider.of<ThemeProvider>(context).currentTheme;
    final progress = _secondsRemaining / _totalSeconds;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      child: Column(
        children: [
          // Header title
          const Text(
            'Focus Space',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Immerse yourself in silence and clarity.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 54),

          // Central Breathing Timer
          ScaleTransition(
            scale: _isRunning ? _pulseAnimation : const AlwaysStoppedAnimation(1.0),
            child: CircularTimer(
              progress: progress,
              timeText: _formatTime(),
              accentColor: auraTheme.accentColor,
              subtitle: _isRunning ? 'BREATHE' : 'BE STILL',
            ),
          ),
          const SizedBox(height: 54),

          // Presets row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildPresetButton(25, 'Focus'),
              const SizedBox(width: 12),
              _buildPresetButton(15, 'Meditate'),
              const SizedBox(width: 12),
              _buildPresetButton(5, 'Rest'),
            ],
          ),
          const SizedBox(height: 48),

          // Control buttons (Play, Pause, Reset)
          GlassCard(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: _resetTimer,
                  icon: const Icon(Icons.refresh, color: Colors.white, size: 28),
                  tooltip: 'Reset',
                ),
                const SizedBox(width: 24),
                FloatingActionButton(
                  onPressed: _isRunning ? _pauseTimer : _startTimer,
                  backgroundColor: auraTheme.accentColor,
                  shape: const CircleBorder(),
                  child: Icon(
                    _isRunning ? Icons.pause : Icons.play_arrow,
                    color: Colors.black,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 24),
                IconButton(
                  onPressed: _isRunning ? _pauseTimer : null,
                  icon: Icon(
                    Icons.pause_circle_outline,
                    color: _isRunning ? Colors.white : Colors.white.withValues(alpha: 0.3),
                    size: 28,
                  ),
                  tooltip: 'Pause',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPresetButton(int minutes, String label) {
    final isSelected = _totalSeconds == minutes * 60;
    final auraTheme = Provider.of<ThemeProvider>(context).currentTheme;

    return GestureDetector(
      onTap: () => _setPreset(minutes),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? auraTheme.accentColor.withValues(alpha: 0.2) : Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? auraTheme.accentColor : Colors.white.withValues(alpha: 0.08),
            width: 1.2,
          ),
        ),
        child: Text(
          '$minutes m\n$label',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? auraTheme.accentColor : Colors.white.withValues(alpha: 0.7),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 12,
            height: 1.3,
          ),
        ),
      ),
    );
  }
}
