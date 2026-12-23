import 'package:flutter/material.dart';
import 'package:flutterrific_opentelemetry/flutterrific_opentelemetry.dart';
import 'package:go_router/go_router.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int _counter = 0;
  bool _isLoading = false;
  final logger = FlutterOTel.logger("my-logger");

  void _getLogs() {
    logger.info("Used clicked logs button");
  }

  void _incrementCounter() {
    // You can manually track interactions
    FlutterOTel.interactionTracker.trackButtonClick(
      context,
      'increment_button',
    );

    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('title test'),
      ),
      body: Center(
        // Wrap with error boundary to catch rendering errors
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            // Using widget extension to track user interaction
            const SizedBox(height: 20),
            // Using widget extension to track text input
            TextField(
              decoration: const InputDecoration(
                labelText: 'Enter something',
                border: OutlineInputBorder(),
              ),
            ).withOTelTextFieldTracking('demo_text_field'),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _getLogs, child: Text('Get logs')),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: Text('Go Back'),
            ),
          ],
        ).withOTelErrorBoundary('home_page'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
