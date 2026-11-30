import 'package:equatable/equatable.dart';

/// A public app account (anyone can register; separate from admin users).
final class Fan extends Equatable {
  const Fan({
    required this.id,
    required this.name,
    required this.email,
    this.favoritePlayer,
  });

  final int id;
  final String name;
  final String email;

  /// Slug of the player the fan follows, if any.
  final String? favoritePlayer;

  @override
  List<Object?> get props => [id, name, email, favoritePlayer];
}
