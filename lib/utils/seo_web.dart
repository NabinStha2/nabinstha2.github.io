import 'dart:js_interop';

@JS('portfolioSetPage')
external JSFunction? get _setPage;

void updatePageMetadata(String route) =>
    _setPage?.callAsFunction(null, route.toJS);
