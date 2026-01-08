import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int>{

  CounterCubit() : super(0);

  ///events
  void incrementEvent(){
    emit(state+1);
  }

  void decrementEvent(){
    if(state>0){
      emit(state-1);
    }
  }

}