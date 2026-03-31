import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const PetCareApp());
}

class PetCareApp extends StatelessWidget {
  const PetCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PetCare+',
      theme: _buildTheme(),
      home: const PetAppRoot(),
    );
  }
}

class PetAppRoot extends StatefulWidget {
  const PetAppRoot({super.key});

  @override
  State<PetAppRoot> createState() => _PetAppRootState();
}

class _PetAppRootState extends State<PetAppRoot> {
  bool _isSignedIn = false;

  void _handleSignIn() {
    setState(() {
      _isSignedIn = true;
    });
  }

  void _handleSignOut() {
    setState(() {
      _isSignedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 280),
      child: _isSignedIn
          ? PetShell(key: const ValueKey('shell'), onSignOut: _handleSignOut)
          : SignInPage(key: const ValueKey('sign-in'), onSignIn: _handleSignIn),
    );
  }
}

ThemeData _buildTheme() {
  const colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF1E665C),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD8EEE7),
    onPrimaryContainer: Color(0xFF082A24),
    secondary: Color(0xFFCEA77A),
    onSecondary: Color(0xFF2B1A0C),
    secondaryContainer: Color(0xFFF5E5D2),
    onSecondaryContainer: Color(0xFF3B2817),
    tertiary: Color(0xFFEA7C5A),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFFFDCCF),
    onTertiaryContainer: Color(0xFF4A1D11),
    error: Color(0xFFB64639),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFF7F4EE),
    onSurface: Color(0xFF1D2B28),
    onSurfaceVariant: Color(0xFF5E6B67),
    outline: Color(0xFFBCC8C3),
    outlineVariant: Color(0xFFD7DFDA),
    shadow: Color(0x1A0F1C1A),
    scrim: Color(0x66111A18),
    inverseSurface: Color(0xFF20302C),
    onInverseSurface: Color(0xFFF3F6F3),
    inversePrimary: Color(0xFFA9D8CD),
  );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: colorScheme.surface,
  );

  final textTheme = GoogleFonts.manropeTextTheme(base.textTheme).copyWith(
    displaySmall: GoogleFonts.sora(
      fontSize: 34,
      fontWeight: FontWeight.w700,
      color: colorScheme.onSurface,
    ),
    headlineMedium: GoogleFonts.sora(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color: colorScheme.onSurface,
    ),
    titleLarge: GoogleFonts.sora(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: colorScheme.onSurface,
    ),
    titleMedium: GoogleFonts.manrope(
      fontSize: 16,
      fontWeight: FontWeight.w800,
      color: colorScheme.onSurface,
    ),
    bodyLarge: GoogleFonts.manrope(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: colorScheme.onSurface,
    ),
    bodyMedium: GoogleFonts.manrope(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: colorScheme.onSurfaceVariant,
    ),
    labelLarge: GoogleFonts.manrope(
      fontSize: 14,
      fontWeight: FontWeight.w800,
      color: colorScheme.onSurface,
    ),
  );

  return base.copyWith(
    textTheme: textTheme,
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: colorScheme.surface.withValues(alpha: 0.97),
      indicatorColor: colorScheme.primaryContainer,
      labelTextStyle: WidgetStatePropertyAll(
        GoogleFonts.manrope(fontSize: 12, fontWeight: FontWeight.w800),
      ),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return IconThemeData(
          color: selected ? colorScheme.primary : colorScheme.onSurfaceVariant,
          size: 22,
        );
      }),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        textStyle: GoogleFonts.manrope(
          fontSize: 14,
          fontWeight: FontWeight.w800,
        ),
      ),
    ),
  );
}

enum FeatureGroup {
  standard('Standard feature'),
  advanced('Advanced feature');

  const FeatureGroup(this.label);

  final String label;
}

class FeatureItem {
  const FeatureItem({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.accent,
    required this.imageAsset,
    required this.capabilities,
    required this.group,
  });

  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color accent;
  final String imageAsset;
  final List<String> capabilities;
  final FeatureGroup group;
}

const _lunaHeroImage = 'assets/images/luna_hero.jpg';
const _walkStoryImage = 'assets/images/walk_story.jpg';
const _wellnessStoryImage = 'assets/images/wellness_story.jpg';

