import 'package:flutter/material.dart';

class MoodEntry {
  final String id;
  final DateTime timestamp;
  final String mood;
  final String emoji;
  final String notes;

  MoodEntry({
    required this.id,
    required this.timestamp,
    required this.mood,
    required this.emoji,
    required this.notes,
  });
}

class JournalProvider extends ChangeNotifier {
  final List<MoodEntry> _entries = [
    MoodEntry(
      id: '1',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      mood: 'Inspired',
      emoji: '✨',
      notes: 'Had a breakthrough implementing dynamic themes in Flutter!',
    ),
    MoodEntry(
      id: '2',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      mood: 'Calm',
      emoji: '🧘',
      notes: 'Practiced deep breathing exercises in the afternoon.',
    ),
  ];

  int _totalFocusMinutes = 45;
  int _streakDays = 3;

  List<MoodEntry> get entries => List.unmodifiable(_entries);
  int get totalFocusMinutes => _totalFocusMinutes;
  int get streakDays => _streakDays;

  void addMood(String mood, String emoji, String notes) {
    final newEntry = MoodEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      timestamp: DateTime.now(),
      mood: mood,
      emoji: emoji,
      notes: notes,
    );
    _entries.insert(0, newEntry);
    notifyListeners();
  }

  void addFocusMinutes(int minutes) {
    _totalFocusMinutes += minutes;
    notifyListeners();
  }

  void incrementStreak() {
    _streakDays += 1;
    notifyListeners();
  }
}
