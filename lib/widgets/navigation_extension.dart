import 'package:flutter/material.dart';

extension NavigationExtension on BuildContext {
  /// Navigate to a new page using MaterialPageRoute
  Future<T?> push<T extends Object?>(Widget page) {
    return Navigator.push<T>(
      this,
      MaterialPageRoute<T>(
        builder: (_) => page,
      ),
    );
  }

  /// Navigate to a new page and remove current page from stack
  Future<T?> pushReplacement<T extends Object?, TO extends Object?>(
    Widget page, {
    TO? result,
  }) {
    return Navigator.pushReplacement<T, TO>(
      this,
      MaterialPageRoute<T>(
        builder: (_) => page,
      ),
      result: result,
    );
  }

  /// Navigate to a new page and remove all previous pages from stack
  Future<T?> pushAndRemoveUntil<T extends Object?>(
    Widget page,
    bool Function(Route<dynamic>) predicate,
  ) {
    return Navigator.pushAndRemoveUntil<T>(
      this,
      MaterialPageRoute<T>(
        builder: (_) => page,
      ),
      predicate,
    );
  }

  /// Pop the current page from the navigation stack
  void pop<T extends Object?>([T? result]) {
    Navigator.pop<T>(this, result);
  }

  /// Check if the current route can be popped
  bool canPop() {
    return Navigator.canPop(this);
  }
}