const List<FeatureItem> _standardFeatures = [
  FeatureItem(
    title: 'Vet appointment booking',
    subtitle: 'Provider search, slot booking, and post-visit context.',
    description:
        'Users can discover trusted clinics, compare availability, attach pet notes, and manage appointments without leaving the app.',
    icon: Icons.medical_services_rounded,
    accent: Color(0xFFD8EEE7),
    imageAsset: _lunaHeroImage,
    capabilities: [
      'Real-time slot selection',
      'Reason for visit notes',
      'Confirmation and reminders',
    ],
    group: FeatureGroup.standard,
  ),
  FeatureItem(
    title: 'Pet grooming services',
    subtitle: 'Book salon care with add-ons and grooming history.',
    description:
        'Pet owners can choose grooming packages, pickup preferences, and specialty treatments while providers keep a repeatable service profile.',
    icon: Icons.content_cut_rounded,
    accent: Color(0xFFF7E6D6),
    imageAsset: _walkStoryImage,
    capabilities: [
      'Package and add-on selection',
      'Pickup preferences',
      'Visit notes and care history',
    ],
    group: FeatureGroup.standard,
  ),
  FeatureItem(
    title: 'Pet food delivery',
    subtitle: 'Fast food ordering with routine-aware reorder flows.',
    description:
        'Food ordering is personalized around age, allergies, and breed so frequent purchases become one-tap reorders instead of catalog hunting.',
    icon: Icons.shopping_bag_rounded,
    accent: Color(0xFFFFE1D5),
    imageAsset: _wellnessStoryImage,
    capabilities: [
      'Personalized catalog',
      'Reorder shortcuts',
      'Delivery tracking',
    ],
    group: FeatureGroup.standard,
  ),
  FeatureItem(
    title: 'Pet walking booking',
    subtitle: 'Scheduled or recurring walking with live visit confidence.',
    description:
        'Walking services include recurring schedules, route summaries, and session visibility so owners feel informed during every outing.',
    icon: Icons.directions_walk_rounded,
    accent: Color(0xFFE3EFFA),
    imageAsset: _walkStoryImage,
    capabilities: [
      'Recurring walk setup',
      'Route and session summaries',
      'Walker status updates',
    ],
    group: FeatureGroup.standard,
  ),
  FeatureItem(
    title: 'Pet boarding options',
    subtitle: 'Discover trusted stays by location, price, and amenities.',
    description:
        'Boarding discovery lets users compare facilities, vaccination requirements, and room types before reserving the best stay for their pet.',
    icon: Icons.home_work_rounded,
    accent: Color(0xFFE8F0E8),
    imageAsset: _lunaHeroImage,
    capabilities: [
      'Facility discovery',
      'Amenity and policy filters',
      'Stay requests and confirmations',
    ],
    group: FeatureGroup.standard,
  ),
  FeatureItem(
    title: 'Vaccination reminders',
    subtitle: 'Preventive care scheduling and overdue visibility.',
    description:
        'Vaccination reminders turn medical dates into proactive action with due-date timelines, overdue alerts, and appointment links.',
    icon: Icons.vaccines_rounded,
    accent: Color(0xFFF5E5D2),
    imageAsset: _wellnessStoryImage,
    capabilities: [
      'Reminder timeline',
      'Due and overdue states',
      'Link to booking flow',
    ],
    group: FeatureGroup.standard,
  ),
  FeatureItem(
    title: 'Pet insurance',
    subtitle: 'Plan comparison, quote flow, and status tracking.',
    description:
        'Insurance is surfaced as a guided comparison experience so policy selection and claims visibility feel understandable, not administrative.',
    icon: Icons.health_and_safety_rounded,
    accent: Color(0xFFE0F1E5),
    imageAsset: _lunaHeroImage,
    capabilities: [
      'Plan comparison',
      'Quote request handoff',
      'Claims status summary',
    ],
    group: FeatureGroup.standard,
  ),
  FeatureItem(
    title: 'Lost pet finder',
    subtitle: 'Emergency alerts with community visibility and map context.',
    description:
        'Lost pet reporting is built for speed with photos, last-seen location, and community distribution to improve recovery outcomes.',
    icon: Icons.location_searching_rounded,
    accent: Color(0xFFFFDCCF),
    imageAsset: _walkStoryImage,
    capabilities: [
      'Photo-based alert creation',
      'Last-seen map location',
      'Community sightings feed',
    ],
    group: FeatureGroup.standard,
  ),
  FeatureItem(
    title: 'Pet training services',
    subtitle: 'Behavior-focused sessions for obedience and confidence.',
    description:
        'Training modules let pet owners choose goals, session types, and progress-oriented coaching plans tailored to their pet.',
    icon: Icons.school_rounded,
    accent: Color(0xFFEDE5FB),
    imageAsset: _wellnessStoryImage,
    capabilities: [
      'Private and group sessions',
      'Goal-based session setup',
      'Progress checkpoints',
    ],
    group: FeatureGroup.standard,
  ),
  FeatureItem(
    title: 'Pet product marketplace',
    subtitle: 'A curated commerce layer for everyday and specialty items.',
    description:
        'Marketplace browsing covers accessories, wellness essentials, and care products with curated bundles and routine-based merchandising.',
    icon: Icons.storefront_rounded,
    accent: Color(0xFFF4EBD8),
    imageAsset: _walkStoryImage,
    capabilities: [
      'Product collections',
      'Bundle recommendations',
      'Checkout entry points',
    ],
    group: FeatureGroup.standard,
  ),
];

