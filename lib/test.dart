// import 'package:bee_chem/core/Constants/Appcolors.dart';
// import 'package:bee_chem/core/Widget/Widgets.dart';
// import 'package:bee_chem/core/Widget/extensions/MediaQueryExtension.dart';
// import 'package:bee_chem/core/Widget/extensions/SizedboxExtension.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class Personneladd extends StatefulWidget {
//   const Personneladd({super.key});

//   @override
//   State<Personneladd> createState() => _PersonneladdState();
// }

// class _PersonneladdState extends State<Personneladd> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           Stack(
//             children: [
//               SizedBox(
//                 height: 200,
//                 width: double.infinity,
//                 child: Image.asset(
//                   'assets/images/frame_2.png',
//                   fit: BoxFit.cover,
//                 ),
//               ),

//               Positioned(
//                 top: context.screenHeight * 0.07,
//                 left: 0,
//                 right: 0,
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       CircularIcons(Icons.grid_view_outlined, Colors.white, 45.0, 45.0),
//                       CircularIcons(Icons.person, Colors.white, 45.0, 45.0),
//                     ],
//                   ),
//                 ),
//               ),

//               Positioned(
//                 top: context.screenHeight * 0.14,
//                 left: context.screenHeight * 0.10,
//                 right: 0,
//                 child: CommonText(
//                   "Personnel Add",
//                   GoogleFonts.poppins(
//                     fontWeight: FontWeight.w500,
//                     color: Appcolors.TextFontColor,
//                     fontSize: 28,
//                   ),
//                 ),
//               ),
//             ],
//           ),

//           // ✅ ADD SPACING + SCROLLABLE CONTENT
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 20), // Add padding here
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   20.h,
//                   TextWithTextfield("Full Name"),
//                   20.h,
//                   TextWithTextfield("Mobile Number"),
//                   20.h,
//                   TextWithTextfield("Address"),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ✅ Widget Updated with Width & Padding
// Widget TextWithTextfield(String txt,controller) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         txt,
//         style: GoogleFonts.poppins(
//           fontSize: 14,
//           color: Colors.black87,
//           fontWeight: FontWeight.w600,
//         ),
//       ),
//       8.h,
//       TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//           hintText: "Please Type",
//         ),
//       ),
//     ],
//   );
// }
