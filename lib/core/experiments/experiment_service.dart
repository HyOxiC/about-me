library;

import 'dart:math';

import 'package:flutter/foundation.dart';

enum HomeFeedExperiment { editorialFirst, dropsFirst }

class ExperimentService extends ChangeNotifier {
  ExperimentService({Random? random}) : _random = random ?? Random();

  final Random _random;

  late final HomeFeedExperiment _assigned =
      HomeFeedExperiment.values[_random.nextInt(
        HomeFeedExperiment.values.length,
      )];

  HomeFeedExperiment? _override;

  HomeFeedExperiment get effectiveVariant => _override ?? _assigned;

  HomeFeedExperiment get assignedVariant => _assigned;

  bool get isOverridden => _override != null;

  void overrideVariant(HomeFeedExperiment? variant) {
    _override = variant;
    notifyListeners();
  }

  void clearOverride() {
    _override = null;
    notifyListeners();
  }
}
