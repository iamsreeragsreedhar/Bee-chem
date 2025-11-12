import 'dart:developer';

import 'package:bee_chem/core/Constants/Appcolors.dart';
import 'package:bee_chem/core/Widget/Widgets.dart';
import 'package:bee_chem/core/Widget/extensions/MediaQueryExtension.dart';
import 'package:bee_chem/core/Widget/extensions/SizedboxExtension.dart';
import 'package:bee_chem/core/utils/show_message.dart';
import 'package:bee_chem/feature/Homepage/Domain/Presentation/hompage.dart';
import 'package:bee_chem/feature/Homepage/Presentation/Bloc/home/home_bloc.dart';
import 'package:bee_chem/feature/PersonnelAdd/Presentation/Bloc/personneladd/personneladd_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:geocoding/geocoding.dart';

class Personneladd extends StatefulWidget {
  const Personneladd({super.key});

  @override
  State<Personneladd> createState() => _PersonneladdState();
}

class _PersonneladdState extends State<Personneladd> {
  TextEditingController name = TextEditingController(text: "sreerag");
  TextEditingController Number = TextEditingController(text: "987654321");
  TextEditingController address = TextEditingController(text: "Kochi");
  TextEditingController suburb = TextEditingController(text: "Water Metro");
  TextEditingController statecontroller = TextEditingController(text: "Kerala");
  TextEditingController postcode = TextEditingController(text: "682020");
  TextEditingController addditonnotes = TextEditingController(
    text: "Additional Note fo test pupose",
  );

  var iscolCheckedvar;
  var ischemlCheckedVar;
  var islanCheckedvar;

  bool _status = false;
  int? selectedIndex;
  int? selectedRoleId;
  int? StatusVal;
  var lat;
  var lng;
  @override
  void initState() {
    context.read<PersonneladdBloc>().add(PersonneladdEvent.getRolesdetails());
    super.initState();
  }

  Future<void> getCoordinates(String address) async {
    try {
      List<Location> locations = await locationFromAddress(address);
      lat = locations.first.latitude;
      lng = locations.first.longitude;

      print("Latitude: $lat, Longitude: $lng");
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PersonneladdBloc, PersonneladdState>(
      listener: (context, state) {
        print("--isfailure--");
        log("${state.isfailure}");

        print("--issuceess --");
        log("${state.issuceess}");

        print("--isloading --");
        log("${state.isloading}");

        if (state.issuceess == true && state.Successmsg.isNotEmpty) {
          showSuccessSnackBar(context, state.Successmsg);
          context.read<HomeBloc>().add(HomeEvent.getPersonneldetails());  
        }
        if (state.isfailure == true && state.errormsg.isNotEmpty) {
          showErrorSnackBar(context, state.errormsg);
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Column(
            children: [
              Stack(
                children: [
                  Positioned(
                    child: Image.asset(
                      height: 200,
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
                          CircularIcons(Icons.person, Colors.white, 45.0, 45.0),
                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    top: context.screenHeight * 0.14,
                    left: context.screenHeight * 0.10,
                    right: 0,
                    child: CommonText(
                      "Personnel Add",
                      GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        color: Appcolors.TextFontColor,
                        fontSize: 28,
                      ),
                    ),
                  ),
                ],
              ),
              10.h,

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ), // Add padding here
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      20.h,
                      TextWithTextfield("Full Name", name),
                      20.h,
                      TextWithTextfieldWithLocation("Address", address, (
                        value,
                      ) {
                        setState(() {
                          getCoordinates(value);
                        });
                      }),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            "Lat:${lat?.toString() ?? ""}",
                            softWrap: true,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "Lng:${lng?.toString() ?? ""}",
                            softWrap: true,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      20.h,
                      TextWithTextfield("suburban", suburb),
                      20.h,
                      Row(
                        children: [
                          Expanded(
                            child: TextWithTextfield("State", statecontroller),
                          ),
                          6.w,
                          Expanded(
                            child: TextWithTextfield("Post code", postcode),
                          ),
                        ],
                      ),
                      20.h,
                      TextWithTextfield("Contact Number", Number),
                      20.h,

                      CommonText(
                        "Role",
                        GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          color: Appcolors.TextFontColor,
                          fontSize: 20,
                        ),
                      ),

                      SizedBox(
                        height: 150,
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: state.DataList.length,
                          itemBuilder: (context, index) {
                            final item = state.DataList[index];
                            final isSelected = selectedIndex == index;
                            return Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      if (isSelected) {
                                        selectedIndex = null;
                                        selectedRoleId = null;
                                        log(" selectedRoleId $selectedRoleId");
                                      } else {
                                        selectedIndex = index;
                                        selectedRoleId = item.id;
                                        log(" selectedRoleId $selectedRoleId");
                                      }
                                    });
                                  },
                                  child: Row(
                                    children: [
                                      Checkbox(
                                        value: selectedIndex == index,
                                        onChanged: (value) {},
                                      ),
                                      Text(
                                        item.role,
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.black87,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      TextWithTextfieldMaxlines(
                        "Additional Notes",
                        addditonnotes,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Status',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          Switch(
                            value: _status,
                            onChanged: (bool? newValue) {
                              setState(() {
                                print(_status);
                                _status = newValue ?? false;
                                _status = newValue!;

                                (newValue == true)
                                    ? StatusVal = 1
                                    : StatusVal = 0;

                                log("StatusVal $StatusVal");
                              });
                            },

                            activeColor: Colors.white,
                            activeTrackColor: Colors.green.shade500,
                            inactiveThumbColor: Colors.white,
                            inactiveTrackColor: Colors.grey.shade300,
                          ),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          circularButtonwithWidth(
                            "CANCEL",
                            () {
                              Navigator.push(
                                context,
                                (MaterialPageRoute(
                                  builder: (context) => Hompage(),
                                )),
                              );
                            },
                            160.0,
                            Colors.grey,
                          ),
                          (state.isloading)
                              ? Center(child: CircularProgressIndicator())
                              : circularButtonwithWidth(
                                  "SAVE",
                                  () {
                                    final roleId =
                                        selectedRoleId ??
                                        2;
                                    final status = StatusVal ?? 0;
                                    context.read<PersonneladdBloc>().add(
                                      PersonneladdEvent.personneladddetails({
                                        "first_name": name.text,
                                        "address": address.text,
                                        "latitude": lat.toString(),
                                        "longitude": lng.toString(),
                                        "suburb": suburb.text,
                                        "state": statecontroller.text,
                                        "postcode": postcode.text,
                                        "country": statecontroller.text,
                                        "contact_number": Number.text,
                                        "role_ids": roleId.toString(),
                                        "status": status.toString(),
                                      }),
                                    );
                                  },
                                  160.0,
                                  Colors.amber,
                                ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