const List<FeatureItem> _advancedFeatures = [
  FeatureItem(
    title: 'AI-powered health monitoring',
    subtitle: 'Signal-driven health scoring and guided next steps.',
    description:
        'AI health monitoring combines logged symptoms, routine changes, and trend signals to surface understandable care guidance.',
    icon: Icons.monitor_heart_rounded,
    accent: Color(0xFFDDF0EB),
    imageAsset: _wellnessStoryImage,
    capabilities: [
      'Daily symptom check-ins',
      'Risk score and explanation',
      'Escalation to tele-vet or booking',
    ],
    group: FeatureGroup.advanced,
  ),
  FeatureItem(
    title: 'Pet behavior analytics',
    subtitle: 'Trend analysis across sleep, appetite, mood, and activity.',
    description:
        'Behavior analytics turns ongoing logs into patterns so subtle changes become actionable before they turn into larger issues.',
    icon: Icons.psychology_alt_rounded,
    accent: Color(0xFFE3EFFA),
    imageAsset: _wellnessStoryImage,
    capabilities: [
      'Trend snapshots',
      'Behavior anomaly alerts',
      'Contextual pattern explanations',
    ],
    group: FeatureGroup.advanced,
  ),
  FeatureItem(
    title: 'Smart feeding schedules',
    subtitle: 'Structured meal planning with reminder logic and consistency.',
    description:
        'Feeding schedules coordinate timing, portioning, and care instructions so owners can maintain a healthier routine across busy days.',
    icon: Icons.schedule_rounded,
    accent: Color(0xFFF6E7D9),
    imageAsset: _lunaHeroImage,
    capabilities: [
      'Portion planning',
      'Timed reminders',
      'Routine consistency tracking',
    ],
    group: FeatureGroup.advanced,
  ),
  FeatureItem(
    title: 'Tele-veterinary services',
    subtitle: 'Remote care sessions for fast guidance and follow-up.',
    description:
        'Tele-vet services provide a lower-friction consult path for quick concerns, follow-ups, and care questions that do not require a clinic visit.',
    icon: Icons.videocam_rounded,
    accent: Color(0xFFDCEEE9),
    imageAsset: _lunaHeroImage,
    capabilities: [
      'Video consult access',
      'Post-call care summary',
      'Escalation into in-person booking',
    ],
    group: FeatureGroup.advanced,
  ),
  FeatureItem(
    title: 'Pet social network',
    subtitle: 'Community feed, trusted circles, and local pet discovery.',
    description:
        'The social layer gives pet owners a place to share routines, events, and neighborhood tips while keeping moderation and trust visible.',
    icon: Icons.groups_rounded,
    accent: Color(0xFFFFE1D7),
    imageAsset: _walkStoryImage,
    capabilities: [
      'Community feed',
      'Local groups and events',
      'Safety and moderation tools',
    ],
    group: FeatureGroup.advanced,
  ),
  FeatureItem(
    title: 'Breed-specific recommendations',
    subtitle: 'Personalized guidance shaped by breed, age, and lifestyle.',
    description:
        'Recommendations adapt product, nutrition, exercise, and care suggestions around the pet profile rather than generic defaults.',
    icon: Icons.auto_awesome_rounded,
    accent: Color(0xFFE5F3E5),
    imageAsset: _lunaHeroImage,
    capabilities: [
      'Care recommendations',
      'Nutrition suggestions',
      'Breed-aware routine guidance',
    ],
    group: FeatureGroup.advanced,
  ),
  FeatureItem(
    title: 'Pet wellness tracking',
    subtitle: 'Longitudinal wellness records across daily health habits.',
    description:
        'Wellness tracking creates a single place to monitor hydration, weight, mood, and other foundational health markers over time.',
    icon: Icons.insights_rounded,
    accent: Color(0xFFE3F2EA),
    imageAsset: _wellnessStoryImage,
    capabilities: [
      'Daily health metrics',
      'Trend visualization',
      'Routine adherence snapshots',
    ],
    group: FeatureGroup.advanced,
  ),
  FeatureItem(
    title: 'Automated pet supplies',
    subtitle: 'Routine-aware replenishment for repeat household essentials.',
    description:
        'Automation covers repeat essentials like food and litter with rule-based replenishment that reduces last-minute purchasing.',
    icon: Icons.autorenew_rounded,
    accent: Color(0xFFF7EBDD),
    imageAsset: _walkStoryImage,
    capabilities: [
      'Replenishment rules',
      'Schedule management',
      'Pause and skip controls',
    ],
    group: FeatureGroup.advanced,
  ),
  FeatureItem(
    title: 'Pet hotel management',
    subtitle: 'Operational tools for room, capacity, and pet stay workflows.',
    description:
        'Hotel management adds provider-side visibility into rooms, check-ins, capacity, and service requests for multi-pet facilities.',
    icon: Icons.apartment_rounded,
    accent: Color(0xFFE7EEF8),
    imageAsset: _lunaHeroImage,
    capabilities: [
      'Capacity and room tracking',
      'Check-in workflow',
      'Provider operational dashboard',
    ],
    group: FeatureGroup.advanced,
  ),
  FeatureItem(
    title: 'Pet care subscription boxes',
    subtitle: 'Recurring curated kits tailored to each pet profile.',
    description:
        'Subscription boxes combine convenience and discovery with curated supplies personalized around breed, age, and routine preferences.',
    icon: Icons.inventory_2_rounded,
    accent: Color(0xFFFDE5D9),
    imageAsset: _wellnessStoryImage,
    capabilities: [
      'Recurring curated orders',
      'Pet-specific contents',
      'Subscription management',
    ],
    group: FeatureGroup.advanced,
  ),
];

