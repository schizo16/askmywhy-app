import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension SafePop on BuildContext {
  void safePop({String fallback = '/home'}) {
    try {
      if (canPop()) {
        pop();
      } else {
        go(fallback);
      }
    } catch (_) {
      go(fallback);
    }
  }
}
