import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wholesumapp/app/app.locator.dart';
import 'package:wholesumapp/core/manager/session_manager.dart';

// ---------------------------------------------------------------------------
// Design tokens (from Figma "Wholesum – 2026", node 3742-10008)
// ---------------------------------------------------------------------------
const _kBg = Color(0xFF1C2B3A);
const _kBlue = Color(0xFF5B9EFF);
const _kDotInactive = Color(0xFF3D4F63);
const _kTitleColor = Colors.white;
const _kSubtitleColor = Color(0xFFB0C4DE);

// ---------------------------------------------------------------------------
// Onboarding data model
// ---------------------------------------------------------------------------
class _OnboardingPage {
  final IconData icon;
  final String title;
  final String subtitle;

  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}

const List<_OnboardingPage> _pages = [
  _OnboardingPage(
    icon: Icons.timer_outlined,
    title: 'Start a session',
    subtitle:
        '5 minutes of small, focused micro-acts to build momentum everyday',
  ),
  _OnboardingPage(
    icon: Icons.bar_chart_rounded,
    title: 'Compounding insights',
    subtitle:
        "Notice what's actually working week-to-week with guilt-free metrics",
  ),
  _OnboardingPage(
    icon: Icons.bolt_rounded,
    title: 'Daily quests',
    subtitle:
        'Start and keep meaningful challenges going with daily streak activity',
  ),
  _OnboardingPage(
    icon: Icons.event_available_outlined,
    title: 'Routine check-ins',
    subtitle:
        'Schedule sessions – weekly, fortnightly, and monthly – to show up for what matters',
  ),
];

// ---------------------------------------------------------------------------
// OnboardingView
// ---------------------------------------------------------------------------
class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _next() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _finish();
    }
  }

  void _finish() {
    locator<SessionManager>().isOnboardingSeen = true;
    // TODO: navigate to login/home once that route exists
    // locator<NavigationService>().replaceWith(Routes.login);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          children: [
            // ── Page content ────────────────────────────────────────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (context, index) =>
                    _PageContent(page: _pages[index]),
              ),
            ),

            // ── Dot indicators ──────────────────────────────────────────
            _DotIndicator(
              count: _pages.length,
              current: _currentPage,
            ),
            const SizedBox(height: 32),

            // ── Continue button ─────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _next,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kBlue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    _currentPage == _pages.length - 1
                        ? 'Get Started'
                        : 'Continue',
                    style: GoogleFonts.dmSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 36),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Single page content
// ---------------------------------------------------------------------------
class _PageContent extends StatelessWidget {
  const _PageContent({required this.page});

  final _OnboardingPage page;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration
          _IllustrationIcon(icon: page.icon),
          const SizedBox(height: 48),

          // Title
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: GoogleFonts.dmSans(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: _kTitleColor,
            ),
          ),
          const SizedBox(height: 16),

          // Subtitle
          Text(
            page.subtitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.dmSans(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: _kSubtitleColor,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Illustration icon widget
// Replace Icon with Image.asset / SvgPicture.asset once final assets arrive
// ---------------------------------------------------------------------------
class _IllustrationIcon extends StatelessWidget {
  const _IllustrationIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        color: const Color(0xFF243447),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: _kBlue.withValues(alpha: 0.15),
            blurRadius: 40,
            spreadRadius: 8,
          ),
        ],
      ),
      child: Icon(
        icon,
        size: 72,
        color: _kBlue,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Dot indicator row
// ---------------------------------------------------------------------------
class _DotIndicator extends StatelessWidget {
  const _DotIndicator({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final bool active = i == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          width: active ? 20 : 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: active ? _kBlue : _kDotInactive,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
