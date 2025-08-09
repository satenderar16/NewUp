import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:newup/data/models/startup_model.dart';
import 'package:newup/data/provider/startup_provider.dart';

class StartupCreation extends StatefulWidget {
  const StartupCreation({super.key});

  @override
  State<StartupCreation> createState() => _StartupCreationState();
}

class _StartupCreationState extends State<StartupCreation> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController titleController = TextEditingController();
  final TextEditingController taglineController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();


  @override
  void dispose() {
  titleController.dispose();
  taglineController.dispose();
  descriptionController.dispose();
    super.dispose();
  }

  void addStartup(WidgetRef ref) {
    if (!formKey.currentState!.validate()) return;

    String capitalizeFirst(String text) {
      if (text.isEmpty) return text;
      return text[0].toUpperCase() + text.substring(1);
    }
    final title = capitalizeFirst(titleController.text.trim());
    final tagline = capitalizeFirst(taglineController.text.trim());
    final description = capitalizeFirst(descriptionController.text.trim());

    final randomRating = double.parse(
      (Random().nextDouble() * 100).toStringAsFixed(2),
    ); // 0.00 to 100.00
    final randomRatingCount = Random().nextInt(100) + 1; // 1 to 100
    final added = ref.read(startupProvider.notifier).addStartup(
      Startup(
        id: DateTime.now().toString(),
        title: title,
        tagline: tagline,
        description: description,
        rating: randomRating,
        createdAt: DateTime.now(),
        ratingCount:randomRatingCount,
      ),
    );


    if (!added) {
      /// if some error occurred
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Something went wrong")),
      );
    }
    Navigator.of(context).pop();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("New Idea"),
        actions: [Padding(
          padding: const EdgeInsets.only(right: 12.0),
          child: Consumer(
            builder: (context,ref,child) {
              return TextButton(
                  onPressed:()=> addStartup(ref)
                  , child: Text("Add"));
            }
          ),
        )],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              _buildTextField(
                controller: titleController,
                label: "Title",
                minLength: 1,

              ),


              _buildTextField(
                controller: taglineController,
                label: "Tagline",
                minLength: 5,

              ),

              _buildTextField(
                controller: descriptionController,
                label: "Description",
                minLength: 60,),


            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required int minLength,
    bool isMultiline = true,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: isMultiline ? null : 1,
      decoration: InputDecoration(
        label: Text(label),
        hintText: label,
        hintStyle: TextStyle(color: Colors.grey[500]),
        border: InputBorder.none,
        focusedBorder: InputBorder.none,
        enabledBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        // Only show bottom border on error
        errorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),

        counterText: '', // removes counter
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '$label is required';
        }
        if (value.trim().length < minLength) {
          return '$label must be at least $minLength characters';
        }
        return null;
      },
    );
  }

}
