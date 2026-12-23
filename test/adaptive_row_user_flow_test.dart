import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:progressive_ui/progressive_ui.dart';

void main() {
  testWidgets(
      'reveals progressively lower-priority controls as the view widens', (
    tester,
  ) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.binding.setSurfaceSize(const Size(100, 400));

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => SizedBox(
              width: MediaQuery.sizeOf(context).width,
              child: AdaptiveRow(
                spacing: 8,
                children: const [
                  AdaptiveChild(
                    order: 0,
                    child: SizedBox(
                      width: 60,
                      height: 40,
                      child: Center(child: Text('Home')),
                    ),
                  ),
                  AdaptiveChild(
                    order: 1,
                    child: SizedBox(
                      width: 60,
                      height: 40,
                      child: Center(child: Text('Filters')),
                    ),
                  ),
                  AdaptiveChild(
                    order: 2,
                    child: SizedBox(
                      width: 60,
                      height: 40,
                      child: Center(child: Text('Settings')),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Home').hitTestable(), findsOneWidget);
    expect(find.text('Filters').hitTestable(), findsNothing);
    expect(find.text('Settings').hitTestable(), findsNothing);

    await tester.binding.setSurfaceSize(const Size(240, 400));
    await tester.pump();

    expect(find.text('Home').hitTestable(), findsOneWidget);
    expect(find.text('Filters').hitTestable(), findsOneWidget);
    expect(find.text('Settings').hitTestable(), findsOneWidget);
  });
}
