import 'package:flutterrific_opentelemetry/flutterrific_opentelemetry.dart';

class TraceService {
  static final tracer = FlutterOTel.tracer;

  /// Start a trace span.
  static Future<T> trace<T>({
    required String name,
    required Future<T> Function() action,
    Map<String, Object>? attributes,
  }) async {
    final span = tracer.startSpan(
      name,
      kind: SpanKind.internal,
      attributes: attributes?.toAttributes(),
    );

    try {
      final result = await action();
      span.setStatus(SpanStatusCode.Ok);
      return result;
    } catch (error, stackTrace) {
      span.recordException(error, stackTrace: stackTrace);
      span.setStatus(SpanStatusCode.Error, 'Operation failed');
      rethrow;
    } finally {
      span.end();
    }
  }
}

/*final user = await TraceService.trace(
name: 'user.login',
attributes: {
'feature': 'authentication',
},
action: () async {
return await authRepository.login(
email,
password,
);
},
);*/
