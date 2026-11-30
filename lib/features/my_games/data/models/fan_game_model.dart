import '../../../../core/utils/json_parsing.dart';
import '../../domain/entities/fan_game.dart';

abstract final class FanGameModel {
  static FanGame fromJson(dynamic json) {
    final m = asMap(json);
    return FanGame(
      id: asIntOrNull(m['id']),
      playedOn: asString(m['played_on']),
      opponent: asNonEmptyStringOrNull(m['opponent']),
      teamScore: asInt(m['team_score']),
      opponentScore: asInt(m['opponent_score']),
      goals: asInt(m['goals']),
      assists: asInt(m['assists']),
      notes: asNonEmptyStringOrNull(m['notes']),
    );
  }

  static Json toJson(FanGame g) => {
    'played_on': g.playedOn,
    'opponent': g.opponent,
    'team_score': g.teamScore,
    'opponent_score': g.opponentScore,
    'goals': g.goals,
    'assists': g.assists,
    'notes': g.notes,
  };

  static MyGames listFromJson(dynamic body) {
    final s = asMap(asMap(asMap(body)['meta'])['stats']);
    return MyGames(
      games: asMapList(dataOf(body)).map(fromJson).toList(growable: false),
      stats: GameStats(
        played: asInt(s['played']),
        wins: asInt(s['wins']),
        draws: asInt(s['draws']),
        losses: asInt(s['losses']),
        goals: asInt(s['goals']),
        assists: asInt(s['assists']),
        goalsPerGame: asDouble(s['goals_per_game']),
        winPct: asInt(s['win_pct']),
      ),
    );
  }
}
