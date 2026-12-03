import 'package:example_example/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the demo and requests install parameters', (tester) async {
    const channel = MethodChannel('apptrace_flutter_plugin');
    final calls = <String>[];
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(const MyApp());

    expect(find.text('Apptrace Flutter Plugin Demo'), findsOneWidget);
    expect(calls, ['init', 'registerWakeUp']);

    await tester.tap(find.text('获取参数'));
    await tester.pump();

    expect(calls.last, 'getInstall');
  });
}
