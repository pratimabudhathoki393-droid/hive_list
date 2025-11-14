import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ns_devil/bloc/form_bloc/from_bloc.dart';
import 'package:ns_devil/bloc/form_bloc/from_event.dart';
import 'package:ns_devil/bloc/form_bloc/from_state.dart' as formBloc;
// prefix to avoid conflict

import '../models/pagination_model.dart';

class AddFormPage extends StatefulWidget {
  const AddFormPage({super.key});

  @override
  State<AddFormPage> createState() => _AddFormPageState();
}

class _AddFormPageState extends State<AddFormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  bool _isValid = false;

  void _checkFormValidity() {
    final isValid = _formKey.currentState?.validate() ?? false;
    setState(() => _isValid = isValid);
  }

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_checkFormValidity);
    _emailController.addListener(_checkFormValidity);
    _phoneController.addListener(_checkFormValidity);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Form")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<FormBloc, formBloc.FormState>(
          listener: (context, state) {
            if (state is formBloc.FormSubmittedSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Form submitted successfully!")),
              );

              // Create a PaginationModel from submitted data
              final newPost = PaginationModel(
                userId: 0, // optional
                id: DateTime.now().millisecondsSinceEpoch,
                title: _nameController.text.trim(),
                body: _phoneController.text.trim(), // or email/body
              );

              // Navigate back and pass the new post
              Navigator.pop(context, newPost);
            } else if (state is formBloc.FormSubmittedError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Error: ${state.message}")),
              );
            }
          },
          builder: (context, state) {
            final isSubmitting = state is formBloc.FormSubmitting;

            return Form(
              key: _formKey,
              onChanged: _checkFormValidity,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: "Name",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => (value == null || value.isEmpty)
                        ? "Name required"
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: "Email",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return "Email required";
                      final emailRegex = RegExp(
                          r"^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$");
                      if (!emailRegex.hasMatch(value.trim()))
                        return "Enter valid email";
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _phoneController,
                    decoration: const InputDecoration(
                      labelText: "Phone",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return "Phone required";
                      final phoneRegex = RegExp(r'^\d{7,15}$');
                      if (!phoneRegex.hasMatch(value.trim()))
                        return "Enter valid phone";
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (_isValid && !isSubmitting)
                          ? () {
                              context.read<FormBloc>().add(
                                    SubmitFormEvent(
                                      name: _nameController.text.trim(),
                                      email: _emailController.text.trim(),
                                      phone: _phoneController.text.trim(),
                                    ),
                                  );
                            }
                          : null,
                      child: isSubmitting
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("Submit"),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
