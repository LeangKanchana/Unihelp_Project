part of 'splash_screen_view.dart';

class SplashScreenViewController extends GetxController
    with GetSingleTickerProviderStateMixin {
  static const _duration = Duration(milliseconds: 4800);

  // Change this to your onboarding route.
  static const _nextRoute = '/onboarding';

  late final AnimationController animation;

  /// (time in seconds, x, y) as fractions of the screen size.
  static const _path = <(double, double, double)>[
    // 1. Bottom right: comes in, then goes back.
    (0.00, 1.20, 1.10),
    (0.50, 0.86, 0.94),
    (1.00, 1.20, 1.10),
    // 2. Top left (same time twice = jump while off screen).
    (1.00, -0.20, -0.10),
    (1.50, 0.14, 0.06),
    (2.00, -0.20, -0.10),
    // 3. Top right.
    (2.00, 1.20, -0.10),
    (2.50, 0.86, 0.06),
    (3.00, 1.20, -0.10),
    // 4. Bottom left: comes in, then _fly() takes over.
    (3.00, -0.20, 1.10),
    (3.40, 0.14, 0.94),
  ];

  double get seconds => animation.value * _duration.inMilliseconds / 1000;

  @override
  void onInit() {
    super.onInit();
    animation = AnimationController(vsync: this, duration: _duration);
  }

  @override
  void onReady() {
    super.onReady();
    _start();
  }

  Future<void> _start() async {
    // Wait until the screen is really visible.
    await WidgetsBinding.instance.waitUntilFirstFrameRasterized;

    // Load the owl before it needs to appear.
    final context = Get.context;
    if (context != null && context.mounted) {
      await precacheImage(
        const AssetImage('assets/images/splash_img/mascot.png'),
        context,
      );
    }

    // Short pause while the phone's own launch screen goes away.
    await Future.delayed(const Duration(milliseconds: 500));
    if (isClosed) return;

    await animation.forward();
    if (!isClosed) Get.offNamed(_nextRoute);
  }

  /// One smooth glide from the bottom left to the center (0 to 1).
  double _fly(double time) =>
      Curves.easeOutCubic.transform(_progress(time, 3.40, 4.10));

  Offset owlPosition(double time) {
    if (time > 3.40) {
      return Offset.lerp(
        const Offset(0.14, 0.94),
        const Offset(0.50, 0.39),
        _fly(time),
      )!;
    }
    for (var i = 1; i < _path.length; i++) {
      final (endTime, endX, endY) = _path[i];
      if (time <= endTime) {
        final (startTime, startX, startY) = _path[i - 1];
        final t = (time - startTime) / (endTime - startTime);
        return Offset(
          lerpDouble(startX, endX, t)!,
          lerpDouble(startY, endY, t)!,
        );
      }
    }
    return Offset(_path.last.$2, _path.last.$3);
  }

  /// Rotation in turns. At each corner the feet point into the corner,
  /// so they stay off screen.
  double owlTurns(double time) {
    if (time < 1.00) return -0.125; // bottom right
    if (time < 2.00) return 0.375; // top left
    if (time < 3.00) return 0.625; // top right
    // Bottom left: starts tilted, then spins upright.
    return lerpDouble(0.125, 1.0, _fly(time))!;
  }

  /// The title slides up from below the screen.
  double titleTop(double time) {
    final t = Curves.easeOut.transform(_progress(time, 3.90, 4.45));
    return lerpDouble(1.05, 0.49, t)!;
  }

  double _progress(double time, double start, double end) =>
      ((time - start) / (end - start)).clamp(0.0, 1.0);

  @override
  void onClose() {
    animation.dispose();
    super.onClose();
  }
}
