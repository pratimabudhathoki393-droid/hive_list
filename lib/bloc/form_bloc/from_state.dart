abstract class FormState {}

class FormInitial extends FormState {}

class FormSubmitting extends FormState {}

class FormSubmittedSuccess extends FormState {
  final Map<String, dynamic> data;
  FormSubmittedSuccess(this.data);
}

class FormSubmittedError extends FormState {
  final String message;
  FormSubmittedError(this.message);
}
