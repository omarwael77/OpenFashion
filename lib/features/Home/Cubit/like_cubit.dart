import 'package:flutter_bloc/flutter_bloc.dart';

class LikeCubit extends Cubit<bool> {
  LikeCubit():super(false);

  void Change(){
    emit(!state);
  }
} 