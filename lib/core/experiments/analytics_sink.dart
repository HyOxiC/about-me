library;

import 'dart:developer' as dev;

abstract interface class AnalyticsSink {
  void logExposure(String experimentId, String variant);
  void logImpression(String sectionId);
  void logClick(String sectionId, {String? productId});
  void logEvent(String name, [Map<String, dynamic>? params]);
}

final class DebugConsoleAnalyticsSink implements AnalyticsSink {
  final List<Map<String, dynamic>> _eventLog = [];

  List<Map<String, dynamic>> get eventLog => List.unmodifiable(_eventLog);

  @override
  void logClick(String sectionId, {String? productId}) {
    final event = {
      'type': 'click',
      'section_id': sectionId,
      if (productId != null) 'product_id': productId,
      'timestamp': DateTime.now().toIso8601String(),
    };
    _eventLog.add(event);
    dev.log('CLICK: $sectionId ${productId ?? ''}', name: 'Analytics');
  }

  @override
  void logEvent(String name, [Map<String, dynamic>? params]) {
    final event = {
      'type': 'custom',
      'name': name,
      if (params != null) ...params,
      'timestamp': DateTime.now().toIso8601String(),
    };
    _eventLog.add(event);
    dev.log('EVENT: $name ${params ?? ''}', name: 'Analytics');
  }

  @override
  void logExposure(String experimentId, String variant) {
    final event = {
      'type': 'exposure',
      'experiment_id': experimentId,
      'variant': variant,
      'timestamp': DateTime.now().toIso8601String(),
    };
    _eventLog.add(event);
    dev.log('EXPOSURE: $experimentId -> $variant', name: 'Analytics');
  }

  @override
  void logImpression(String sectionId) {
    final event = {
      'type': 'impression',
      'section_id': sectionId,
      'timestamp': DateTime.now().toIso8601String(),
    };
    _eventLog.add(event);
    dev.log('IMPRESSION: $sectionId', name: 'Analytics');
  }
}
