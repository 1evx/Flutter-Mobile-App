import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:folks_management/models/tag.dart';
import 'package:folks_management/providers/activity_provider.dart';
import 'package:folks_management/theming/custom_themes.dart';
import 'package:folks_management/widgets/custom_buttons.dart';
import 'package:folks_management/widgets/custom_loading.dart';
import 'package:folks_management/widgets/custom_text.dart';
import 'package:filter_list/filter_list.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../widgets/custom_tag_pill.dart';

class EditSpeech extends StatefulWidget {
  const EditSpeech({super.key});

  @override
  State<EditSpeech> createState() => _EditSpeechState();
}

class _EditSpeechState extends State<EditSpeech> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleController = TextEditingController();
  late TextEditingController _venueController = TextEditingController();
  late TextEditingController _aboutController = TextEditingController();
  

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
final activityProvider =
          Provider.of<ActivityProvider>(context, listen: false);
      activityProvider.fetchAllTags();

      final speechID = ModalRoute.of(context)!.settings.arguments as String;
      await activityProvider.fetchSpeechByID(speechID);
      activityProvider.fetchAllProjectsByOrganizer();
      
      final speech = activityProvider.speech;
      _titleController.text = speech?.title ?? "";
      _venueController.text = speech?.location ?? "";
      _aboutController.text = speech?.description ?? "";
      selectedDateTime = speech?.hostDate.toDate() ?? DateTime.now();
      selectedProject =
          speech != null ? "${speech.eventID}|${speech.eventName}" : null;
      tagName = List<String>.from(speech?.tags ?? []);
      
      setState(() {
        if (tagName.isNotEmpty) {
          selectedTags = activityProvider.tags
              .where((tag) => tagName.contains(tag.name))
              .toList();
        } else {
          selectedTags = [];
        }
        isFetching = false;
      });
    });
  }

  final ImagePicker _picker = ImagePicker();
  XFile? _image;
  bool isFetching = true;

  String? selectedProject;

  DateTime? selectedDateTime;
  List<Tag>? selectedTags;
  List<String> tagName = [];
  String? speechID;

  void _removeTag(Tag tag) {
    setState(() {
      selectedTags!.remove(tag);
    });
  }

  void openFilterDelegate() async {
    final activityProvider =
        Provider.of<ActivityProvider>(context, listen: false);

    await FilterListDelegate.show<Tag>(
      context: context,
      list: activityProvider.tags,
      selectedListData: selectedTags,
      theme: FilterListDelegateThemeData(
        listTileTheme: ListTileThemeData(
          dense: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          tileColor: Colors.white,
          selectedTileColor: AppColors.tertiary,
          titleTextStyle: GoogleFonts.poppins(),
        ),
      ),
      onItemSearch: (tag, query) {
        return tag.name.toLowerCase().contains(query.toLowerCase());
      },
      tileLabel: (tag) => tag!.name,
      emptySearchChild: const Center(child: Text('No tags found')),
      searchFieldHint: 'Search Here..',
      onApplyButtonClick: (list) {
        setState(() {
          selectedTags = list;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final activityProvider = Provider.of<ActivityProvider>(context);
    final speech = activityProvider.speech;
    List<String> projects = [];
    for (var project in activityProvider.projects) {
      projects.add("${project.eventID}|${project.title}");
    }

    List<DropdownMenuItem<String>> projectDropdownItems = projects
        .map((String item) => DropdownMenuItem<String>(
              value: item,
              child: Text(item.split("|")[1]),
            ))
        .toList();

    return Scaffold(
      appBar: AppBar(
          title: Text('Edit your Speech', style: GoogleFonts.lato())),
      body: isFetching
          ? const CustomLoading(text: "Loading Details")
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                20) // Adjust the radius as needed
                            ),
                        child: _image == null
                            ? Image.network(
                                speech?.image ?? "",
                                width: double.infinity,
                                height: 300,
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child;
                                  } else {
                                    return const CustomImageLoading(width: 300);
                                  }
                                },
                              )
                            : Image.file(
                                width: double.infinity,
                                height: 300,
                                fit: BoxFit.cover,
                                File(_image!.path),
                              ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                        decoration: BoxDecoration(
                          color: AppColors.tertiary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            TextButton.icon(
                              onPressed: () {
                                getImage();
                              },
                              icon: const Icon(Icons.image_outlined,
                                  color: AppColors.primary),
                              label: Text(
                                'Pick an Image',
                                style: GoogleFonts.poppins(
                                    fontSize: 12, color: AppColors.primary),
                              ),
                            ),
                            Text(
                              ' or ',
                              style: GoogleFonts.poppins(fontSize: 12),
                            ),
                            TextButton.icon(
                              onPressed: () {
                                getImageFromCamera();
                              },
                              icon: const Icon(Icons.camera_alt_outlined,
                                  color: AppColors.primary),
                              label: Text(
                                'Take A Picture',
                                style: GoogleFonts.poppins(
                                    fontSize: 12, color: AppColors.primary),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                        decoration: BoxDecoration(
                          color: AppColors.tertiary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextFormField(
                              controller: _titleController,
                              placeholderText: 'Title',
                              errorText: 'Please Insert Title.',
                              onChanged: (value) {
                                // Handle text field changes
                              },
                            ),
                            CustomTextFormField(
                              controller: _venueController,
                              placeholderText: 'Venue',
                              errorText: 'Please Insert Venue.',
                              onChanged: (value) {
                                // Handle text field changes
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          DatePicker.showDateTimePicker(context,
                              showTitleActions: true,
                              minTime: DateTime.now(),
                              maxTime: DateTime(2030, 12, 31),
                              onChanged: (date) {}, onConfirm: (date) {
                            setState(() {
                              selectedDateTime = date;
                            });
                          },
                              currentTime: selectedDateTime ?? DateTime.now(),
                              locale: LocaleType.en);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.tertiary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                selectedDateTime != null
                                    ? 'Host Date - ${DateFormat('dd MMMM yyyy, HH:mm').format(selectedDateTime!).toUpperCase()}'
                                    : 'Host Date',
                                style: GoogleFonts.poppins(color: Colors.black),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                          decoration: BoxDecoration(
                            color: AppColors.tertiary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          height: 200,
                          child: CustomMultiLineTextForm(
                              controller: _aboutController,
                              placeholderText: 'Project Description',
                              errorText: 'Please insert project description.')),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.fromLTRB(20, 5, 20, 5),
                        decoration: BoxDecoration(
                          color: AppColors.tertiary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton2<String>(
                            barrierColor: Colors.black.withAlpha(100),
                            isExpanded: true,
                            hint: Text(
                              'For Project',
                              style: GoogleFonts.poppins(color: Colors.black),
                            ),
                            items: projectDropdownItems,
                            value: selectedProject,
                            onChanged: (value) async {
                              if (value != null) {
                                setState(() {
                                  selectedProject = value;
                                });
                              }
                              
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: openFilterDelegate,
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.tertiary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Click to add tags (Optional)',
                                  style: GoogleFonts.poppins()),
                              const Icon(Icons.tag)
                            ],
                          ),

                          // Handle tap
                        ),
                      ),
                      const SizedBox(height: 5),
                      GestureDetector(
                          onTap: _showAddTagDialog,
                          child: const CustomIconText(
                              text: "Couldn't find the tag you want? Add Here!",
                              icon: Icons.info_outline,
                              size: 13,
                              color: Colors.blue)),
                      const SizedBox(height: 10),
                      if (selectedTags != null)
                        TagPills(
                          tags: selectedTags,
                          onRemove: _removeTag,
                        ),
                      const SizedBox(height: 20),
                      CustomPrimaryButton(
                          text: 'Update Speech',
                          onPressed: () async {
                            if (_formKey.currentState!.validate() &&
                                selectedDateTime != null &&
                                selectedProject != null) {
                              _updateSpeech(speech!.speechID);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      'Please fill out all fields and select an image'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          })
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Future getImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    setState(() {
      _image = image;
    });
  }

  Future getImageFromCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);

    setState(() {
      _image = image;
    });
  }

  Future<void> _updateSpeech(String speechID) async {
    final activityProvider =
        Provider.of<ActivityProvider>(context, listen: false);

    List<String>? tagName;

    if (selectedTags != null) {
      tagName = selectedTags!.map((tag) => tag.name).toList();
    }

    final data = {
      'speechID': speechID,
      'title': _titleController.text.trim(),
      'location': _venueController.text.trim(),
      'description': _aboutController.text,
      'eventID': selectedProject!.split("|")[0],
      'eventName': selectedProject!.split("|")[1],
      'tags': tagName,
      'hostDate': Timestamp.fromDate(selectedDateTime ?? DateTime.now()),
    };
    try {
      await activityProvider.updateSpeech(_image, data);
    } catch (e) {
      print("::: ERROR $e");
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Project Successfully Updated!'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }

  void _showAddTagDialog() {
    final TextEditingController _tagController = TextEditingController();
    final activityProvider =
        Provider.of<ActivityProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add Tag', style: GoogleFonts.poppins(fontSize: 18)),
          content: CustomTextField(
              controller: _tagController, placeholderText: 'Tag'),
          actions: [
            TextButton(
              child:
                  Text('Cancel', style: GoogleFonts.poppins(color: Colors.red)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child:
                  Text('Add', style: GoogleFonts.poppins(color: Colors.green)),
              onPressed: () async {
                if (_tagController.text.isNotEmpty) {
                  await activityProvider.addTag(_tagController.text.trim());
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.red,
                      content: Text(
                        'Please Enter a tag.',
                        style: GoogleFonts.poppins(color: Colors.white),
                      ),
                      showCloseIcon: true,
                    ),
                  );
                }
                setState(() {});
                Navigator.of(context).pop();
              },
            ),
          ],
          elevation: 24,
        );
      },
    );
  }
}
