part of 'hogwards_bloc.dart';

sealed class HogwardsState extends Equatable {
  const HogwardsState();

  @override
  List<Object?> get props => [];
}

final class HogwardsInitial extends HogwardsState {}

final class HogwardsLoading extends HogwardsState {
  const HogwardsLoading();
}

final class HogwardsLoaded extends HogwardsState {
  final List<PotterModel> list;

  const HogwardsLoaded({required this.list});

  @override
  List<Object?> get props => [list];
}

final class HogwardsError extends HogwardsState {
  final String message;

  const HogwardsError({required this.message});

  @override
  List<Object?> get props => [message];
}
