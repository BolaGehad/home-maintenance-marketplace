import 'package:flutter/material.dart';

/// Shared 5-step RTL progress indicator for Create Maintenance Request (Screens 12-16).
class RequestStepProgressBar extends StatelessWidget {
  const RequestStepProgressBar({
    super.key,
    required this.scale,
    required this.activeStep,
  });

  final double scale;
  final int activeStep;

  @override
  Widget build(BuildContext context) {
    // RTL order: 5, 4, 3, 2, 1 (1 on the right)
    final List<int> steps = [5, 4, 3, 2, 1];
    return Row(
      children: List.generate(steps.length * 2 - 1, (idx) {
        if (idx.isOdd) {
          final int rightStep = steps[(idx - 1) ~/ 2];
          final bool completedLine = rightStep <= activeStep;
          return Expanded(
            child: Container(
              height: 1.6 * scale,
              color: completedLine
                  ? const Color(0xFF0F7464)
                  : const Color(0xFFC9D3D7),
            ),
          );
        }
        final int step = steps[idx ~/ 2];
        final bool isCompleted = step < activeStep;
        final bool isActive = step == activeStep;
        final bool filled = isCompleted || isActive;

        return Container(
          width: isActive ? 24.0 * scale : 20.0 * scale,
          height: isActive ? 24.0 * scale : 20.0 * scale,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: filled ? const Color(0xFF0F7464) : const Color(0xFFF6F8F9),
            border: filled
                ? null
                : Border.all(
                    color: const Color(0xFFC5CFD3),
                    width: 1.2 * scale,
                  ),
          ),
          child: Center(
            child: isCompleted
                ? Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 12.0 * scale,
                  )
                : Text(
                    '$step',
                    style: TextStyle(
                      color: isActive ? Colors.white : const Color(0xFF7D898D),
                      fontFamily: 'NotoSans',
                      fontSize: isActive ? 11.0 * scale : 9.2 * scale,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
          ),
        );
      }),
    );
  }
}

/// Shared two-button footer ("التالي" + "السابق ->") for Steps 2-4.
class StepBottomButtons extends StatelessWidget {
  const StepBottomButtons({
    super.key,
    required this.scale,
    this.onPrevious,
    this.onNext,
  });

  final double scale;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Left: Primary "التالي"
        Expanded(
          child: SizedBox(
            height: 44.0 * scale,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0 * scale),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF167F7A),
                    Color(0xFF0E716D),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0F7464).withValues(alpha: 0.2),
                    blurRadius: 10.0 * scale,
                    offset: Offset(0, 3.0 * scale),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12.0 * scale),
                  onTap: onNext,
                  child: Center(
                    child: Text(
                      'التالي',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'NotoKufiArabic',
                        fontFamilyFallback: const ['NotoSans'],
                        fontSize: 13.0 * scale,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 10.0 * scale),
        // Right: Outlined "السابق ->"
        Expanded(
          child: SizedBox(
            height: 44.0 * scale,
            child: OutlinedButton(
              onPressed: onPrevious ?? () => Navigator.of(context).maybePop(),
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFFF6F8F9),
                side: BorderSide(
                  color: const Color(0xFFC5CFD3),
                  width: 1.0 * scale,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0 * scale),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      'السابق',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: const Color(0xFF14191D),
                        fontFamily: 'NotoKufiArabic',
                        fontFamilyFallback: const ['NotoSans'],
                        fontSize: 12.5 * scale,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(width: 6.0 * scale),
                  Icon(
                    Icons.arrow_forward,
                    color: const Color(0xFF14191D),
                    size: 15.5 * scale,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
