import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:folks_management/models/tag.dart';
import 'package:folks_management/theming/custom_themes.dart';

class TagPills extends StatelessWidget {
  final List<Tag>? tags;
  final Function(Tag) onRemove;

  TagPills({required this.tags, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 4.0,
      children: tags!.map((tag) {
        return Chip(
          side: const BorderSide(width: 0),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          label: Text(
            tag.name,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.black,
            ),
          ),
          backgroundColor: AppColors.secondary,
          deleteIcon: const Icon(Icons.close, size: 18, color: Colors.red),
          onDeleted: () => onRemove(tag),
        );
      }).toList(),
    );
  }
}