final List<FeatureItem> _allFeatures = [
  ..._standardFeatures,
  ..._advancedFeatures,
];

class SignInPage extends StatefulWidget {
  const SignInPage({super.key, required this.onSignIn});

  final VoidCallback onSignIn;

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: _GradientPage(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 880;

            final hero = _SignInHeroCard(wide: wide);
            final form = _SignInFormCard(
              obscurePassword: _obscurePassword,
              onTogglePasswordVisibility: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
              onSignIn: widget.onSignIn,
            );

            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              children: [
                Text(
                  'PetCare+',
                  style: theme.textTheme.titleLarge?.copyWith(fontSize: 24),
                ),
                const SizedBox(height: 6),
                Text(
                  'A premium pet-care system for health, bookings, wellness, and everyday routines.',
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                if (wide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 11, child: hero),
                      const SizedBox(width: 18),
                      Expanded(flex: 9, child: form),
                    ],
                  )
                else ...[
                  form,
                  const SizedBox(height: 18),
                  hero,
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SignInHeroCard extends StatelessWidget {
  const _SignInHeroCard({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF163F38), Color(0xFF287063), Color(0xFFB99469)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _SignInPill(label: 'Tele-vet'),
              _SignInPill(label: 'Food delivery'),
              _SignInPill(label: 'AI wellness'),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Everything your pet needs, in one calm workflow.',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              height: 1.08,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Book care, track health, automate supplies, and manage daily routines with a cleaner mobile experience.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.82),
            ),
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: AspectRatio(
              aspectRatio: wide ? 1.08 : 1.35,
              child: Image.asset(_lunaHeroImage, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              _BenefitTile(
                title: '20 features',
                subtitle: 'Core and advanced modules already mapped.',
              ),
              _BenefitTile(
                title: 'One profile',
                subtitle: 'Bookings, food, reminders, and wellness unified.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SignInFormCard extends StatelessWidget {
  const _SignInFormCard({
    required this.obscurePassword,
    required this.onTogglePasswordVisibility,
    required this.onSignIn,
  });

  final bool obscurePassword;
  final VoidCallback onTogglePasswordVisibility;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _FeatureBadge(
            label: 'Secure access',
            accent: Color(0xFFD8EEE7),
          ),
          const SizedBox(height: 16),
          Text(
            'Sign in to PetCare+',
            style: theme.textTheme.headlineMedium?.copyWith(fontSize: 26),
          ),
          const SizedBox(height: 8),
          Text(
            'Access your bookings, pet health records, automated supplies, and personalized care plan.',
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 22),
          TextField(
            keyboardType: TextInputType.emailAddress,
            decoration: _inputDecoration(
              context,
              label: 'Email',
              hint: 'name@example.com',
              prefixIcon: Icons.mail_outline_rounded,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            obscureText: obscurePassword,
            decoration: _inputDecoration(
              context,
              label: 'Password',
              hint: 'Enter your password',
              prefixIcon: Icons.lock_outline_rounded,
              suffix: IconButton(
                onPressed: onTogglePasswordVisibility,
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text('Forgot password?'),
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onSignIn,
              child: const Text('Sign in'),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onSignIn,
              icon: const Icon(Icons.pets_rounded),
              label: const Text('Continue as guest'),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: Divider(color: theme.colorScheme.outlineVariant)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text('or', style: theme.textTheme.bodyMedium),
              ),
              Expanded(child: Divider(color: theme.colorScheme.outlineVariant)),
            ],
          ),
          const SizedBox(height: 20),
          const _SocialSignInButtons(),
          const SizedBox(height: 18),
          Text(
            'By continuing, you agree to the PetCare+ privacy and care data policies.',
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _SocialSignInButtons extends StatelessWidget {
  const _SocialSignInButtons();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: const [
        _SocialButton(icon: Icons.g_mobiledata_rounded, label: 'Google'),
        _SocialButton(icon: Icons.apple_rounded, label: 'Apple'),
        _SocialButton(icon: Icons.sms_outlined, label: 'Phone'),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return OutlinedButton.icon(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      icon: Icon(icon),
      label: Text(label),
    );
  }
}

class _SignInPill extends StatelessWidget {
  const _SignInPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(color: Colors.white),
      ),
    );
  }
}

class _BenefitTile extends StatelessWidget {
  const _BenefitTile({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      constraints: const BoxConstraints(minWidth: 160, maxWidth: 260),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.78),
            ),
          ),
        ],
      ),
    );
  }
}

InputDecoration _inputDecoration(
  BuildContext context, {
  required String label,
  required String hint,
  required IconData prefixIcon,
  Widget? suffix,
}) {
  final theme = Theme.of(context);

  return InputDecoration(
    labelText: label,
    hintText: hint,
    prefixIcon: Icon(prefixIcon),
    suffixIcon: suffix,
    filled: true,
    fillColor: theme.colorScheme.surface,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: theme.colorScheme.primary, width: 1.4),
    ),
  );
}

