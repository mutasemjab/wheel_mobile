import '../../../../core/bloc/data_cubit.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/player.dart';
import '../../domain/usecases/get_players.dart';

/// `GET /players` for screens that pick players (comparison, favourite player).
class PlayersListCubit extends DataCubit<List<Player>> {
  PlayersListCubit(this._getPlayers, {super.refreshTrigger});

  final GetPlayers _getPlayers;

  @override
  Future<Result<List<Player>>> fetch({required bool fromCache}) =>
      _getPlayers(fromCache: fromCache);
}
