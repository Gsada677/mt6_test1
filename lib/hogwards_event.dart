part of 'hogwards_bloc.dart';

sealed class HogwardsEvent extends Equatable {
  const HogwardsEvent();

  @override
  List<Object?> get props => [];
}

final class LoadHogwards extends HogwardsEvent {
  const LoadHogwards();
}