class PetShell extends StatefulWidget {
  const PetShell({super.key, required this.onSignOut});

  final VoidCallback onSignOut;

  @override
  State<PetShell> createState() => _PetShellState();
}

class _PetShellState extends State<PetShell> {
  int _currentIndex = 0;

  void _openFeature(FeatureItem feature) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => FeatureDetailPage(feature: feature)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final body = switch (_currentIndex) {
      0 => HomeDashboardPage(onOpenFeature: _openFeature),
      1 => ExplorePage(onOpenFeature: _openFeature),
      2 => BookingsPage(onOpenFeature: _openFeature),
      _ => ProfilePage(
        onOpenFeature: _openFeature,
        onSignOut: widget.onSignOut,
      ),
    };

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: KeyedSubtree(key: ValueKey(_currentIndex), child: body),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_rounded),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.pets_rounded),
            label: 'Profile',
          ),
        ],
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

class HomeDashboardPage extends StatelessWidget {
  const HomeDashboardPage({super.key, required this.onOpenFeature});

  final ValueChanged<FeatureItem> onOpenFeature;

  @override
  Widget build(BuildContext context) {
    return _GradientPage(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 430;
          final wide = constraints.maxWidth >= 920;

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              _TopBar(compact: compact),
              const SizedBox(height: 20),
              _HeroCard(compact: compact),
              const SizedBox(height: 18),
              const _MetricsSection(),
              const SizedBox(height: 28),
              const _SectionHeader(
                title: 'Pet moments',
                subtitle: 'A more visual, premium overview of Luna today.',
              ),
              const SizedBox(height: 16),
              const _PetMomentsGallery(),
              const SizedBox(height: 28),
              const _SectionHeader(
                title: 'Key modules',
                subtitle:
                    'Core high-frequency features surfaced on the home dashboard.',
              ),
              const SizedBox(height: 16),
              _FeatureGrid(
                features: _allFeatures.take(6).toList(growable: false),
                onOpenFeature: onOpenFeature,
                crossAxisCount: _featureColumnCount(constraints.maxWidth),
              ),
              const SizedBox(height: 28),
              if (wide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Expanded(child: _ReminderCard()),
                    SizedBox(width: 16),
                    Expanded(child: _WellnessCard()),
                  ],
                )
              else
                const Column(
                  children: [
                    _ReminderCard(),
                    SizedBox(height: 16),
                    _WellnessCard(),
                  ],
                ),
              const SizedBox(height: 28),
              const _SectionHeader(
                title: 'AI health signals',
                subtitle:
                    'Early insights from feeding, activity, and behavior trends.',
              ),
              const SizedBox(height: 16),
              const _InsightList(),
              const SizedBox(height: 28),
              const _SubscriptionBanner(),
            ],
          );
        },
      ),
    );
  }
}

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key, required this.onOpenFeature});

  final ValueChanged<FeatureItem> onOpenFeature;

  @override
  Widget build(BuildContext context) {
    return _GradientPage(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = _featureColumnCount(constraints.maxWidth);

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              const _SectionHeader(
                title: 'All requested features',
                subtitle:
                    'Every requested module is now surfaced inside the prototype.',
              ),
              const SizedBox(height: 16),
              const _CoverageBanner(),
              const SizedBox(height: 20),
              const _SearchBox(),
              const SizedBox(height: 28),
              const _SectionHeader(
                title: 'Standard features',
                subtitle:
                    'Marketplace, care, safety, and recurring owner utility.',
              ),
              const SizedBox(height: 16),
              _FeatureGrid(
                features: _standardFeatures,
                onOpenFeature: onOpenFeature,
                crossAxisCount: columns,
              ),
              const SizedBox(height: 28),
              const _SectionHeader(
                title: 'Advanced features',
                subtitle:
                    'Intelligence, automation, tele-care, and provider operations.',
              ),
              const SizedBox(height: 16),
              _FeatureGrid(
                features: _advancedFeatures,
                onOpenFeature: onOpenFeature,
                crossAxisCount: columns,
              ),
            ],
          );
        },
      ),
    );
  }
}

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key, required this.onOpenFeature});

  final ValueChanged<FeatureItem> onOpenFeature;

  @override
  Widget build(BuildContext context) {
    final bookingFeatures = [
      _standardFeatures[0],
      _standardFeatures[1],
      _standardFeatures[3],
      _standardFeatures[4],
      _advancedFeatures[3],
    ];

    return _GradientPage(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          const _SectionHeader(
            title: 'Bookings and schedules',
            subtitle:
                'Upcoming care operations with fast access to service modules.',
          ),
          const SizedBox(height: 18),
          const _BookingSummaryCard(),
          const SizedBox(height: 28),
          const _SectionHeader(
            title: 'Booking-enabled features',
            subtitle:
                'Modules that create or manage scheduled care experiences.',
          ),
          const SizedBox(height: 16),
          ...bookingFeatures.map(
            (feature) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _FeatureListTile(
                feature: feature,
                onTap: () => onOpenFeature(feature),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.onOpenFeature,
    required this.onSignOut,
  });

  final ValueChanged<FeatureItem> onOpenFeature;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final profileFeatures = [
      _standardFeatures[5],
      _standardFeatures[6],
      _advancedFeatures[2],
      _advancedFeatures[5],
      _advancedFeatures[6],
      _advancedFeatures[9],
    ];

    return _GradientPage(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          const _SectionHeader(
            title: 'Luna profile',
            subtitle:
                'Pet identity, wellness context, and recurring care controls.',
          ),
          const SizedBox(height: 16),
          const _ProfileCard(),
          const SizedBox(height: 16),
          _AccountActionCard(onSignOut: onSignOut),
          const SizedBox(height: 28),
          const _SectionHeader(
            title: 'Routine management',
            subtitle:
                'Profile-linked modules for health, feeding, and subscription support.',
          ),
          const SizedBox(height: 16),
          ...profileFeatures.map(
            (feature) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _FeatureListTile(
                feature: feature,
                onTap: () => onOpenFeature(feature),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountActionCard extends StatelessWidget {
  const _AccountActionCard({required this.onSignOut});

  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Account actions', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            'Manage how you access PetCare+ on this device.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: onSignOut,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3EE),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFF1CEC2)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE1D7),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.logout_rounded,
                      color: Color(0xFFB64639),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Log out', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          'Return to the sign-in screen for this account.',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFFB64639),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureDetailPage extends StatelessWidget {
  const FeatureDetailPage({super.key, required this.feature});

  final FeatureItem feature;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(feature.title),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: AspectRatio(
              aspectRatio: 1.3,
              child: Image.asset(feature.imageAsset, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 20),
          _FeatureBadge(label: feature.group.label, accent: feature.accent),
          const SizedBox(height: 16),
          Text(feature.title, style: theme.textTheme.headlineMedium),
          const SizedBox(height: 10),
          Text(feature.description, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: theme.colorScheme.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Included capability blocks',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                ...feature.capabilities.map(
                  (capability) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: feature.accent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            feature.icon,
                            size: 16,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            capability,
                            style: theme.textTheme.bodyLarge,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Open flow'),
              ),
              FilledButton.tonalIcon(
                onPressed: () {},
                icon: const Icon(Icons.bookmark_rounded),
                label: const Text('Save module'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GradientPage extends StatelessWidget {
  const _GradientPage({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFE8F3EE), Color(0xFFF7F4EE), Color(0xFFF4EFE6)],
        ),
      ),
      child: SafeArea(child: child),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                'Care for Luna',
                style: theme.textTheme.displaySmall?.copyWith(
                  fontSize: compact ? 30 : 34,
                ),
              ),
            ),
            const SizedBox(width: 16),
            DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: colorScheme.outlineVariant),
              ),
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.tune_rounded),
                tooltip: 'Filters',
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          'A cleaner routine for health, booking, food, and daily wellness.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final image = ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: AspectRatio(
        aspectRatio: compact ? 1.45 : 0.92,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(_lunaHeroImage, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.28),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final textBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.pets_rounded,
                color: Colors.white,
                size: 28,
              ),
            ),
            _FeatureBadge(
              label: 'AI wellness score 91%',
              accent: Colors.white.withValues(alpha: 0.12),
              foregroundColor: Colors.white,
            ),
          ],
        ),
        const SizedBox(height: 22),
        Text(
          'Next appointment in 2 days',
          style: theme.textTheme.headlineMedium?.copyWith(
            color: Colors.white,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Dr. Maya Sharma, 10:30 AM. Vaccination review and nutrition follow-up.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: Colors.white.withValues(alpha: 0.84),
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: colorScheme.primary,
              ),
              icon: const Icon(Icons.calendar_month_rounded),
              label: const Text('Manage booking'),
            ),
            FilledButton.icon(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.12),
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.videocam_rounded),
              label: const Text('Start tele-vet'),
            ),
          ],
        ),
      ],
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF184E45), Color(0xFF2A7A6D), Color(0xFFDCB186)],
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.12),
            blurRadius: 26,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: compact
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [textBlock, const SizedBox(height: 18), image],
            )
          : Row(
              children: [
                Expanded(flex: 6, child: textBlock),
                const SizedBox(width: 20),
                Expanded(flex: 4, child: image),
              ],
            ),
    );
  }
}

