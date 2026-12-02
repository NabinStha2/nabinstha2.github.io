import 'package:flutter/widgets.dart';

import 'seo_stub.dart' if (dart.library.js_interop) 'seo_web.dart';

/// Keeps metadata in sync on navigation and browser back. Dialogs and image
/// previews intentionally leave the underlying page's metadata unchanged.
class PortfolioRouteObserver extends NavigatorObserver {
  void _update(Route<dynamic>? route) {
    if (route is PageRoute) {
      updatePageMetadata(route.settings.name ?? '/');
    }
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _update(route);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _update(previousRoute);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      _update(newRoute);
}
