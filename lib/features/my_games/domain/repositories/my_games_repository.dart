import '../../../../core/result/result.dart';
import '../entities/fan_game.dart';

abstract interface class MyGamesRepository {
  /// Games and totals for the signed-in fan (empty for guests).
  Future<Result<MyGames>> getGames();

  /// Creates [game] when its id is null, otherwise updates it.
  Future<Result<FanGame>> save(FanGame game);

  Future<Result<void>> delete(int id);
}
