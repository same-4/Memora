import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;

  const SearchBarWidget({
    super.key,
    required this.controller,
    this.focusNode,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return TextField(

      controller: controller,
      focusNode: focusNode,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTap: onTap,

      decoration: InputDecoration(

        hintText:
            "Search memories...",

        prefixIcon:
            const Icon(Icons.search),

        suffixIcon:
            const Icon(Icons.mic),

        filled: true,

        fillColor: Colors.white,

        border:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(18),
          borderSide:
              BorderSide.none,
        ),
      ),
    );
  }
}