class _MetricsSection extends StatelessWidget {
  const _MetricsSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const metrics = [
      _MetricData(label: 'Reminders', value: '4', icon: Icons.notifications),
      _MetricData(
        label: 'Food stock',
        value: '6 days',
        icon: Icons.inventory_2,
      ),
      _MetricData(label: 'Walk goal', value: '82%', icon: Icons.route),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final tileWidth = width >= 720
            ? (width - 24) / 3
            : width >= 360
            ? (width - 12) / 2
            : width;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: metrics
              .map(
                (metric) => SizedBox(
                  width: tileWidth,
                  child: _MetricTile(data: metric, theme: theme),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.data, required this.theme});

  final _MetricData data;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(data.icon, color: theme.colorScheme.primary),
          const SizedBox(height: 16),
          Text(data.value, style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            data.label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _PetMomentsGallery extends StatelessWidget {
  const _PetMomentsGallery();

  @override
  Widget build(BuildContext context) {
    const stories = [
      _StoryData(
        title: 'Park walk recap',
        subtitle: 'Route confidence, pace, and post-walk calmness.',
        imageAsset: _walkStoryImage,
      ),
      _StoryData(
        title: 'Wellness snapshot',
        subtitle: 'Hydration, mood, and feeding consistency stayed strong.',
        imageAsset: _wellnessStoryImage,
      ),
    ];

    return SizedBox(
      height: 228,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: stories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, index) => _StoryCard(data: stories[index]),
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.data});

  final _StoryData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 260,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(data.imageAsset, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.45),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    data.title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    data.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid({
    required this.features,
    required this.onOpenFeature,
    required this.crossAxisCount,
  });

  final List<FeatureItem> features;
  final ValueChanged<FeatureItem> onOpenFeature;
  final int crossAxisCount;

  @override
  Widget build(BuildContext context) {
    final mainAxisExtent = switch (crossAxisCount) {
      1 => 204.0,
      2 => 252.0,
      _ => 244.0,
    };

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: features.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        mainAxisExtent: mainAxisExtent,
      ),
      itemBuilder: (context, index) {
        return _FeatureCard(
          feature: features[index],
          onTap: () => onOpenFeature(features[index]),
        );
      },
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.feature, required this.onTap});

