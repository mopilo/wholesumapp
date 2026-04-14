import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:wholesumapp/app/app.locator.dart';
import 'package:wholesumapp/app/app.router.dart';
import 'package:wholesumapp/core/manager/hive_manager.dart';
import 'package:wholesumapp/core/manager/session_manager.dart';
import 'package:wholesumapp/utils/extensions.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  await locator<SessionManager>().initializeSession();
  await initializeDB();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: OverlaySupport.global(
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark,
          child: MaterialApp(
            title: 'Wholesum',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              bottomSheetTheme: const BottomSheetThemeData(
                backgroundColor: Colors.transparent,
              ),
              useMaterial3: true,
              fontFamily: GoogleFonts.dmSans().fontFamily,
            ),
            navigatorKey: context.navigatorKey,
            onGenerateRoute: context.onGenerateRoute,
            navigatorObservers: context.navigatorObservers,
            initialRoute: Routes.onboardingView,
          ),
        ),
      ),
    );
  }
}
