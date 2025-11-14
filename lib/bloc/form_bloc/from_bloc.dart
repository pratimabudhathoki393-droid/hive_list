import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ns_devil/bloc/form_bloc/from_event.dart';
import 'package:ns_devil/bloc/form_bloc/from_state.dart';
import 'package:ns_devil/repository/from_repository.dart';

class FormBloc extends Bloc<FormEvent, FormState> {
  final FormRepository repository;

  FormBloc({required this.repository}) : super(FormInitial()) {
    on<SubmitFormEvent>((event, emit) async {
      emit(FormSubmitting());
      try {
        final result = await repository.submitForm(
          name: event.name,
          email: event.email,
          phone: event.phone,
        );
        emit(FormSubmittedSuccess(result));
      } catch (e) {
        emit(FormSubmittedError(e.toString()));
      }
    });
  }
}
