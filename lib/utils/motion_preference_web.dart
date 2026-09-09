import 'dart:js_interop';

@JS('window.matchMedia')
external _MediaQueryList _matchMedia(JSString query);

extension type _MediaQueryList(JSObject _) implements JSObject {
  external bool get matches;
  external void addEventListener(JSString type, JSFunction listener);
  external void removeEventListener(JSString type, JSFunction listener);
}

_MediaQueryList get _motionQuery =>
    _matchMedia('(prefers-reduced-motion: reduce)'.toJS);

bool get prefersReducedMotion => _motionQuery.matches;

void Function() listenToMotionPreference(void Function() onChanged) {
  final query = _motionQuery;
  final listener = onChanged.toJS;
  query.addEventListener('change'.toJS, listener);
  return () => query.removeEventListener('change'.toJS, listener);
}
