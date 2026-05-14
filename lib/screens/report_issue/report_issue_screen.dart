
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../models/app_data.dart';
import '../../core/widgets/bottom_navbar.dart';
class ReportIssueScreen extends StatefulWidget {
  final String initialCategory;

  const ReportIssueScreen({
    super.key,
    this.initialCategory = "Road",
  });

  @override
  State<ReportIssueScreen> createState() =>
      _ReportIssueScreenState();
}

class _ReportIssueScreenState
    extends State<ReportIssueScreen> {
  final TextEditingController
  titleController =
  TextEditingController();

  final TextEditingController
  locationController =
  TextEditingController();

  final TextEditingController
  descriptionController =
  TextEditingController();

  late String selectedCategory;

  File? selectedImage;

  final ImagePicker picker =
  ImagePicker();

  @override
  void initState() {
    super.initState();
    selectedCategory =
        widget.initialCategory;
  }

  // ================= CAMERA =================
  Future<void> pickFromCamera() async {
    final XFile? image =
    await picker.pickImage(
      source: ImageSource.camera,
    );

    if (image != null) {
      setState(() {
        selectedImage = File(
          image.path,
        );
      });
    }
  }

  // ================= GALLERY =================
  Future<void> pickFromGallery() async {
    final XFile? image =
    await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null) {
      setState(() {
        selectedImage = File(
          image.path,
        );
      });
    }
  }

  // ================= SUBMIT =================
  void submitReport() {
    if (titleController.text
        .trim()
        .isEmpty ||
        locationController.text
            .trim()
            .isEmpty ||
        descriptionController
            .text
            .trim()
            .isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          backgroundColor:
          Colors.red,
          content: Text(
            "Please fill all fields",
          ),
        ),
      );
      return;
    }
// ================= SAVE REPORT =================
    userReports.add(
      ReportData(
        title:
        titleController.text.trim(),
        location:
        locationController.text
            .trim(),
        category:
        selectedCategory,
        description:
        descriptionController
            .text
            .trim(),
        status: "Pending",
        date: "Today",
      ),
    );

// ================= ADD ECO POINTS =================
    ecoPoints += 10;
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        backgroundColor:
        Colors.green,
        content: Text(
          "Report submitted successfully 🌿",
        ),
      ),

    );
// ================= CLEAR ALL FIELDS =================
    titleController.clear();

    locationController.clear();

    descriptionController.clear();

// ================= RESET UI =================
    setState(() {
      selectedImage = null;

      selectedCategory = "Road";
    });
    titleController.clear();
    locationController.clear();
    descriptionController
        .clear();

    setState(() {
      selectedImage = null;
      selectedCategory = "Road";
    });
    // ================= GO BACK TO MAIN APP =================
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) =>
        const BottomNavBarScreen(),
      ),
          (route) => false,
    );
  }

  InputDecoration inputStyle(
      String hint,
      IconData icon,
      ) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(
        icon,
        color: Colors.green,
      ),
      filled: true,
      fillColor:
      Colors.green.shade50,
      border:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          18,
        ),
        borderSide:
        BorderSide.none,
      ),
    );
  }

  @override
  Widget build(
      BuildContext context,
      ) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFEFF8EF),

      appBar: AppBar(
        title: const Text(
          "Report Issue",
          style: TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor:
        Colors.green,
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(
          18,
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [
            // ================= IMAGE =================
            GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder:
                      (context) =>
                      SafeArea(
                        child: Wrap(
                          children: [
                            ListTile(
                              leading:
                              const Icon(
                                Icons.camera_alt,
                                color: Colors
                                    .green,
                              ),
                              title:
                              const Text(
                                "Take Photo",
                              ),
                              onTap: () {
                                Navigator.pop(
                                  context,
                                );
                                pickFromCamera();
                              },
                            ),
                            ListTile(
                              leading:
                              const Icon(
                                Icons.photo,
                                color: Colors
                                    .green,
                              ),
                              title:
                              const Text(
                                "Choose from Gallery",
                              ),
                              onTap: () {
                                Navigator.pop(
                                  context,
                                );
                                pickFromGallery();
                              },
                            ),
                          ],
                        ),
                      ),
                );
              },
              child: Container(
                height: 140,
                width:
                double.infinity,
                decoration:
                BoxDecoration(
                  gradient:
                  LinearGradient(
                    colors: [
                      Colors.green
                          .shade100,
                      Colors.green
                          .shade50,
                    ],
                  ),
                  borderRadius:
                  BorderRadius.circular(
                    22,
                  ),
                ),
                child: selectedImage !=
                    null
                    ? ClipRRect(
                  borderRadius:
                  BorderRadius.circular(
                    22,
                  ),
                  child:
                  Image.file(
                    selectedImage!,
                    fit: BoxFit
                        .cover,
                  ),
                )
                    : const Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons
                          .add_a_photo,
                      size: 42,
                      color: Colors
                          .green,
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Text(
                      "Add Photo Evidence",
                      style:
                      TextStyle(
                        color: Colors.green,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 14,
            ),

            // ================= TITLE =================
            TextField(
              controller:
              titleController,
              decoration:
              inputStyle(
                "Issue Title",
                Icons.report,
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            // ================= LOCATION =================
            TextField(
              controller:
              locationController,
              decoration:
              inputStyle(
                "Location / Street",
                Icons.location_on,
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            // ================= CATEGORY =================
            DropdownButtonFormField<String>(
              initialValue:
              selectedCategory,
              items: [
                "Road",
                "Water",
                "Electricity",
                "Trash",
                "Trees",
                "Other",
              ]
                  .map(
                    (
                    category,
                    ) =>
                    DropdownMenuItem(
                      value:
                      category,
                      child: Text(
                        category,
                      ),
                    ),
              )
                  .toList(),
              onChanged: (
                  value,
                  ) {
                setState(() {
                  selectedCategory =
                  value!;
                });
              },
              decoration:
              inputStyle(
                "Category",
                Icons.category,
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            // ================= DESCRIPTION =================
            TextField(
              controller:
              descriptionController,
              maxLines: 3,
              decoration:
              inputStyle(
                "Describe issue...",
                Icons.edit,
              ),
            ),

            const Spacer(),

            // ================= SUBMIT =================
            SizedBox(
              width:
              double.infinity,
              height: 58,
              child:
              ElevatedButton.icon(
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.green,
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                      18,
                    ),
                  ),
                ),
                onPressed:
                submitReport,
                icon: const Icon(
                  Icons.send,
                  color:
                  Colors.white,
                ),
                label: const Text(
                  "Submit Report",
                  style: TextStyle(
                    fontSize: 18,
                    color:
                    Colors.white,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}