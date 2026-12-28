part of 'pwd_reseted_view.dart';

class PwdResetedViewController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final AnimationController animation;
  late final Animation<double> opacity;
  late final Animation<double> scale;
  late final Animation<double> starOpacity;

  @override
  void onInit() {
    super.onInit();
    animation = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    opacity = CurvedAnimation(
      parent: animation,
      curve: const Interval(0, 0.2, curve: Curves.easeIn),
    );

    starOpacity = CurvedAnimation(
      parent: animation,
      curve: const Interval(0.5, 0.7, curve: Curves.easeIn),
    );

    scale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 1.28,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 400,
      ),
      TweenSequenceItem(tween: ConstantTween(1.28), weight: 1350),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.28,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 250,
      ),
    ]).animate(animation);
  }

  @override
  void onReady() {
    super.onReady();
    Future.delayed(Duration(milliseconds: 300), () {
      if (!isClosed) animation.forward();
    });
  }

  void goToLogin() => Get.offAllNamed('/loginScreen');

  @override
  void onClose() {
    animation.dispose();
    super.onClose();
  }
}
