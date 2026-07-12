import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

enum AlertCardSeverity { critical, warning }

class AlertCard extends StatefulWidget {
  final AlertCardSeverity severity;
  final String title;
  final String timeAgo;
  final IconData detailIcon;
  final String detailText;
  final String detailValue;
  final String detailUnit;

  const AlertCard({
    super.key,
    required this.severity,
    required this.title,
    required this.timeAgo,
    required this.detailIcon,
    required this.detailText,
    required this.detailValue,
    required this.detailUnit,
  });

  @override
  State<AlertCard> createState() => _AlertCardState();
}

class _AlertCardState extends State<AlertCard> {
  bool _isDismissing = false;
  bool _isProcessing = false;
  bool _isAcknowledged = false;

  void _handleAcknowledge() {
    setState(() => _isProcessing = true);

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() {
        _isProcessing = false;
        _isAcknowledged = true;
      });
      Future.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) return;
        setState(() => _isDismissing = true);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isDismissing) return const SizedBox.shrink();

    final textTheme = Theme.of(context).textTheme;
    final isCritical = widget.severity == AlertCardSeverity.critical;

    final borderColor =
        isCritical ? AppColors.error : AppColors.onTertiaryContainer;
    final iconContainerColor =
        isCritical ? AppColors.errorContainer : AppColors.tertiaryFixed;
    final iconColor = isCritical ? AppColors.error : AppColors.tertiary;
    final labelColor = isCritical ? AppColors.error : AppColors.tertiary;
    final buttonBgColor =
        isCritical ? AppColors.error : Colors.transparent;
    final buttonBorderColor =
        isCritical ? Colors.transparent : AppColors.tertiary;
    final buttonTextColor =
        isCritical ? AppColors.onError : AppColors.tertiary;
    final buttonIcon = isCritical ? Icons.error : Icons.warning;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      opacity: _isDismissing ? 0.0 : 1.0,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        offset: _isDismissing ? const Offset(1.2, 0) : Offset.zero,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: borderColor, width: 4),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.gutterCard),
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Title row ───────────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: iconContainerColor,
                          ),
                          child: Icon(buttonIcon,
                              color: iconColor, size: 28),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isCritical ? 'CRITIQUE' : 'ATTENTION',
                              style: textTheme.labelMedium?.copyWith(
                                color: labelColor,
                                letterSpacing: 1,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              widget.title,
                              style: textTheme.displaySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      widget.timeAgo,
                      style: textTheme.labelMedium?.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.stackMd),

                // ── Detail row ───────────────────────────────────────
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(widget.detailIcon,
                          color: AppColors.onSurfaceVariant),
                      const SizedBox(width: 12),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                            children: [
                              TextSpan(text: '${widget.detailText}: '),
                              TextSpan(
                                text:
                                    '${widget.detailValue}${widget.detailUnit}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.stackMd),

                // ── Action button ────────────────────────────────────
                ElevatedButton(
                  onPressed: _isProcessing || _isAcknowledged
                      ? null
                      : _handleAcknowledge,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        _isAcknowledged ? AppColors.primary : buttonBgColor,
                    foregroundColor: _isAcknowledged
                        ? AppColors.onPrimary
                        : buttonTextColor,
                    disabledBackgroundColor: _isAcknowledged
                        ? AppColors.primary
                        : buttonBgColor.withValues(alpha: 0.8),
                    disabledForegroundColor: _isAcknowledged
                        ? AppColors.onPrimary
                        : buttonTextColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    side: !isCritical && !_isAcknowledged
                        ? BorderSide(color: buttonBorderColor, width: 2)
                        : BorderSide.none,
                    minimumSize: const Size(double.infinity, 56),
                    elevation: isCritical && !_isAcknowledged ? 4 : 0,
                  ),
                  child: _buildButtonChild(buttonTextColor),
                ),
              ],
            ),
          ),
          ),
        ),
      ),
    );
  }

  Widget _buildButtonChild(Color textColor) {
    if (_isProcessing) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
                color: textColor, strokeWidth: 2),
          ),
          const SizedBox(width: 12),
          const Text('TRAITEMENT...'),
        ],
      );
    }
    if (_isAcknowledged) {
      return const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.done_all),
          SizedBox(width: 8),
          Text('ACQUITTÉ'),
        ],
      );
    }
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.check_circle),
        SizedBox(width: 8),
        Text('ACQUITTER'),
      ],
    );
  }
}
