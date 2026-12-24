import 'package:flutter_bloc/flutter_bloc.dart';

class Indexcubit extends Cubit<int> {
  Indexcubit() : super(0);

  void changeIndex(int index) {
    emit(index);
  }
}
