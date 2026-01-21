import 'dart:js_interop';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'waitlist_service.dart';

@JS('window.open')
external void _windowOpen(String url, String target);

void _launchUrl(String url) {
  _windowOpen(url, '_blank');
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SelectionArea(
        child: SingleChildScrollView(
          child: Column(
            children: const [
              HeroSection(),
              HowItWorksSection(),
              WhyAutonetSection(),
              SafetySection(),
              LocationSection(),
              WaitlistSection(),
              FooterSection(),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// COLOR PALETTE
// =============================================================================

class AppColors {
  static const deepOcean = Color(0xFF0A4D68);
  static const ocean = Color(0xFF088395);
  static const seafoam = Color(0xFF05BFDB);
  static const sand = Color(0xFFF8F4E9);
  static const sunset = Color(0xFFE8985E);
  static const gold = Color(0xFFD4A853);
  static const white = Colors.white;
  static const textDark = Color(0xFF1A1A2E);
  static const textMuted = Color(0xFF6B7280);
}

// =============================================================================
// HERO SECTION
// =============================================================================

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 800;

    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFFB8E0F0), // Light sky blue
                Colors.white, // Fade to white to blend with waves
              ],
            ),
          ),
          child: Container(
            // Radial gradient for sun area
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-1.0 + (isWide ? 0.2 : 0.3), -1.0 + (isWide ? 0.2 : 0.15)),
                radius: isWide ? 0.55 : 0.65,
                colors: [
                  Colors.white,
                  Colors.white.withValues(alpha: 0.8),
                  Colors.white.withValues(alpha: 0),
                ],
                stops: const [0.0, 0.3, 1.0],
              ),
            ),
            child: Stack(
            children: [
              // Sun animation in top left
              Positioned(
                top: isWide ? 20 : 10,
                left: isWide ? 20 : 10,
                child: Lottie.asset(
                  'assets/Weather-sunny.json',
                  width: isWide ? 180 : 120,
                  height: isWide ? 180 : 120,
                ),
              ),
              SafeArea(
                bottom: false,
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isWide ? 80 : 24,
                      vertical: isWide ? 80 : 48,
                    ),
                    child: Column(
                      children: [
                        // Logo (light version for white background)
                        Opacity(
                          opacity: 0.3,
                          child: Image.network(
                            'https://i.ibb.co/yqBTks0/logo-normal.png',
                            height: isWide ? 32 : 24,
                            filterQuality: FilterQuality.high,
                          ),
                        ),
                        SizedBox(height: isWide ? 80 : 48),
                        // Main headline
                        Text(
                          'The boat sails itself',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: isWide ? 64 : 40,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Subheadline
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 600),
                          child: Text(
                            'Autonomous electric yachts for day trips and getaways. No sailing skills required.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: isWide ? 22 : 18,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textMuted,
                              height: 1.5,
                            ),
                          ),
                        ),
                        SizedBox(height: isWide ? 48 : 32),
                        // CTA Button
                        _HeroCTAButton(isWide: isWide),
                        SizedBox(height: isWide ? 10 : 8),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          ),
        ),
        // Lottie waves
        Stack(
          children: [
            // Background that extends to connect with next section
            Positioned.fill(
              child: Column(
                children: [
                  Expanded(child: Container(color: Colors.white)),
                  Expanded(child: Container(color: const Color(0xFF6BC7E3))),
                ],
              ),
            ),
            // The actual waves
            SizedBox(
              width: double.infinity,
              height: isWide ? 200 : 160,
              child: ClipRect(
                child: OverflowBox(
                  maxHeight: double.infinity,
                  alignment: const Alignment(0, -0.15),
                  child: Lottie.asset(
                    'assets/ocean_waves.json',
                    fit: BoxFit.fitWidth,
                    width: double.infinity,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroCTAButton extends StatelessWidget {
  final bool isWide;

  const _HeroCTAButton({required this.isWide});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 500),
        );
        // Scroll to waitlist section
        final waitlistContext = waitlistKey.currentContext;
        if (waitlistContext != null) {
          Scrollable.ensureVisible(
            waitlistContext,
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeInOut,
          );
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.deepOcean,
        foregroundColor: AppColors.white,
        padding: EdgeInsets.symmetric(
          horizontal: isWide ? 40 : 32,
          vertical: isWide ? 20 : 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
        ),
        elevation: 0,
      ),
      child: Text(
        'Join the waitlist',
        style: GoogleFonts.inter(
          fontSize: isWide ? 18 : 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// Global key for scrolling to waitlist
final waitlistKey = GlobalKey();

// =============================================================================
// HOW IT WORKS SECTION
// =============================================================================

class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 1000; // 3 cards (280px) + 2 gaps (32px) + padding

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF6BC7E3), // Match wave bottom color
            Color(0xFF0A4D68), // Deep ocean
          ],
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 100 : 64,
      ),
      child: Column(
        children: [
          Text(
            'How it works',
            style: GoogleFonts.inter(
              fontSize: isWide ? 40 : 32,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Three steps to your perfect day on the water',
            style: GoogleFonts.inter(
              fontSize: isWide ? 18 : 16,
              color: AppColors.white.withValues(alpha: 0.8),
            ),
          ),
          SizedBox(height: isWide ? 64 : 48),
          isWide
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    _HowItWorksCard(
                      step: '1',
                      title: 'Book',
                      description:
                          'Pick your boat, date, and destination in the app',
                      icon: Icons.calendar_today_outlined,
                    ),
                    SizedBox(width: 32),
                    _HowItWorksCard(
                      step: '2',
                      title: 'Board',
                      description: 'Show up at the marina. Your boat is ready.',
                      icon: Icons.directions_walk_outlined,
                    ),
                    SizedBox(width: 32),
                    _HowItWorksCard(
                      step: '3',
                      title: 'Drift',
                      description:
                          'The yacht takes you there. You just enjoy.',
                      icon: Icons.wb_sunny_outlined,
                    ),
                  ],
                )
              : Column(
                  children: const [
                    _HowItWorksCard(
                      step: '1',
                      title: 'Book',
                      description:
                          'Pick your boat, date, and destination in the app',
                      icon: Icons.calendar_today_outlined,
                    ),
                    SizedBox(height: 24),
                    _HowItWorksCard(
                      step: '2',
                      title: 'Board',
                      description: 'Show up at the marina. Your boat is ready.',
                      icon: Icons.directions_walk_outlined,
                    ),
                    SizedBox(height: 24),
                    _HowItWorksCard(
                      step: '3',
                      title: 'Drift',
                      description:
                          'The yacht takes you there. You just enjoy.',
                      icon: Icons.wb_sunny_outlined,
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class _HowItWorksCard extends StatelessWidget {
  final String step;
  final String title;
  final String description;
  final IconData icon;

  const _HowItWorksCard({
    required this.step,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 900;

    return Container(
      width: isWide ? 280 : double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              size: 28,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: AppColors.white.withValues(alpha: 0.8),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// WHY AUTONET SECTION
// =============================================================================

class WhyAutonetSection extends StatelessWidget {
  const WhyAutonetSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 900;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.sand,
        image: const DecorationImage(
          image: NetworkImage('https://i.ibb.co/jPsMM52G/why.png'),
          fit: BoxFit.cover,
          alignment: Alignment.topRight,
        ),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24,
          vertical: isWide ? 100 : 64,
        ),
        child: Column(
          children: [
            Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: const [
              _WhyCard(
                icon: Icons.person_off_outlined,
                title: 'No skipper',
                description:
                    "True privacy — it's just you and your group",
              ),
              _WhyCard(
                icon: Icons.eco_outlined,
                title: 'No fuel',
                description:
                    'Solar-electric, unlimited guilt-free cruising',
              ),
              _WhyCard(
                icon: Icons.psychology_outlined,
                title: 'No skills',
                description:
                    'AI handles navigation, you handle the vibes',
              ),
              _WhyCard(
                icon: Icons.event_available_outlined,
                title: 'No week minimums',
                description:
                    'Book 4 hours for sunset, or 4 days for island hopping',
              ),
            ],
          ),
        ],
        ),
      ),
    );
  }
}

class _WhyCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _WhyCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 600;

    return Container(
      width: isWide ? 280 : double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepOcean.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.sunset.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 24,
              color: AppColors.sunset,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: AppColors.textMuted,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// SAFETY SECTION
// =============================================================================

class SafetySection extends StatelessWidget {
  const SafetySection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 900;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        image: const DecorationImage(
          image: NetworkImage('https://i.ibb.co/WpvTsyJ1/safety.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24,
          vertical: isWide ? 100 : 64,
        ),
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.6),
        ),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.ocean.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.verified_user_outlined,
                size: 32,
                color: AppColors.ocean,
              ),
            ),
          const SizedBox(height: 24),
          Text(
            'Safety first, always',
            style: GoogleFonts.inter(
              fontSize: isWide ? 40 : 32,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Text(
              'Autonomous doesn\'t mean alone. You\'re always connected.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: isWide ? 18 : 16,
                color: AppColors.textMuted,
              ),
            ),
          ),
          SizedBox(height: isWide ? 48 : 32),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: const [
              _SafetyChip(icon: Icons.support_agent, label: '24/7 shore monitoring'),
              _SafetyChip(icon: Icons.watch, label: 'Wearable safety devices'),
              _SafetyChip(icon: Icons.fence, label: 'Geofenced operating areas'),
              _SafetyChip(icon: Icons.emergency, label: 'One-tap emergency assistance'),
              _SafetyChip(icon: Icons.workspace_premium, label: 'Certified and insured'),
            ],
          ),
        ],
        ),
      ),
    );
  }
}

