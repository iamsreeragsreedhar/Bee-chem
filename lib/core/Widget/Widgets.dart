import 'package:bee_chem/core/Constants/Appcolors.dart';
import 'package:bee_chem/core/Widget/extensions/SizedboxExtension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:geocoding/geocoding.dart';

CommonText(txt1, Tstyle) {
  return Text(txt1, style: Tstyle);
}

CircularIcons(icon, color, h, w) {
  return Container(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ],
      color: color,
    ),
    height: h,
    width: w,
    child: Icon(icon, size: 32, color: Colors.black87),
  );
}

circularButton(txt, onprssed) {
  return Container(
    width: 300,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(22),
      color: Colors.amber,
    ),
    child: TextButton(
      onPressed: onprssed,
      child: Text(
        txt,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          color: Appcolors.TextFontColor,
          fontSize: 18,
        ),
      ),
    ),
  );
}
circularButtonwithWidth(txt, onprssed,width,color) {
  return Container(
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(22),
      color: color,
    ),
    child: TextButton(
      onPressed: onprssed,
      child: Text(
        txt,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          color: Appcolors.TextFontColor,
          fontSize: 18,
        ),
      ),
    ),
  );
}

circularSearchButton(txt, onprssed) {
  return Container(
    height: 60,
    width: 60,
    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.amber),
    child: TextButton(
      onPressed: onprssed,
      child: Text(
        txt,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          color: Appcolors.TextFontColor,
          fontSize: 18,
        ),
      ),
    ),
  );
}

AddButton(ontap) {
  return GestureDetector(
    onTap: ontap,
    child: Container(
      height: 70,
      width: 70,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.amber, // or your Appcolors.primary
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Center(
        child: Icon(Icons.add, color: Colors.black, size: 38),
      ),
    ),
  );
}

RowText(icon, text, icon1, text1) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Icon(icon, size: 15, color: Colors.grey),
      Text(text, style: GoogleFonts.poppins(fontSize: 14)),
      10.w,
      Icon(icon1, size: 15, color: Colors.grey),
      Expanded(
        child: Text(
          text1,
          style: GoogleFonts.poppins(fontSize: 14),
          softWrap: true,
        ),
      ),
    ],
  );
}

Widget oneRowTxt(IconData icon, String text) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, size: 16, color: Colors.grey),
      SizedBox(width: 6),
      Expanded(
        child: Text(
          text,
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.black87),
          softWrap: true,
        ),
      ),
    ],
  );
}

Widget TextWithTextfield(String txt, controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        txt,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
      8.h,
      TextField(
        
        controller: controller,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 12,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          hintText: "Please Type",
        ),
      ),
    ],
  );
}



Widget TextWithTextfieldWithLocation(String txt, controller,oncahnged) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        txt,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
      8.h,
      TextField(
        onChanged: oncahnged,
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.location_on),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 12,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          hintText: "Please Type",
        ),
      ),

   
    ],
  );
}

Widget TextWithTextfieldMaxlines(String txt, controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        txt,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
      8.h,
      TextField(
        maxLines: 4,
        controller: controller,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 12,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          hintText: "Please Type",
        ),
      ),
    ],
  );
}

CheckBoxWithText(txt, value, onChanged) {
  return Row(
    children: [
      Checkbox(value: value, onChanged: onChanged),
      Text(
        txt,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}
