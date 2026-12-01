import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../utils/app_style.dart';
import '../widgets/common_widgets.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final categoryController = TextEditingController();
  final ApiService api = ApiService();

  bool isLoading = false;
  Map<String, dynamic> serverErrors = {};

  final List<String> suggestions = ['Flutter', 'Laravel', 'API', 'Other'];

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    categoryController.dispose();
    super.dispose();
  }

  // returns the first server error for a field, if any
  String? serverError(String field) {
    if (serverErrors[field] != null) {
      return serverErrors[field][0];
    }
    return null;
  }

  void showMessage(String text, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  Future<void> submit() async {
    setState(() => serverErrors = {});

    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      await api.createItem(
        titleController.text.trim(),
        descriptionController.text.trim(),
        categoryController.text.trim(),
      );

      if (!mounted) return;
      showMessage('Resource added successfully', primaryColor);
      Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        isLoading = false;
        serverErrors = e.errors ?? {};
      });
      showMessage(e.message, customRed);
      // run validators again so the server messages show under the fields
      _formKey.currentState!.validate();
    } catch (_) {
      if (!mounted) return;
      setState(() => isLoading = false);
      showMessage('Something went wrong. Please try again.', customRed);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: textDark,
        title: const Text(
          'Add Resource',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                        color: secondaryColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.lightbulb_outline_rounded,
                          color: Colors.white, size: 28),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Share something new',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Fill in the details below to add a resource.',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: titleController,
                decoration: appInput(
                  label: 'Title',
                  hint: 'e.g. Learn Flutter widgets',
                  icon: Icons.title_rounded,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a title';
                  }
                  return serverError('title');
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: categoryController,
                decoration: appInput(
                  label: 'Category',
                  hint: 'e.g. Flutter',
                  icon: Icons.category_outlined,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a category';
                  }
                  return serverError('category');
                },
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: suggestions.map((name) {
                  return ActionChip(
                    label: Text(name),
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFFE5E7EB)),
                    onPressed: () {
                      categoryController.text = name;
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: descriptionController,
                maxLines: 5,
                decoration: appInput(
                  label: 'Description',
                  hint: 'What is this resource about?',
                  alignTop: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a description';
                  }
                  return serverError('description');
                },
              ),
              const SizedBox(height: 28),
              AppButton(
                text: 'Submit resource',
                icon: Icons.send_rounded,
                isLoading: isLoading,
                onPressed: isLoading ? null : submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}