  final FeatureItem feature;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.94),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: theme.colorScheme.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: feature.accent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(feature.icon, color: theme.colorScheme.onSurface),
                ),
                const Spacer(),
                Flexible(
                  child: _FeatureBadge(
                    label: feature.group == FeatureGroup.standard
                        ? 'Standard'
                        : 'Advanced',
                    accent: feature.accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              feature.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              feature.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium,
            ),
            const Spacer(),
            Text(
              '${feature.capabilities.length} capability blocks',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureListTile extends StatelessWidget {
  const _FeatureListTile({required this.feature, required this.onTap});

  final FeatureItem feature;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.94),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: theme.colorScheme.outlineVariant),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: feature.accent,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(feature.icon, color: theme.colorScheme.onSurface),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(feature.title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(
                    feature.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Icon(Icons.chevron_right_rounded, color: theme.colorScheme.primary),
          ],
        ),
      ),
    );
  }
}

class _CoverageBanner extends StatelessWidget {
  const _CoverageBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              Icons.checklist_rounded,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '20 requested modules surfaced',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  'Standard and advanced features are both represented in the app shell and detail views.',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBox extends StatelessWidget {
  const _SearchBox();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Search providers, supplies, social, or AI modules',
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReminderCard extends StatelessWidget {
  const _ReminderCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Reminder center', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            'Vaccines, supplies, and wellness tasks scheduled around Luna.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          const _TimelineRow(
            title: 'Rabies booster',
            subtitle: 'Friday, 9:30 AM',
            icon: Icons.vaccines_rounded,
          ),
          const SizedBox(height: 14),
          const _TimelineRow(
            title: 'Food reorder',
            subtitle: 'In 4 days',
            icon: Icons.local_shipping_rounded,
          ),
          const SizedBox(height: 14),
          const _TimelineRow(
            title: 'Training check-in',
            subtitle: 'Next Monday',
            icon: Icons.flag_rounded,
          ),
        ],
      ),
    );
  }
}

class _WellnessCard extends StatelessWidget {
  const _WellnessCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF1D2B28),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Wellness tracking',
            style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            'Weight, hydration, mood, and feeding are trending in a stable range.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.72),
            ),
          ),
          const SizedBox(height: 24),
          const _ScoreMeter(label: 'Hydration', value: 0.82),
          const SizedBox(height: 18),
          const _ScoreMeter(label: 'Sleep quality', value: 0.74),
          const SizedBox(height: 18),
          const _ScoreMeter(label: 'Activity balance', value: 0.91),
        ],
      ),
    );
  }
}

