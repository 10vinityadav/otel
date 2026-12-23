import 'package:flutter/material.dart';
import 'package:flutterrific_opentelemetry/flutterrific_opentelemetry.dart';
import 'package:go_router/go_router.dart';
import 'package:otel/details_screen.dart';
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
    enableAutoLogEvents: true,
    detectPlatformResources: true,
    secure: false,
  );

  // Capture Flutter framework errors
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterOTel.reportError('FlutterError', details.exception, details.stack);
  };

  runApp(const MyApp());
}

final GoRouter _router = GoRouter(
  observers: [FlutterOTel.routeObserver],
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const HomeScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'details',
          builder: (BuildContext context, GoRouterState state) {
            return const DetailsScreen();
          },
        ),
      ],
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }
}
