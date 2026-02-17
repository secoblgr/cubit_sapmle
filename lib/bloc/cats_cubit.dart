import 'package:bloc/bloc.dart';
import 'package:untitled/bloc/cats_repository.dart';
import 'package:untitled/models/cat.dart';

part 'cats_state.dart';

class CatsCubit extends Cubit<CatsState> {
  CatsCubit({required this.repository}) : super(CatsInitial());

  final CatsRepository repository;

  //metodlar vs burda yazılır.
  Future<void> getCats() async {
    try {
      emit(CatsLoading());
      final response = await repository.getCats();
      emit(CatsCompleted(response: response));
    } catch (e) {
      emit(CatsError(message:e.toString()));
    }
  }
}
