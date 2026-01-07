import 'package:flutter/material.dart';

class ReadingStats {
  final int wordsReadToday;
  final int wordsReadThisWeek;
  final int wordsReadThisMonth;
  final int totalWordsRead;
  final int averageWPM;
  final int streakDays;
  final int readingTimeMinutes;
  final String userName;
  final String league;
  final int currentRank;
  final List<Achievement> achievements;
  final List<int> last7DaysActivity;

  ReadingStats({
    required this.wordsReadToday,
    required this.wordsReadThisWeek,
    required this.wordsReadThisMonth,
    required this.totalWordsRead,
    required this.averageWPM,
    required this.streakDays,
    required this.readingTimeMinutes,
    required this.userName,
    required this.league,
    required this.currentRank,
    required this.achievements,
    required this.last7DaysActivity,
  });
}

class Achievement {
  final String id;
  final String title;
  final String icon;
  final bool isUnlocked;
  final String description;

  Achievement({
    required this.id,
    required this.title,
    required this.icon,
    required this.isUnlocked,
    required this.description,
  });
}

class LeaderboardEntry {
  final int rank;
  final String name;
  final int wordsRead;
  final String avatarUrl;
  final bool isCurrentUser;

  LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.wordsRead,
    this.avatarUrl = '',
    this.isCurrentUser = false,
  });
}

class MockData {
  static ReadingStats getUserStats() {
    return ReadingStats(
      userName: 'Usuário Demo',
      league: 'Liga Ouro',
      currentRank: 42,
      wordsReadToday: 2450,
      wordsReadThisWeek: 15680,
      wordsReadThisMonth: 58920,
      totalWordsRead: 125340,
      averageWPM: 320,
      streakDays: 7,
      readingTimeMinutes: 45,
      achievements: _getAchievements(),
      last7DaysActivity: [1200, 2300, 1800, 2450, 2100, 1950, 2450],
    );
  }

  static List<Achievement> _getAchievements() {
    return [
      Achievement(
        id: 'iniciante',
        title: 'Iniciante',
        icon: '🌟',
        isUnlocked: true,
        description: 'Complete sua primeira leitura',
      ),
      Achievement(
        id: 'veloz',
        title: 'Veloz',
        icon: '⚡',
        isUnlocked: true,
        description: 'Leia a 400 WPM ou mais',
      ),
      Achievement(
        id: 'sequencia_7',
        title: 'Sequência 7',
        icon: '🔥',
        isUnlocked: true,
        description: 'Leia por 7 dias consecutivos',
      ),
      Achievement(
        id: '10k_palavras',
        title: '10k Palavras',
        icon: '📚',
        isUnlocked: true,
        description: 'Leia 10.000 palavras',
      ),
      Achievement(
        id: 'top_100',
        title: 'Top 100',
        icon: '🏆',
        isUnlocked: false,
        description: 'Entre no Top 100 do ranking',
      ),
      Achievement(
        id: 'expert',
        title: 'Expert',
        icon: '👑',
        isUnlocked: false,
        description: 'Leia a 800 WPM ou mais',
      ),
    ];
  }

  static List<LeaderboardEntry> getLeaderboard(String period) {
    final baseData = {
      'Dia': [
        LeaderboardEntry(rank: 1, name: 'Carlos Mendes', wordsRead: 8500),
        LeaderboardEntry(rank: 2, name: 'Ana Silva', wordsRead: 7200),
        LeaderboardEntry(rank: 3, name: 'Fernando Lima', wordsRead: 6800),
        LeaderboardEntry(rank: 4, name: 'Beatriz Costa', wordsRead: 6200),
        LeaderboardEntry(rank: 5, name: 'Pedro Santos', wordsRead: 5900),
      ],
      'Semana': [
        LeaderboardEntry(rank: 1, name: 'Carlos Mendes', wordsRead: 45200),
        LeaderboardEntry(rank: 2, name: 'Ana Silva', wordsRead: 42900),
        LeaderboardEntry(rank: 3, name: 'Fernando Lima', wordsRead: 38500),
        LeaderboardEntry(rank: 4, name: 'Beatriz Costa', wordsRead: 35700),
        LeaderboardEntry(rank: 5, name: 'Pedro Santos', wordsRead: 32400),
      ],
      'Mês': [
        LeaderboardEntry(rank: 1, name: 'Carlos Mendes', wordsRead: 182000),
        LeaderboardEntry(rank: 2, name: 'Ana Silva', wordsRead: 175500),
        LeaderboardEntry(rank: 3, name: 'Fernando Lima', wordsRead: 168900),
        LeaderboardEntry(rank: 4, name: 'Beatriz Costa', wordsRead: 154200),
        LeaderboardEntry(rank: 5, name: 'Pedro Santos', wordsRead: 148700),
      ],
    };

    final topList = baseData[period] ?? baseData['Semana']!;
    
    final additionalEntries = List.generate(37, (index) {
      final rank = index + 6;
      return LeaderboardEntry(
        rank: rank,
        name: 'Usuário ${rank}',
        wordsRead: (topList.last.wordsRead * 0.9 - (index * 1000)).round(),
        isCurrentUser: rank == 42,
      );
    });

    return [...topList, ...additionalEntries];
  }

  static List<String> getDaysOfWeek() {
    return ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
  }
}
