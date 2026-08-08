import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/shared/widgets/inputs/app_text_field.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key, this.controller, this.hint = 'Search', this.onChanged});

  final TextEditingController? controller;
  final String hint;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return AppTextField(controller: controller, hint: hint, onChanged: onChanged, prefixIcon: Icons.search);
  }
}
