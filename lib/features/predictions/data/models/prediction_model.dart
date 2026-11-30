import '../../../../core/utils/json_parsing.dart';
import '../../../fixtures/data/models/fixture_model.dart';
import '../../domain/entities/prediction.dart';

abstract final class PredictionModel {
  static Prediction fromJson(dynamic json) {
    final m = asMap(json);
    return Prediction(
      fixture: FixtureModel.fromJson(m['fixture']),
      us: asInt(m['us']),
      them: asInt(m['them']),
      points: asIntOrNull(m['points']),
      status: PredictionStatus.parse(asStringOrNull(m['status'])),
    );
  }

  static MyPredictions mineFromJson(dynamic body) => MyPredictions(
    items: asMapList(dataOf(body)).map(fromJson).toList(growable: false),
    totalPoints: asInt(asMap(asMap(body)['meta'])['total_points']),
  );

  static List<LeaderboardEntry> leaderboardFromJson(dynamic body) => [
    for (final r in asMapList(dataOf(body)))
      LeaderboardEntry(
        rank: asInt(r['rank']),
        fanId: asInt(r['fan_id']),
        name: asString(r['name']),
        points: asInt(r['points']),
        exact: asInt(r['exact']),
        scored: asInt(r['scored']),
      ),
  ];
}
