import 'dart:io';

import 'package:bmi_calculator/app.dart';
import 'package:bmi_calculator/core/theme/app_theme.dart';
import 'package:bmi_calculator/features/bmi/domain/bmi_result.dart';
import 'package:bmi_calculator/features/bmi/presentation/bmi_result_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Renders both screens at the Figma frame size so they can be compared with
/// the design and used as the screenshots in the README.
Future<void> _loadPoppins() async {
  const files = [
    'assets/fonts/Poppins-Regular.ttf',
    'assets/fonts/Poppins-Medium.ttf',
    'assets/fonts/Poppins-SemiBold.ttf',
    'assets/fonts/Poppins-Bold.ttf',
  ];
  final loader = FontLoader('Poppins');
  for (final path in files) {
    final bytes = File(path).readAsBytesSync();
    loader.addFont(
      Future.value(ByteData.view(Uint8List.fromList(bytes).buffer)),
    );
  }
  await loader.load();

  // Material Icons ship with the SDK rather than the app bundle, so walk up
  // from the test runner until the SDK's font folder shows up.
  File? iconFile;
  var dir = File(Platform.resolvedExecutable).parent;
  for (var depth = 0; depth < 8; depth++) {
    final candidate = File(
      '${dir.path}/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
    if (candidate.existsSync()) {
      iconFile = candidate;
      break;
    }
    final sdkFont = File(
      '${dir.path}/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
    if (sdkFont.existsSync()) {
      iconFile = sdkFont;
      break;
    }
    dir = dir.parent;
  }
  if (iconFile != null) {
    final icons = FontLoader('MaterialIcons');
    icons.addFont(
      Future.value(
        ByteData.view(Uint8List.fromList(iconFile.readAsBytesSync()).buffer),
      ),
    );
    await icons.load();
  }
}

void main() {
  setUpAll(_loadPoppins);

  testWidgets('input screen matches the design frame', (tester) async {
    tester.view.physicalSize = const Size(414, 896);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const BmiCalculatorApp());
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(BmiCalculatorApp),
      matchesGoldenFile('goldens/input_screen.png'),
    );
  });

  testWidgets('result screen matches the design frame', (tester) async {
    tester.view.physicalSize = const Size(414, 896);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const BmiResultPage(result: BmiResult(19.5)),
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(BmiResultPage),
      matchesGoldenFile('goldens/result_screen.png'),
    );
  });
}