class _InsightList extends StatelessWidget {
  const _InsightList();

  @override
  Widget build(BuildContext context) {
    const insights = [
      _InsightData(
        title: 'Behavior pattern changed slightly after 8 PM.',
        body:
            'Reduce late-evening stimulation and keep the next meal 30 minutes earlier.',
        icon: Icons.psychology_alt_rounded,
      ),
      _InsightData(
        title: 'Feeding schedule is consistent for 6 straight days.',
        body:
            'This stability improves digestion and makes supply automation more accurate.',
        icon: Icons.schedule_rounded,
      ),
      _InsightData(
        title: 'Walking intensity supports current wellness goals.',
        body:
            'The app recommends one extra low-impact session this weekend for recovery balance.',
        icon: Icons.monitor_heart_rounded,
      ),
    ];

    return Column(
      children: insights
          .map(
            (insight) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _InsightTile(data: insight),
            ),
          )
          .toList(),
    );
  }
}

class _InsightTile extends StatelessWidget {
  const _InsightTile({required this.data});

  final _InsightData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(data.icon, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(data.body, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SubscriptionBanner extends StatelessWidget {
  const _SubscriptionBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFFFFEFE2), Color(0xFFF6E3D7), Color(0xFFE8F0E8)],
        ),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 16,
        runSpacing: 16,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('PetCare+ Box', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  'A premium monthly box with breed-specific treats, wellness supplies, and grooming picks.',
                  style: theme.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.auto_awesome_rounded),
            label: const Text('Preview subscription'),
          ),
        ],
      ),
    );
  }
}

class _BookingSummaryCard extends StatelessWidget {
  const _BookingSummaryCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Today and next up', style: theme.textTheme.titleLarge),
          const SizedBox(height: 16),
          const _TimelineRow(
            title: 'Grooming drop-off',
            subtitle: 'Today, 4:00 PM',
            icon: Icons.content_cut_rounded,
          ),
          const SizedBox(height: 14),
          const _TimelineRow(
            title: 'Walker arrival',
            subtitle: 'Tomorrow, 7:00 AM',
            icon: Icons.directions_walk_rounded,
          ),
          const SizedBox(height: 14),
          const _TimelineRow(
            title: 'Tele-vet follow-up',
            subtitle: 'Thursday, 11:30 AM',
            icon: Icons.videocam_rounded,
          ),
        ],
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 430;
          final image = ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: AspectRatio(
              aspectRatio: compact ? 1.5 : 1,
              child: Image.asset(_lunaHeroImage, fit: BoxFit.cover),
            ),
          );

          final content = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Luna, Golden Retriever', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                '3 years old, 27 kg, highly social, food-sensitive, and currently on a structured wellness plan.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _InfoChip(label: 'Vaccines current'),
                  _InfoChip(label: 'Insurance active'),
                  _InfoChip(label: 'Feeding plan synced'),
                ],
              ),
            ],
          );

          return compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [image, const SizedBox(height: 18), content],
                )
              : Row(
                  children: [
                    Expanded(flex: 4, child: image),
                    const SizedBox(width: 18),
                    Expanded(flex: 6, child: content),
                  ],
                );
        },
      ),
    );
  }
}

class _FeatureBadge extends StatelessWidget {
  const _FeatureBadge({
    required this.label,
    required this.accent,
    this.foregroundColor,
  });

  final String label;
  final Color accent;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: accent,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelLarge?.copyWith(
          color: foregroundColor ?? theme.colorScheme.onSurface,
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.headlineMedium?.copyWith(fontSize: 24),
        ),
        const SizedBox(height: 6),
        Text(subtitle, style: theme.textTheme.bodyLarge),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: theme.colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: theme.colorScheme.onSecondaryContainer),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ScoreMeter extends StatelessWidget {
  const _ScoreMeter({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '${(value * 100).round()}%',
              style: theme.textTheme.labelLarge?.copyWith(color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 10,
            backgroundColor: Colors.white.withValues(alpha: 0.14),
            valueColor: const AlwaysStoppedAnimation(Color(0xFFB9D9C8)),
          ),
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: theme.textTheme.labelLarge),
    );
  }
}

class _MetricData {
  const _MetricData({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;
}

class _StoryData {
  const _StoryData({
    required this.title,
    required this.subtitle,
    required this.imageAsset,
  });

  final String title;
  final String subtitle;
  final String imageAsset;
}

class _InsightData {
  const _InsightData({
    required this.title,
    required this.body,
    required this.icon,
  });

  final String title;
  final String body;
  final IconData icon;
}

int _featureColumnCount(double width) {
  if (width >= 1180) {
    return 4;
  }
  if (width >= 780) {
    return 2;
  }
  return 1;
}
