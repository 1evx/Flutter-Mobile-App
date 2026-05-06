import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:folks_management/constants/placeholderURL.dart';
import 'package:folks_management/providers/auth_provider.dart';
import 'package:folks_management/providers/user_provider.dart';
import 'package:folks_management/screens/dashboard.dart';
import 'package:folks_management/screens/manage_project.dart';
import 'package:folks_management/screens/manage_speech.dart';
import 'package:folks_management/screens/profile.dart';
import 'package:folks_management/screens/view_post.dart';
import 'package:folks_management/theming/custom_themes.dart';
import 'package:folks_management/widgets/custom_loading.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedPageIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // Fetch events when the widget is built

    WidgetsBinding.instance.addPostFrameCallback((_) {
      
      Provider.of<UserProvider>(context, listen: false).fetchOrganizer();
    });
  }
  

  void _onDrawerItemTapped(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
    _pageController.jumpToPage(index);
    Navigator.pop(context); // Close the drawer
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Folks Management Center',
            style: GoogleFonts.lato(fontSize: 17)),
        backgroundColor: AppColors.tertiary,
      ),
      drawer: Drawer(
        child: 
        userProvider.isLoading ?
        const CustomLoading(text: 'Fetching Data...')
        :
        ListView(
          padding: const EdgeInsets.all(0),
          children: <Widget>[
            DrawerHeader(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                decoration: const BoxDecoration(
                  color: AppColors.tertiary,
                ), //BoxDecoration
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2.0), // Border width
                      decoration: const BoxDecoration(
                        color: AppColors.primary, // Border color
                        shape: BoxShape.circle,
                      ),
                      child: CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(userProvider.user?.profileImage ?? userPlaceholder),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      userProvider.user?.fullName ?? "",
                      style: GoogleFonts.lato(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${userProvider.user?.organizationName} ${userProvider.user?.ssm ?? ''}',
                      style: GoogleFonts.poppins(fontSize: 12),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Text(
                      userProvider.user?.email ?? "",
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                  ],
                )
                //circleAvatar
                ), //UserAccountDrawerHeader

            ListTile(
              leading: const Icon(Icons.dashboard_outlined),
              title: Text('Dashboard',
                  style: GoogleFonts.poppins(
                      fontWeight:
                          _selectedPageIndex == 0 ? FontWeight.bold : null)),
              onTap: () => _onDrawerItemTapped(0),
              iconColor:
                  _selectedPageIndex == 0 ? AppColors.primary : Colors.black,
              textColor:
                  _selectedPageIndex == 0 ? AppColors.primary : Colors.black,
            ),
            ListTile(
              leading: const Icon(Icons.volunteer_activism_outlined),
              title: Text('Manage Projects',
                  style: GoogleFonts.poppins(
                      fontWeight:
                          _selectedPageIndex == 1 ? FontWeight.bold : null)),
              onTap: () => _onDrawerItemTapped(1),
              iconColor:
                  _selectedPageIndex == 1 ? AppColors.primary : Colors.black,
              textColor:
                  _selectedPageIndex == 1 ? AppColors.primary : Colors.black,
            ),
            ListTile(
              leading: const Icon(Icons.campaign_outlined),
              title: Text('Manage Speeches',
                  style: GoogleFonts.poppins(
                      fontWeight:
                          _selectedPageIndex == 2 ? FontWeight.bold : null)),
              onTap: () => _onDrawerItemTapped(2),
              iconColor:
                  _selectedPageIndex == 2 ? AppColors.primary : Colors.black,
              textColor:
                  _selectedPageIndex == 2 ? AppColors.primary : Colors.black,
            ),
            ListTile(
              leading: const Icon(Icons.groups_2_outlined),
              title: Text('Community Posts',
                  style: GoogleFonts.poppins(
                      fontWeight:
                          _selectedPageIndex == 3 ? FontWeight.bold : null)),
              onTap: () => _onDrawerItemTapped(3),
              iconColor:
                  _selectedPageIndex == 3 ? AppColors.primary : Colors.black,
              textColor:
                  _selectedPageIndex == 3 ? AppColors.primary : Colors.black,
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text('My Profile',
                  style: GoogleFonts.poppins(
                      fontWeight:
                          _selectedPageIndex == 4 ? FontWeight.bold : null)),
              onTap: () => _onDrawerItemTapped(4),
              iconColor:
                  _selectedPageIndex == 4 ? AppColors.primary : Colors.black,
              textColor:
                  _selectedPageIndex == 4 ? AppColors.primary : Colors.black,
            ),
            ListTile(
              leading: const Icon(Icons.logout_outlined),
              title: Text('Logout', style: GoogleFonts.poppins()),
              onTap: () async {
                await authProvider.signOut();

                if (authProvider.firebaseUser == null) {
                  Navigator.pushReplacementNamed(context, '/login');
                }
              },
              iconColor: Colors.red,
              textColor: Colors.red,
            ),
          ],
        ),
      ),
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedPageIndex = index;
          });
        },
        children: const <Widget>[
          Dashboard(),
          ManageProject(),
          ManageSpeech(),
          ViewPost(),
          Profile(),
        ],
      ),
    );
  }
}
