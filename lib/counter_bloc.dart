import 'package:bloc/bloc.dart';

// Events
abstract class CounterEvent {}
class Increment extends CounterEvent {}

// States
class CounterState {
  final int counter;
  CounterState(this.counter);
}

// Bloc
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(0));

  @override
  Stream<CounterState> mapEventToState(CounterEvent event) async* {
    if (event is Increment) {
      yield CounterState(state.counter + 1);
    }
  }
}