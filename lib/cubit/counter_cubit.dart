import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const CounterInitial());

  void increment() => emit(CounterValue(state.count + 1));

  void decrement() => emit(CounterValue(state.count - 1));

  void reset() => emit(const CounterInitial());
}
