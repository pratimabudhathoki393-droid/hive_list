import 'package:ns_devil/service/from_service.dart';

class FormRepository {
  final FormService _service;

  FormRepository(this._service);

  Future<Map<String, dynamic>> submitForm({
    required String name,
    required String email,
    required String phone,
  }) async {
    return await _service.submitForm(
      name: name,
      email: email,
      phone: phone,
    );
  }
}
