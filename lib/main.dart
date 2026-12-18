import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_store_plus/media_store_plus.dart';
import 'package:user_feedback/bloc/auth_bloc.dart';
import 'package:user_feedback/bloc/feedback_bloc.dart';
import 'package:user_feedback/core/service_locator.dart';
import 'package:user_feedback/firebase_options.dart';
import 'package:user_feedback/services/auth_service.dart';
import 'package:user_feedback/ui/google_sign_in.dart';
import 'package:google_sign_in/google_sign_in.dart' as asi;
import 'package:user_feedback/ui/user_detail.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await asi.GoogleSignIn.instance.initialize();
  setupLocator();
  await MediaStore.ensureInitialized();
  MediaStore.appFolder = 'UserFeedback';
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc()),
        BlocProvider(create: (_) => FeedbackBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: sl<AuthService>().currentUser != null
            ? const UserDetail()
            : const GoogleSignIn(),
      ),
    );
  }
}
