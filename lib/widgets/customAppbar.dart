// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:ns_devil/core/theme/text_theme.dart';

class CustomAppBar extends StatelessWidget {
  final String? text;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final VoidCallback? onLeadingPressed;
  final VoidCallback? onTrailingPressed;

  const CustomAppBar({
    super.key,
    this.text,
    this.leadingIcon,
    this.trailingIcon,
    this.onLeadingPressed,
    this.onTrailingPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 20),
      decoration: BoxDecoration(
          color: Colors.teal,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.elliptical(30, 30),
              bottomRight: Radius.elliptical(30, 30))),
      child: Row(
        // spacing: 70,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (leadingIcon != null)
            IconButton(
              icon: Icon(
                leadingIcon,
                color: Colors.white,
                size: 25,
              ),
              onPressed: onLeadingPressed,
            ),
          if (leadingIcon == null)
            const SizedBox(width: 48), // Placeholder spacing

          Text(
            text ?? "",
            style: AppTextTheme.appBarGreeting,
          ),
          if (trailingIcon != null)
            IconButton(
              icon: Icon(
                trailingIcon,
                color: Colors.white,
                size: 25,
              ),
              onPressed: onTrailingPressed,
            ),
        ],
      ),
    );
  }
}
