import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class UserProgress {
  const UserProgress({
    this.xp = 0,
    this.matchRoundsCompleted = 0,
    this.bestMatchScore = 0,
    this.bestQuizScores = const {},
    this.viewedCountries = const [],
    this.unlockedBadges = const [],
  });

  final int xp;
  final int matchRoundsCompleted;
  final int bestMatchScore;
  final Map<String, int> bestQuizScores;
  final List<String> viewedCountries;
  final List<String> unlockedBadges;

  Map<String, dynamic> toJson() => {
        'xp': xp,
        'matchRoundsCompleted': matchRoundsCompleted,
        'bestMatchScore': bestMatchScore,
        'bestQuizScores': bestQuizScores,
        'viewedCountries': viewedCountries,
        'unlockedBadges': unlockedBadges,
      };

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    final rawQuiz = json['bestQuizScores'] as Map<String, dynamic>? ?? {};
    return UserProgress(
      xp: json['xp'] as int? ?? 0,
      matchRoundsCompleted: json['matchRoundsCompleted'] as int? ?? 0,
      bestMatchScore: json['bestMatchScore'] as int? ?? 0,
      bestQuizScores: rawQuiz.map((k, v) => MapEntry(k, (v as num).toInt())),
      viewedCountries:
          (json['viewedCountries'] as List<dynamic>? ?? []).cast<String>(),
      unlockedBadges:
          (json['unlockedBadges'] as List<dynamic>? ?? []).cast<String>(),
    );
  }
}

class ProgressService {
  ProgressService({SharedPreferences? prefs}) : this._(prefs);
  ProgressService._(this._prefs);

  static const String storageKey = 'matchiva_user_progress_v1';

  SharedPreferences? _prefs;

  Future<SharedPreferences> _getPrefs() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<UserProgress> loadProgress() async {
    final prefs = await _getPrefs();
    final raw = prefs.getString(storageKey);
    if (raw == null || raw.isEmpty) return const UserProgress();
    return UserProgress.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveProgress(UserProgress progress) async {
    final prefs = await _getPrefs();
    await prefs.setString(storageKey, jsonEncode(progress.toJson()));
  }

  Future<UserProgress> addXp(int amount) async {
    final current = await loadProgress();
    final updated = UserProgress(
      xp: current.xp + amount,
      matchRoundsCompleted: current.matchRoundsCompleted,
      bestMatchScore: current.bestMatchScore,
      bestQuizScores: current.bestQuizScores,
      viewedCountries: current.viewedCountries,
      unlockedBadges: current.unlockedBadges,
    );
    await saveProgress(updated);
    return updated;
  }

  Future<UserProgress> recordQuizScore({
    required String difficulty,
    required int score,
  }) async {
    final current = await loadProgress();
    final updatedScores = Map<String, int>.from(current.bestQuizScores);
    final prev = updatedScores[difficulty] ?? 0;
    if (score > prev) updatedScores[difficulty] = score;

    final updated = UserProgress(
      xp: current.xp + (score * 20),
      matchRoundsCompleted: current.matchRoundsCompleted,
      bestMatchScore: current.bestMatchScore,
      bestQuizScores: updatedScores,
      viewedCountries: current.viewedCountries,
      unlockedBadges: current.unlockedBadges,
    );
    await saveProgress(updated);
    return updated;
  }

  Future<UserProgress> recordMatchGame({required int score}) async {
    final current = await loadProgress();
    final updated = UserProgress(
      xp: current.xp + 50,
      matchRoundsCompleted: current.matchRoundsCompleted + 1,
      bestMatchScore:
          score > current.bestMatchScore ? score : current.bestMatchScore,
      bestQuizScores: current.bestQuizScores,
      viewedCountries: current.viewedCountries,
      unlockedBadges: current.unlockedBadges,
    );
    await saveProgress(updated);
    return updated;
  }

  Future<UserProgress> markCountryViewed(String country) async {
    final current = await loadProgress();
    if (current.viewedCountries.contains(country)) return current;
    final updated = UserProgress(
      xp: current.xp + 10,
      matchRoundsCompleted: current.matchRoundsCompleted,
      bestMatchScore: current.bestMatchScore,
      bestQuizScores: current.bestQuizScores,
      viewedCountries: [...current.viewedCountries, country],
      unlockedBadges: current.unlockedBadges,
    );
    await saveProgress(updated);
    return updated;
  }

  Future<void> resetProgress() async {
    final prefs = await _getPrefs();
    await prefs.remove(storageKey);
  }
}
