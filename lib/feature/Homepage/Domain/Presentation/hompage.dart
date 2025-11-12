import 'dart:developer';

import 'package:bee_chem/core/Constants/Appcolors.dart';
import 'package:bee_chem/core/Widget/Widgets.dart';
import 'package:bee_chem/core/Widget/extensions/MediaQueryExtension.dart';
import 'package:bee_chem/core/Widget/extensions/SizedboxExtension.dart';
import 'package:bee_chem/core/Widget/login_Textfield.dart';
import 'package:bee_chem/core/Widget/searchTextfiel.dart';
import 'package:bee_chem/feature/Homepage/Presentation/Bloc/home/home_bloc.dart';
import 'package:bee_chem/feature/PersonnelAdd/Presentation/PersonnelAdd.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class Hompage extends StatefulWidget {
  const Hompage({super.key});

  @override
  State<Hompage> createState() => _LoginState();
}

class _LoginState extends State<Hompage> {
  TextEditingController searchControler = TextEditingController();
  TextEditingController password = TextEditingController();
  bool Ischecked = false;
  @override
  void initState() {
    context.read<HomeBloc>().add(HomeEvent.getPersonneldetails());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listener: (context, state) {
        log("state.dataList${state.dataList}");
      },
      builder: (context, state) {
        return Scaffold(
          // backgroundColor: Appcolors.backgroundColor,
          body: Column(
            children: [
              SizedBox(
                height: 200,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        'assets/images/frame_2.png',
                        fit: BoxFit.cover,
                      ),
                    ),

                    Positioned(
                      top: context.screenHeight * 0.07,
                      left: 0,
                      right: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CircularIcons(
                              Icons.grid_view_outlined,
                              Colors.white,
                              45.0,
                              45.0,
                            ),
                            CircularIcons(
                              Icons.person,
                              Colors.white,
                              45.0,
                              45.0,
                            ),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      top: context.screenHeight * 0.14,
                      left: context.screenHeight * 0.06,
                      right: 0,
                      child: CommonText(
                        "Personnel Details List",
                        GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          color: Appcolors.TextFontColor,
                          fontSize: 28,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  searchTextfield(
                    controller: searchControler,
                    label: "search..",
                  ),
                  8.w,
                  circularSearchButton("Go", () {}),
                ],
              ),

              (state.isLoading)
                  ? Center(child: CircularProgressIndicator())
                  : Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: state.dataList.length,
                        itemBuilder: (context, index) {
                          final item = state.dataList[index];
                          return Card(
                            // margin: EdgeInsets.zero,
                            elevation: 1,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                12,
                              ), // Rounded corners
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    CircularIcons(
                                      Icons.group,
                                      Colors.amber,
                                      75.0,
                                      60.0,
                                    ),
                                    10.w,
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CommonText(
                                            item.name,
                                            GoogleFonts.poppins(
                                              fontWeight: FontWeight.w600,
                                              color: Appcolors.TextFontColor,
                                              fontSize: 17,
                                            ),
                                          ),
                                          10.h,
                                          RowText(
                                            Icons.phone,
                                            item.contact_number,
                                            Icons.person,
                                            item.role.isNotEmpty
                                                ? item.role[0].role
                                                : "",
                                          ),
                                        ],
                                      ),
                                    ),
                                    (item.status == "1")
                                        ? Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFE6FFE6),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                color: Colors.green,
                                                width: 1,
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                Icon(
                                                  Icons.circle,
                                                  color: Colors.green,
                                                  size: 14,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "Active",
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.green,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                        : Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.red.withOpacity(
                                                0.2,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                color: Colors.red,
                                                width: 1,
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                Icon(
                                                  Icons.circle,
                                                  color: Colors.red,
                                                  size: 14,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "Inactive",
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.red,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                  ],
                                ),
                                Divider(),
                                oneRowTxt(Icons.location_on, item.address),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
            ],
          ),

          floatingActionButton: AddButton(() {
            Navigator.push(
              context,
              (MaterialPageRoute(builder: (context) => Personneladd())),
            );
          }),
        );
      },
    );
  }
}
