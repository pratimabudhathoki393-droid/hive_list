// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:ns_devil/core/utils/appcolors.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const SearchBarWidget({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(15),
        shadowColor: Colors.black.withOpacity(0.2),
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: "Search posts...",
            hintStyle: TextStyle(color: Colors.grey.shade500),
            prefixIcon:
                const Icon(Icons.search, color: AppColors.appPrimaryColor),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.blueAccent, width: 1),
            ),
            suffixIcon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: animation,
                child: child,
              ),
              child: controller.text.isNotEmpty
                  ? IconButton(
                      key: const ValueKey("clear"),
                      icon: const Icon(Icons.clear, color: Colors.red),
                      onPressed: () {
                        controller.clear();
                        onChanged("");
                      },
                    )
                  : const SizedBox.shrink(key: ValueKey("empty")),
            ),
          ),
        ),
      ),
    );
  }
}
