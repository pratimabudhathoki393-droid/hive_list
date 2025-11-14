abstract class FormEvent {}

class SubmitFormEvent extends FormEvent {
  final String name;
  final String email;
  final String phone;

  SubmitFormEvent({
    required this.name,
    required this.email,
    required this.phone,
  });
}
