import 'package:flutterrific_opentelemetry/flutterrific_opentelemetry.dart';

class LogService {
  static final logger = FlutterOTel.logger('flutter-app');

  /// Information log
  static void info(String message) {
    logger.info(message);
  }

  /// Warning log
  static void warning(String message) {
    logger.warn(message);
  }

  /// Error log
  static void error(String message) {
    logger.error(message);
  }

  /// Structured business event
  static void event({
    required String name,
    required Map<String, Object> attributes,
  }) {
    logger.emitEvent(name, body: name, attributes: attributes.toAttributes());
  }
}

/*LogService.info('User opened dashboard');

LogService.warning('Product cache unavailable');

LogService.error('Payment processing failed');

LogService.event(
name: 'checkout.completed',
attributes: {
'payment.method': 'card',
'checkout.status': 'success',
},
);*/
