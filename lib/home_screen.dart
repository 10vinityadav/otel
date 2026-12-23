import 'package:flutter/material.dart';
import 'package:flutterrific_opentelemetry/flutterrific_opentelemetry.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                loginSpan();
              },
              child: const Text('Login Span'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Action for Button 2
                debugPrint('Button 2 pressed');
              },
              child: const Text('Button 2'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Action for Button 3
                debugPrint('Button 3 pressed');
              },
              child: const Text('Button 3'),
            ),
            ElevatedButton(
              onPressed: () => context.go('/details'),
              child: const Text('Go to Next Screen'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> loginSpan() async {
    final tracer = FlutterOTel.tracer;

    final span = tracer.startSpan(
      'user.login',
      attributes: {
        'user.id': '12345',
        'user.role': 'admin',
        'login.method': 'email',
      }.toAttributes(),
    );

    try {
      await Future.delayed(const Duration(seconds: 1));
      span.setStatus(SpanStatusCode.Ok);
    } finally {
      span.end();
    }
  }
}

/*Future<void> makePayment() async {
  final stopwatch = Stopwatch()..start();

  try {
    await TraceService.trace(
      name: 'payment.process',
      attributes: {
        'payment.method': 'card',
      },
      action: () async {
        await paymentRepository.processPayment();
      },
    );

    MetricsService.increment(
      name: 'payment.success',
    );

    LogService.info('Payment completed');

  } catch (error) {
    MetricsService.increment(
      name: 'payment.failure',
    );

    LogService.event(
      name: 'payment.failed',
      attributes: {
        'error.type': error.runtimeType.toString(),
      },
    );

    rethrow;
  } finally {
    stopwatch.stop();

    MetricsService.recordDuration(
      name: 'payment.duration',
      durationMs: stopwatch.elapsedMilliseconds.toDouble(),
    );
  }
}*/
