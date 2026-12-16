import 'package:flutter/material.dart';
import 'package:flutterrific_opentelemetry/flutterrific_opentelemetry.dart';
import 'package:otel/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize OpenTelemetry
  await FlutterOTel.initialize(
    serviceName: 'flutter-otel-demo',
    serviceVersion: '1.0.0',
    // Android emulator:
    endpoint: 'http://192.168.1.3:4317',
    // Enable all telemetry signals
    enableMetrics: true,
    enableLogs: true,
    secure: false,
  );

  // Capture Flutter framework errors
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterOTel.reportError('FlutterError', details.exception, details.stack);
  };

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      navigatorObservers: [FlutterOTel.routeObserver],
      home: const HomeScreen(),
    );
  }
}
