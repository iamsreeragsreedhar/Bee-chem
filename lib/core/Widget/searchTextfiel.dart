// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bee_chem/core/Constants/Appcolors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class searchTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  const searchTextfield({
    Key? key,
    required this.controller,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        boxShadow: [
        //    BoxShadow(
        //   color: Colors.black.withOpacity(0.1),
        //   blurRadius: 12,
        //   offset: Offset(0, 4),
        // ),
        ]
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          label: Text(
            label,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500,
              color: Appcolors.TextFontColor,
              fontSize: 15,
            ),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(23)),
        ),
      ),
    );
  }
}
