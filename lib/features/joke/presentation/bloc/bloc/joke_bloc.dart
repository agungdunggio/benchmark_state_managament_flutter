import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:riverpod_state_management_test/features/joke/domain/usecases/get_random_joke_usecase.dart';
import 'joke_event.dart';
import 'joke_state.dart';

class JokeBloc extends Bloc<JokeEvent, JokeState> {
  final GetRandomJokeUseCase getRandomJokeUseCase;

  JokeBloc(this.getRandomJokeUseCase) : super(JokeInitial()) {
    
    on<GetRandomJoke>((event, emit) async {
      emit(JokeLoading());
      
      try {
        final joke = await getRandomJokeUseCase.call(); 
        emit(JokeLoaded(joke));
      } catch (e) {
        emit(JokeError(e.toString()));
      }
    });
    
  }
}