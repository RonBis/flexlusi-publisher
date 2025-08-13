import 'dart:async';

import 'package:flutter/foundation.dart';

abstract class ViewModel extends ChangeNotifier {
  FutureOr<void> init() {}
}
