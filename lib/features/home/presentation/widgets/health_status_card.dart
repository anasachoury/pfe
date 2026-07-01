import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/animated_scale_tap.dart';

class HealthStatusCard extends StatefulWidget {
  const HealthStatusCard({super.key});

  @override
  State<HealthStatusCard> createState() => _HealthStatusCardState();
}

class _HealthStatusCardState extends State<HealthStatusCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _glowAnimation = Tween<double>(begin: 10, end: 25).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: Listenable.merge([_scaleAnimation, _glowAnimation]),
      builder: (context, child) {
        return AnimatedScaleTap(
          onTap: () {},
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              height: 256,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.primaryContainer,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.25),
                    blurRadius: _glowAnimation.value,
                    offset: const Offset(0, 4),
                    spreadRadius: -2,
                  ),
                ],
                border: const Border(
                  left: BorderSide(
                    color: Color(0xFF4CAF50),
                    width: 4,
                  ),
                ),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Opacity(
                      opacity: 0.2,
                      child: Image.network(
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuAHs5OxUioes3iIXfPL9Xsst3JIbjBGPSi11y2JSt34gzQpCfULbUSM7Vj0sMNORicJEoHyf3e7hXMyR_JDTGygXNrqjMJY8dCL4fzKWjfuoBfbdw_X-5a9aMGXXxrSch3vxvKryOVi2_yB8Opr5B7U3x5dGPN6jOS24Hy8F1QlW0CXf_a3nPNS2sRy-TV9yq6F3Pu9387MF-3ShQ0o8s2vhL-YBKT-P88kPdzrCpNImp8jI50EHBUN_osb39RS_d2sF3Ma8_bnZbQ',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.stackLg),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.check_circle,
                              color: AppColors.onPrimaryContainer,
                              size: 64,
                              fill: 1,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'ÉTAT GLOBAL : NORMAL',
                              style: textTheme.displayLarge?.copyWith(
                                color: AppColors.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Dernière vérification : il y a 2 minutes',
                              style: textTheme.bodyMedium?.copyWith(
                                color: AppColors.onPrimaryContainer.withValues(alpha: 0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
