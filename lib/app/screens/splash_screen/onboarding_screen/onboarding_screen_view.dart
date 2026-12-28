import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unihlep_project/app/shared/themes/app_colors.dart';

part 'onboarding_screen_binding.dart';
part 'onboarding_screen_controller.dart';

class OnboardingScreenView extends GetView<OnboardingScreenViewController> {
  const OnboardingScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgsplash,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final height = constraints.maxHeight;

          return Stack(
            children: [
              Positioned.fill(
                child: PageView.builder(
                  controller: controller.pageController,
                  onPageChanged: (index) => controller.page.value = index,
                  itemCount: controller.pages.length,
                  itemBuilder: (context, index) =>
                      _buildSlide(index, height * 0.27),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: height * 0.29 + 246,
                child: Column(
                  children: [
                    Obx(_buildDots),
                    SizedBox(height: 14),
                    Obx(
                      () => _buildButton(
                        label: controller.isLastPage ? 'Get Started' : 'Next',
                        width: 128,
                        color: AppColors.bgBtnyellow,
                        onPressed: controller.next,
                      ),
                    ),
                    SizedBox(height: 14),
                    _buildButton(
                      label: 'Skip',
                      width: 82,
                      color: Colors.white,
                      onPressed: controller.finish,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// A page that fades while it slides.
  Widget _buildSlide(int index, double top) {
    return AnimatedBuilder(
      animation: controller.pageController,
      builder: (context, child) {
        var distance = 0.0;
        final pager = controller.pageController;
        if (pager.hasClients && pager.position.haveDimensions) {
          distance = ((pager.page ?? 0) - index).abs().clamp(0.0, 1.0);
        }
        return Opacity(opacity: 1 - distance, child: child);
      },
      child: Padding(
        padding: EdgeInsets.only(top: top),
        child: Align(
          alignment: Alignment.topCenter,
          child: _buildPage(controller.pages[index]),
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          SizedBox(
            height: 170,
            child: Center(
              child: _PulsingImage(image: item.image, height: item.imageHeight),
            ),
          ),
          SizedBox(height: 14),
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: GoogleFonts.fredoka(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.mainTxt,
            ),
          ),
          SizedBox(height: 6),
          Text(
            item.subtitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 13, color: AppColors.mainTxt),
          ),
        ],
      ),
    );
  }

  Widget _buildDots() {
    final currentPage = controller.page.value;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(controller.pages.length, (index) {
        final isActive = currentPage == index;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => controller.goToPage(index),
          child: Padding(
            // Bigger tap area around the small dot.
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: AnimatedContainer(
              duration: Duration(milliseconds: 250),
              width: isActive ? 28 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: AppColors.mainTxt.withValues(alpha: isActive ? 1 : 0.25),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildButton({
    required String label,
    required double width,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: width,
      height: 36,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: AppColors.mainTxt,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.fredoka(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _PulsingImage extends StatefulWidget {
  const _PulsingImage({required this.image, required this.height});

  final String image;
  final double height;

  @override
  State<_PulsingImage> createState() => _PulsingImageState();
}

class _PulsingImageState extends State<_PulsingImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
  )..repeat(reverse: true);

  late final Animation<double> _scale = Tween<double>(
    begin: 1,
    end: 0.8,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: Image.asset(
        widget.image,
        height: widget.height,
        fit: BoxFit.contain,
      ),
    );
  }
}
