import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Pitch-side match clock + scoreboard for any pickup game.
final class MatchTimerState extends Equatable {
  const MatchTimerState({
    this.accumulatedMs = 0,
    this.runningSinceMs,
    this.home = 0,
    this.away = 0,
    this.halfMinutes = defaultHalf,
  });

  static const int defaultHalf = 20;
  static const List<int> halfOptions = [10, 15, 20, 25, 45];

  final int accumulatedMs;

  /// Device time the clock was (re)started; null while paused.
  final int? runningSinceMs;
  final int home;
  final int away;
  final int halfMinutes;

  bool get isRunning => runningSinceMs != null;
  bool get isPristine =>
      accumulatedMs == 0 && !isRunning && home == 0 && away == 0;

  int elapsedMs(int nowMs) =>
      accumulatedMs + (runningSinceMs == null ? 0 : nowMs - runningSinceMs!);

  /// True once the elapsed time passes one half.
  bool halfReached(int nowMs) =>
      elapsedMs(nowMs) >= halfMinutes * Duration.millisecondsPerMinute;

  MatchTimerState copyWith({
    int? accumulatedMs,
    int? Function()? runningSinceMs,
    int? home,
    int? away,
    int? halfMinutes,
  }) => MatchTimerState(
    accumulatedMs: accumulatedMs ?? this.accumulatedMs,
    runningSinceMs: runningSinceMs != null
        ? runningSinceMs()
        : this.runningSinceMs,
    home: home ?? this.home,
    away: away ?? this.away,
    halfMinutes: halfMinutes ?? this.halfMinutes,
  );

  @override
  List<Object?> get props => [
    accumulatedMs,
    runningSinceMs,
    home,
    away,
    halfMinutes,
  ];
}

class MatchTimerCubit extends Cubit<MatchTimerState> {
  MatchTimerCubit({int Function()? now})
    : _now = now ?? (() => DateTime.now().millisecondsSinceEpoch),
      super(const MatchTimerState());

  final int Function() _now;

  int nowMs() => _now();

  void toggle() {
    final now = _now();
    emit(
      state.isRunning
          ? state.copyWith(
              accumulatedMs: state.elapsedMs(now),
              runningSinceMs: () => null,
            )
          : state.copyWith(runningSinceMs: () => now),
    );
  }

  void goal({required bool home, int delta = 1}) {
    final value = (home ? state.home : state.away) + delta;
    if (value < 0) return;
    emit(home ? state.copyWith(home: value) : state.copyWith(away: value));
  }

  void setHalf(int minutes) => emit(state.copyWith(halfMinutes: minutes));

  void reset() => emit(MatchTimerState(halfMinutes: state.halfMinutes));
}
