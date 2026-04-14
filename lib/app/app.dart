import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:wholesumapp/core/manager/hive_manager.dart';
import 'package:wholesumapp/core/manager/session_manager.dart';
import 'package:wholesumapp/features/onboarding/presentation/view/onboarding_view.dart';

@StackedApp(
  routes: [
    AdaptiveRoute(page: OnboardingView, initial: true),
  ],
  dependencies: [
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: SnackbarService),
    LazySingleton(classType: SessionManager),
    LazySingleton(classType: HiveManager),
  ],
  logger: StackedLogger(),
)
class App {}
