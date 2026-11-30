import '../../../../core/result/result.dart';
import '../entities/fan_game.dart';
import '../repositories/my_games_repository.dart';

class GetMyGames {
  const GetMyGames(this._repository);
  final MyGamesRepository _repository;

  Future<Result<MyGames>> call() => _repository.getGames();
}

class SaveMyGame {
  const SaveMyGame(this._repository);
  final MyGamesRepository _repository;

  Future<Result<FanGame>> call(FanGame game) => _repository.save(game);
}

class DeleteMyGame {
  const DeleteMyGame(this._repository);
  final MyGamesRepository _repository;

  Future<Result<void>> call(int id) => _repository.delete(id);
}
