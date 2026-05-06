
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:folks_management/providers/activity_provider.dart';
import 'package:folks_management/theming/custom_themes.dart';
import 'package:folks_management/widgets/custom_empty.dart';
import 'package:folks_management/widgets/custom_list.dart';
import 'package:folks_management/widgets/custom_loading.dart';
import 'package:provider/provider.dart';

class ManageProject extends StatefulWidget {
  const ManageProject({super.key});

  @override
  State<ManageProject> createState() => _ManageProjectState();
}

class _ManageProjectState extends State<ManageProject> {
  @override
  void initState() {
    super.initState();
    final activityProvider =
        Provider.of<ActivityProvider>(context, listen: false);
    // Fetch projects when the page is loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      activityProvider.fetchAllProjectsByOrganizer();
    });
  }

  String searchText = '';

  void _searchActivities(String text) {
    setState(() {
      searchText = text;
    });
    Provider.of<ActivityProvider>(context, listen: false).searchProjects(text);
  }

  @override
  Widget build(BuildContext context) {
    final activityProvider = Provider.of<ActivityProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/addProject');
        },
        backgroundColor: AppColors.tertiary,
        foregroundColor: Colors.black,
        elevation: 10,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
        child: activityProvider.isLoading
            ? const CustomLoading(text: 'Fetching Projects...')
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Manage\nProjects',
                        style: GoogleFonts.lato(
                            fontSize: 24, color: Colors.black),
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxHeight:
                                40, // Adjust this value to set the desired height
                          ),
                          child: TextField(
                            onChanged: (text) {
                              _searchActivities(text);
                            },
                            onTapOutside: ((event) {
                              FocusScope.of(context).unfocus();
                            }),
                            decoration: InputDecoration(
                              hintText: 'Search',
                              hintStyle: GoogleFonts.poppins(
                                  fontSize: 12), // Smaller font size
                              suffixIcon: const Icon(Icons.search,
                                  size: 20), // Smaller icon size
                              filled: true,
                              isDense: true,
                              fillColor: Colors.white,
                              focusColor: AppColors.tertiary,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10.0,
                                  vertical: 8.0), // Reduced padding
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    const BorderSide(color: AppColors.primary),
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: activityProvider.projects.isEmpty
                        ? const EmptyWidget(text: 'No Project Found :(', image: 'assets/projectEmpty.png')
                        : RefreshIndicator(
                            onRefresh: () async {
                              await activityProvider
                                  .fetchAllProjectsByOrganizer();
                            },
                            child: ListView.builder(
                              itemCount: activityProvider.projects.length,
                              itemBuilder: (context, index) {
                                final project =
                                    activityProvider.projects[index];
                                return CustomProjectList(
                                  project: project,
                                  deleteFunction: (projectID) =>
                                      _showDeleteDialog(project.eventID),
                                );
                              },
                            ),
                          ),
                  )
                ],
              ),
      ),
    );
  }

  void _showDeleteDialog(String projectID) async {
    final activityProvider =
        Provider.of<ActivityProvider>(context, listen: false);

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.background,
          title: const Text('Confirm Delete'),
          content: const Text(
              'Are you sure you want to Delete this Project?\n*Highly Not Recommended if attendees have enrolled in this activity.'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: const Text('Cancel',
                  style: TextStyle(color: AppColors.placeholder)),
            ),
            TextButton(
              onPressed: () async {
                try {
                  await activityProvider.deleteProject(projectID);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Successfully deleted the project.'),
                      backgroundColor: Colors.green,
                    ),
                  );
                } catch (e) {
                  print('Error delete project: $e');
                }

                Navigator.of(context).pop();
              },
              child: const Text('Confirm', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}


