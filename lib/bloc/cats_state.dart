part of 'cats_cubit.dart';

abstract class CatsState {
  const CatsState();
}

//burda bütün statelerimiz yazılır.

class CatsInitial extends CatsState {
  const CatsInitial();
}

class CatsLoading extends CatsState {
  const CatsLoading();
}

class CatsCompleted extends CatsState {
  final List<Cat> response;

  CatsCompleted({required this.response});
}

class CatsError extends CatsState {
  final String message;

  CatsError({required this.message});
}
