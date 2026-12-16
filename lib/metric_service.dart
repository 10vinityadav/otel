import 'package:flutterrific_opentelemetry/flutterrific_opentelemetry.dart';

class MetricsService {
  static final meter = FlutterOTel.meter(name: 'flutter-app-metrics');

  /// Record a counter.
  static void increment({required String name, int value = 1}) {
    meter.createCounter(name: name, unit: '{count}').add(value);
  }

  /// Record a duration histogram.
  static void recordDuration({
    required String name,
    required double durationMs,
  }) {
    FlutterOTelMetrics.recordMetric(
      name: name,
      value: durationMs,
      unit: 'ms',
      metricType: 'histogram',
    );
  }

  /// Record a numeric measurement.
  static void recordValue({
    required String name,
    required double value,
    String unit = '1',
  }) {
    FlutterOTelMetrics.recordMetric(
      name: name,
      value: value,
      unit: unit,
      metricType: 'gauge',
    );
  }
}

/*
// Login success
MetricsService.increment(
name: 'login.success',
);

// Login failure
MetricsService.increment(
name: 'login.failure',
);

// API duration
MetricsService.recordDuration(
name: 'api.response.duration',
durationMs: 250,
);

// Current queue size
MetricsService.recordValue(
name: 'app.queue.size',
value: 10,
unit: '{item}',
);*/
