import 'package:equatable/equatable.dart';

import '../../../fixtures/domain/entities/fixture.dart';

enum PredictionStatus {
  pending,
  exact,
  outcome,
  miss;

  static PredictionStatus parse(String? v) => PredictionStatus.values
      .firstWhere((s) => s.name == v, orElse: () => pending);
}

/// A fan's predicted score for one fixture.
final class Prediction extends Equatable {
  const Prediction({
    required this.fixture,
    required this.us,
    required this.them,
    this.points,
    this.status = PredictionStatus.pending,
  });

  final Fixture fixture;
  final int us;
  final int them;

  /// null while the fixture has no final score.
  final int? points;
  final PredictionStatus status;

  @override
  List<Object?> get props => [fixture, us, them, points, status];
}

final class MyPredictions extends Equatable {
  const MyPredictions({this.items = const [], this.totalPoints = 0});

  final List<Prediction> items;
  final int totalPoints;

  Prediction? forFixture(int fixtureId) =>
      items.where((p) => p.fixture.id == fixtureId).firstOrNull;

  @override
  List<Object?> get props => [items, totalPoints];
}

final class LeaderboardEntry extends Equatable {
  const LeaderboardEntry({
    required this.rank,
    required this.fanId,
    required this.name,
    required this.points,
    this.exact = 0,
    this.scored = 0,
  });

  final int rank;
  final int fanId;
  final String name;
  final int points;

  /// Exact-score hits and number of scored predictions.
  final int exact;
  final int scored;

  @override
  List<Object?> get props => [rank, fanId, name, points, exact, scored];
}
