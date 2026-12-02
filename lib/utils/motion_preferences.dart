import 'package:flutter/widgets.dart';

import 'motion_preference_stub.dart'
    if (dart.library.js_interop) 'motion_preference_web.dart';

/// Flutter Web does not consistently expose the browser media preference in
/// accessibilityFeatures. Bridge it to MediaQuery for every existing widget,
/// while retaining the native platform's accessibility settings.
class MotionPreferences extends StatefulWidget {
  const MotionPreferences({super.key, required this.child});

  final Widget child;

  static bool get platformDisablesAnimations =>
      prefersReducedMotion ||
      WidgetsBinding
          .instance
          .platformDispatcher
          .accessibilityFeatures
          .disableAnimations;

  @override
  State<MotionPreferences> createState() => _MotionPreferencesState();
}

class _MotionPreferencesState extends State<MotionPreferences> {
  late bool _reduced = prefersReducedMotion;
  late final void Function() _stopListening;

  @override
  void initState() {
    super.initState();
    _stopListening = listenToMotionPreference(() {
      if (mounted) setState(() => _reduced = prefersReducedMotion);
    });
  }

  @override
  void dispose() {
    _stopListening();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = MediaQuery.of(context);
    return MediaQuery(
      data: data.copyWith(
        disableAnimations: data.disableAnimations || _reduced,
      ),
      child: widget.child,
    );
  }
}
