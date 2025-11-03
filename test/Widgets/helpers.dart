import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:utilities/utilities.dart';
//import 'package:get/get.dart';

export 'package:flutter_test/flutter_test.dart';
export 'package:flutter/material.dart';
// export 'package:get/get.dart';

extension pumbWidgetEnvirnment on WidgetTester {
  Future<void> pumpWidgetEnv(Widget child) {
    return pumpWidget(
      MaterialApp(
        navigatorKey: NavigationService.navigatorKey,
        home: Scaffold(
          body: child,
        ),
      ),
    );
  }
}
