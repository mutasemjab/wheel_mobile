import '../../../../core/utils/json_parsing.dart';
import '../../domain/entities/fan.dart';

abstract final class FanModel {
  static Fan fromJson(dynamic json) {
    final m = asMap(json);
    return Fan(
      id: asInt(m['id']),
      name: asString(m['name']),
      email: asString(m['email']),
      favoritePlayer: asNonEmptyStringOrNull(m['favorite_player']),
    );
  }

  static Json toJson(Fan fan) => {
    'id': fan.id,
    'name': fan.name,
    'email': fan.email,
    'favorite_player': fan.favoritePlayer,
  };
}
