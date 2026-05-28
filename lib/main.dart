import 'dart:async';
import 'package:golub/src/core/utils/refined_logger.dart';
import 'package:golub/src/feature/app/logic/app_runner.dart';

void main() => runZonedGuarded(
      () => const AppRunner().initializeAndRun(),
      logger.logZoneError,
    );