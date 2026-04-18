import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int> {
  CounterCubit() : super(0);

  void incre() {
    emit(state + 1);
  }

  void reset() {
    emit(0);
  }

  void decre() {
    emit(state - 1);
  }

}
