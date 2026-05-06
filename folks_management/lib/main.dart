
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:folks_management/firebase_options.dart';
import 'package:folks_management/providers/activity_provider.dart';
import 'package:folks_management/providers/auth_provider.dart';
import 'package:folks_management/providers/post_provider.dart';
import 'package:folks_management/providers/user_provider.dart';
import 'package:folks_management/screens/add_project.dart';
import 'package:folks_management/screens/add_speech.dart';
import 'package:folks_management/screens/attendees.dart';
import 'package:folks_management/screens/dashboard.dart';
import 'package:folks_management/screens/edit_project.dart';
import 'package:folks_management/screens/edit_speech.dart';
import 'package:folks_management/screens/home_screen.dart';
import 'package:folks_management/screens/login.dart';
import 'package:folks_management/screens/manage_project.dart';
import 'package:folks_management/screens/manage_speech.dart';
import 'package:folks_management/screens/pdfviewer.dart';
import 'package:folks_management/screens/profile.dart';
import 'package:folks_management/screens/project_details.dart';
import 'package:folks_management/screens/recording.dart';
import 'package:folks_management/screens/signup.dart';
import 'package:folks_management/screens/speech_details.dart';
import 'package:folks_management/screens/terms.dart';
import 'package:folks_management/screens/view_post.dart';
import 'package:folks_management/theming/custom_themes.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => UserProvider()),
          ChangeNotifierProvider(create: (_) => ActivityProvider()),
          ChangeNotifierProvider(create: (_) => PostProvider()),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner:false,
          theme: CustomTheme.lightTheme,
          darkTheme: CustomTheme.darkTheme,
          initialRoute: '/login',
          routes: {
            '/login': (context) => Login(),
            '/signup': (context) => SignUp(),
            '/terms': (context) => const Terms(),
            '/homeScreen': (context) => const HomeScreen(),
            '/dashboard': (context) => const Dashboard(),
            '/profile': (context) => const Profile(),
            '/pdfViewer': (context) => const PDFViewerCachedFromUrl(),
            '/manageProject': (context) => const ManageProject(),
            '/manageSpeech': (context) => const ManageSpeech(),
            '/projectDetail': (context) => const ProjectDetail(),
            '/speechDetail': (context) => const SpeechDetail(),
            '/attendees': (context) => const Attendees(),
            '/recording': (context) => const Recording(),
            '/viewPost': (context) => const ViewPost(),
            '/addProject': (context) => const AddProject(),
            '/editProject': (context) => const EditProject(),
            '/addSpeech': (context) => const AddSpeech(),
            '/editSpeech': (context) => const EditSpeech(),




          },
        ));
  }
}
