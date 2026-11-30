import 'package:flutter_test/flutter_test.dart';
import 'package:wheel_mobile/core/entities/enums.dart';
import 'package:wheel_mobile/features/account/data/models/fan_model.dart';
import 'package:wheel_mobile/features/fixtures/data/models/fixture_model.dart';
import 'package:wheel_mobile/features/my_games/data/models/fan_game_model.dart';
import 'package:wheel_mobile/features/news/data/models/post_model.dart';
import 'package:wheel_mobile/features/predictions/data/models/prediction_model.dart';
import 'package:wheel_mobile/features/predictions/domain/entities/prediction.dart';

import '../../helpers/fixtures.dart';

void main() {
  test('fan profile', () {
    final fan = FanModel.fromJson(fixtureData('account_me'));

    expect(fan.name, 'مشجع');
    expect(fan.email, 'fan@example.com');
    expect(fan.favoritePlayer, 'hassan');
    expect(FanModel.fromJson(FanModel.toJson(fan)), fan);
  });

  test('my predictions: pending and scored, with total points', () {
    final mine = PredictionModel.mineFromJson(
      fixtureBody('account_predictions'),
    );

    expect(mine.totalPoints, 3);
    final pending = mine.items.first;
    expect(pending.status, PredictionStatus.pending);
    expect(pending.points, isNull);
    expect(pending.fixture.acceptsPredictions, isTrue);
    final scored = mine.items.last;
    expect(scored.status, PredictionStatus.exact);
    expect(scored.points, 3);
    expect(scored.fixture.hasResult, isTrue);
    expect(scored.fixture.resultUs, 2);
    expect(mine.forFixture(scored.fixture.id), scored);
  });

  test('prediction leaderboard', () {
    final rows = PredictionModel.leaderboardFromJson(
      fixtureBody('predictions_leaderboard'),
    );

    expect(rows.single.rank, 1);
    expect(rows.single.points, 3);
    expect(rows.single.exact, 1);
  });

  test('personal games with totals', () {
    final mine = FanGameModel.listFromJson(fixtureBody('account_games'));

    expect(mine.games, hasLength(2));
    expect(mine.games.first.result, MatchResult.win);
    expect(mine.games.last.result, MatchResult.draw);
    expect(mine.games.last.opponent, isNull);
    expect(mine.stats.played, 2);
    expect(mine.stats.winPct, 50);
    expect(mine.stats.goalsPerGame, 1);
  });

  test('a game serialises to the API body', () {
    final game = FanGameModel.listFromJson(
      fixtureBody('account_games'),
    ).games.first;

    expect(FanGameModel.toJson(game), {
      'played_on': game.playedOn,
      'opponent': 'الجيران',
      'team_score': 5,
      'opponent_score': 3,
      'goals': 2,
      'assists': 1,
      'notes': 'ملعب خماسي',
    });
  });

  test('saved posts', () {
    final posts = PostSummaryModel.listFromJson(
      fixtureList('account_saved_posts'),
    );

    expect(posts.single.slug, 'offside-explained');
  });

  test('fixtures carry the prediction window', () {
    final data = FixtureModel.dataFromJson(fixtureData('fixtures'));

    expect(data.upcoming.first.acceptsPredictions, isTrue);
    expect(data.upcoming.first.hasResult, isFalse);
  });
}
