import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mt6_test1/Potter_model.dart';
import 'package:mt6_test1/apiservice.dart';

part 'hogwards_event.dart';
part 'hogwards_state.dart';

class HogwardsBloc extends Bloc<HogwardsEvent, HogwardsState> {
  HogwardsBloc({ApiService? apiService})
    : _apiService = apiService ?? ApiService(),
      super(HogwardsInitial()) {
    on<LoadHogwards>(_onLoadHogwards);
  }

  final ApiService _apiService;

  Future<void> _onLoadHogwards(
    LoadHogwards event,
    Emitter<HogwardsState> emit,
  ) async {
    try {
      emit(const HogwardsLoading());
      final characters = await _apiService.getHogwards();
      emit(HogwardsLoaded(list: characters));
    } catch (error) {
      emit(HogwardsError(message: error.toString()));
    }
  }
}
