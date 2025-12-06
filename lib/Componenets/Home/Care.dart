import 'package:flutter/material.dart';
import '../Login_and_Register/Login.dart'; // showNutrioSnackBar, NutrioSnack

class CarePage extends StatefulWidget {
  const CarePage({super.key});

  @override
  State<CarePage> createState() => _CarePageState();
}

class _CarePageState extends State<CarePage> {
  int _selectedTab = 0; // 0 = Doctor, 1 = Counselor

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Care'),
      ),
      body: Container(
        color: cs.surface,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ===== TOP BANNER WITH IMAGE =====
            ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: Container(
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    // Example free stock image of a doctor – replace with your own if you want
                    image: NetworkImage(
                      'https://images.pexels.com/photos/8376267/pexels-photo-8376267.jpeg',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.55),
                        Colors.black.withOpacity(0.25),
                      ],
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.health_and_safety_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Smart care for you',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Based on your eating & lifestyle pattern we suggest the right expert.',
                              style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'This is guidance only – not a medical diagnosis.',
                              style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Colors.white.withOpacity(0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ===== SEGMENTED TABS (DOCTOR / COUNSELOR) =====
            Container(
              decoration: BoxDecoration(
                color: cs.surfaceVariant.withOpacity(0.4),
                borderRadius: BorderRadius.circular(999),
              ),
              padding: const EdgeInsets.all(4),
              child: Row(
                children: [
                  _CareTabChip(
                    label: 'Doctor',
                    icon: Icons.medical_services_rounded,
                    selected: _selectedTab == 0,
                    onTap: () => setState(() => _selectedTab = 0),
                  ),
                  _CareTabChip(
                    label: 'Counselor',
                    icon: Icons.psychology_rounded,
                    selected: _selectedTab == 1,
                    onTap: () => setState(() => _selectedTab = 1),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ===== TAB CONTENT =====
            if (_selectedTab == 0)
              ..._buildDoctorCards(context)
            else
              ..._buildCounselorCards(context),
          ],
        ),
      ),
    );
  }

  // ---------- DOCTOR CARDS ----------
  List<Widget> _buildDoctorCards(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return [
      Text(
        'Recommended doctors',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 8),
      _CareProfileCard(
        name: 'Dr. Ayesha Rahman',
        role: 'Internal medicine · Nutrition focus',
        tag: 'Best match',
        rating: 4.9,
        patients: '320+ patients',
        accentColor: cs.primary,
        photoUrl:
        'https://images.pexels.com/photos/5327580/pexels-photo-5327580.jpeg',
        onTap: () {
          showNutrioSnackBar(
            context,
            message: 'Booking flow will be added later.',
            type: NutrioSnack.info,
          );
        },
      ),
      const SizedBox(height: 10),
      _CareProfileCard(
        name: 'Dr. Imran Chowdhury',
        role: 'Cardiologist · Lifestyle disease',
        tag: 'Heart & blood pressure',
        rating: 4.7,
        patients: '210+ patients',
        accentColor: cs.secondary,
        photoUrl:
        'https://images.pexels.com/photos/8460094/pexels-photo-8460094.jpeg',
        onTap: () {
          showNutrioSnackBar(
            context,
            message: 'Booking flow will be added later.',
            type: NutrioSnack.info,
          );
        },
      ),
      const SizedBox(height: 10),
      _CareProfileCard(
        name: 'Dr. Nafisa Karim',
        role: 'Endocrinologist · Diabetes & hormones',
        tag: 'If sugar is a concern',
        rating: 4.8,
        patients: '180+ patients',
        accentColor: cs.tertiary,
        photoUrl:
        'https://images.pexels.com/photos/1181414/pexels-photo-1181414.jpeg',
        onTap: () {
          showNutrioSnackBar(
            context,
            message: 'Booking flow will be added later.',
            type: NutrioSnack.info,
          );
        },
      ),
      const SizedBox(height: 24),
    ];
  }

  // ---------- COUNSELOR CARDS ----------
  List<Widget> _buildCounselorCards(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return [
      Text(
        'Recommended counselors',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 8),
      _CareProfileCard(
        name: 'Anika Sultana',
        role: 'Licensed psychologist · CBT',
        tag: 'Stress & anxiety',
        rating: 4.9,
        patients: '400+ sessions',
        accentColor: cs.tertiary,
        photoUrl:
        'https://images.pexels.com/photos/6129044/pexels-photo-6129044.jpeg',
        onTap: () {
          showNutrioSnackBar(
            context,
            message: 'Session booking will be added later.',
            type: NutrioSnack.info,
          );
        },
      ),
      const SizedBox(height: 10),
      _CareProfileCard(
        name: 'Mehedi Hasan',
        role: 'Counselor · Behavioural therapy',
        tag: 'Habits & motivation',
        rating: 4.8,
        patients: '260+ sessions',
        accentColor: cs.primary,
        photoUrl:
        'https://images.pexels.com/photos/4101143/pexels-photo-4101143.jpeg',
        onTap: () {
          showNutrioSnackBar(
            context,
            message: 'Session booking will be added later.',
            type: NutrioSnack.info,
          );
        },
      ),
      const SizedBox(height: 10),
      _CareProfileCard(
        name: 'Farhana Rahim',
        role: 'Clinical psychologist',
        tag: 'Mood & emotional health',
        rating: 4.7,
        patients: '190+ sessions',
        accentColor: cs.secondary,
        photoUrl:
        'https://images.pexels.com/photos/4101141/pexels-photo-4101141.jpeg',
        onTap: () {
          showNutrioSnackBar(
            context,
            message: 'Session booking will be added later.',
            type: NutrioSnack.info,
          );
        },
      ),
      const SizedBox(height: 24),
    ];
  }
}

// ==================== TAB CHIP =====================

class _CareTabChip extends StatelessWidget {
  const _CareTabChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          decoration: BoxDecoration(
            color: selected ? cs.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
            boxShadow: selected
                ? [
              BoxShadow(
                color: cs.shadow.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected ? cs.primary : cs.onSurfaceVariant,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight:
                  selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? cs.primary : cs.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== PROFILE CARD =====================

class _CareProfileCard extends StatelessWidget {
  const _CareProfileCard({
    required this.name,
    required this.role,
    required this.tag,
    required this.rating,
    required this.patients,
    required this.accentColor,
    required this.photoUrl,
    required this.onTap,
  });

  final String name;
  final String role;
  final String tag;
  final double rating;
  final String patients;
  final Color accentColor;
  final String photoUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // top row: avatar + name / role
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: accentColor.withOpacity(0.12),
                    backgroundImage:
                    photoUrl.isNotEmpty ? NetworkImage(photoUrl) : null,
                    child: photoUrl.isEmpty
                        ? Icon(Icons.person_rounded,
                        color: accentColor, size: 30)
                        : null,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          role,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: cs.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // rating row
              Row(
                children: [
                  Icon(Icons.star_rounded,
                      size: 18, color: Colors.amber.shade600),
                  const SizedBox(width: 4),
                  Text(
                    rating.toStringAsFixed(1),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '· $patients',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // tag + view button, right-aligned, shrinkable => no overflow
              Row(
                children: [
                  const Spacer(),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: accentColor.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              tag,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                color: accentColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          FilledButton.tonal(
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 6),
                              shape: const StadiumBorder(),
                            ),
                            onPressed: onTap,
                            child: const Text('View'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