class _SafetyChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _SafetyChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.sand,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: AppColors.ocean),
          const SizedBox(width: 10),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// LOCATION SECTION
// =============================================================================

class LocationSection extends StatelessWidget {
  const LocationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 800;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage('https://i.ibb.co/WQxPjVM/croatia.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24,
          vertical: isWide ? 80 : 56,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF0A4D68).withValues(alpha: 0.5),
        ),
        child: Column(
          children: [
            Text(
              'Coming 2027',
              style: GoogleFonts.inter(
                fontSize: isWide ? 18 : 14,
                fontWeight: FontWeight.w600,
                letterSpacing: 2,
                color: AppColors.gold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'First fleet: Mediterranean',
              style: GoogleFonts.inter(
                fontSize: isWide ? 48 : 32,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Starting in Croatia',
              style: GoogleFonts.inter(
                fontSize: isWide ? 20 : 16,
                color: AppColors.white.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// WAITLIST SECTION
// =============================================================================

class WaitlistSection extends StatefulWidget {
  const WaitlistSection({super.key});

  @override
  State<WaitlistSection> createState() => _WaitlistSectionState();
}

class _WaitlistSectionState extends State<WaitlistSection> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  String? _selectedLocation;
  bool _isSubmitting = false;
  bool _isSubmitted = false;

  final _locations = [
    'Croatia',
    'Greece',
    'Italy',
    'Spain',
    'France',
    'Other',
  ];

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      await WaitlistService.addToWaitlist(
        email: _emailController.text.trim(),
        name: _nameController.text.trim(),
        location: _selectedLocation,
      );

      setState(() {
        _isSubmitting = false;
        _isSubmitted = true;
      });
    } catch (e) {
      setState(() => _isSubmitting = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Something went wrong. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 800;

    return Container(
      key: waitlistKey,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.sand,
        image: const DecorationImage(
          image: NetworkImage('https://i.ibb.co/CKY2Gv7R/befirest.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24,
          vertical: isWide ? 100 : 64,
        ),
        child: Column(
          children: [
            Text(
              'Be first to sail',
              style: GoogleFonts.inter(
                fontSize: isWide ? 40 : 32,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Join the waitlist for early access',
              style: GoogleFonts.inter(
                fontSize: isWide ? 18 : 16,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 48),
            _isSubmitted ? _buildSuccessMessage(isWide) : _buildForm(isWide),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessMessage(bool isWide) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 500),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.ocean.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(32),
            ),
            child: const Icon(
              Icons.check,
              size: 32,
              color: AppColors.ocean,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "You're on the list!",
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "We'll be in touch when we're ready to launch.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(bool isWide) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 500),
      padding: EdgeInsets.all(isWide ? 40 : 24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepOcean.withValues(alpha: 0.08),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Email field (required)
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Email *',
                hintText: 'you@example.com',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.ocean, width: 2),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Email is required';
                }
                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                    .hasMatch(value)) {
                  return 'Please enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // Name field (optional)
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Name (optional)',
                hintText: 'Your name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.ocean, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Location dropdown (optional)
            DropdownButtonFormField<String>(
              value: _selectedLocation,
              decoration: InputDecoration(
                labelText: 'Where would you sail? (optional)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.ocean, width: 2),
                ),
              ),
              items: _locations.map((location) {
                return DropdownMenuItem(
                  value: location,
                  child: Text(location),
                );
              }).toList(),
              onChanged: (value) {
                setState(() => _selectedLocation = value);
              },
            ),
            const SizedBox(height: 32),

            // Submit button
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.deepOcean,
                  foregroundColor: AppColors.white,
                  disabledBackgroundColor: AppColors.deepOcean.withValues(alpha: 0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.white,
                        ),
                      )
                    : Text(
                        'Join the waitlist',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// FOOTER SECTION
// =============================================================================

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 600;

    return Container(
      width: double.infinity,
      color: AppColors.deepOcean,
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 48 : 32,
      ),
      child: isWide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left side - Logo and copyright
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Opacity(
                        opacity: 0.6,
                        child: Image.network(
                          'https://i.ibb.co/x2xP2TM/logo-dark.png',
                          height: 24,
                          filterQuality: FilterQuality.high,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'The first venture of Autonet —\nbuilding autonomous systems for life at sea.',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: AppColors.white.withValues(alpha: 0.5),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '© ${DateTime.now().year} Autonet',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: AppColors.white.withValues(alpha: 0.4),
                        ),
                      ),
                    ],
                  ),
                ),
                // Right side - Links
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _FooterLink(label: 'GitHub', url: 'https://github.com/autonet-code'),
                    const SizedBox(height: 8),
                    _FooterLink(label: 'Discord', url: 'https://discord.gg/TM7A8dWPBf'),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Developed by ',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.white.withValues(alpha: 0.4),
                          ),
                        ),
                        _FooterLink(label: 'Eight Rice', url: 'https://eightrice.xyz'),
                      ],
                    ),
                  ],
                ),
              ],
            )
          : Column(
              children: [
                Opacity(
                  opacity: 0.6,
                  child: Image.network(
                    'https://i.ibb.co/x2xP2TM/logo-dark.png',
                    height: 24,
                    filterQuality: FilterQuality.high,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'The first venture of Autonet — building autonomous systems for life at sea.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.white.withValues(alpha: 0.5),
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 24,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    _FooterLink(label: 'GitHub', url: 'https://github.com/autonet-code'),
                    _FooterLink(label: 'Discord', url: 'https://discord.gg/TM7A8dWPBf'),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  '© ${DateTime.now().year} Autonet',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.white.withValues(alpha: 0.4),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Developed by ',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: AppColors.white.withValues(alpha: 0.4),
                      ),
                    ),
                    _FooterLink(label: 'Eight Rice', url: 'https://eightrice.xyz'),
                  ],
                ),
              ],
            ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String label;
  final String url;

  const _FooterLink({required this.label, required this.url});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _launchUrl(url),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            color: AppColors.white.withValues(alpha: 0.6),
            decoration: TextDecoration.underline,
            decorationColor: AppColors.white.withValues(alpha: 0.6),
          ),
        ),
      ),
    );
  }
}
