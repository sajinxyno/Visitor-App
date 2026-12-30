import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';


class StepIndicator extends StatelessWidget {
  final List<String> steps;
  final int currentStep;

  const StepIndicator({
    super.key,
    required this.steps,
    this.currentStep = 0,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(steps.length, (index) {
          final isCurrent = index == currentStep;
          final isCompletedOrCurrent = index <= currentStep;
          final stepNumber = index + 1;
          final stepTitle = steps[index];

          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Circle Number
              Container(
                width: AppSpacing.extraLarge,
                height: AppSpacing.extraLarge,
                decoration: BoxDecoration(
                  color: isCompletedOrCurrent ? AppColors.primary : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isCompletedOrCurrent ? AppColors.primary : AppColors.border,
                    width: 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  '$stepNumber',
                  style: TextStyle(
                    color: isCompletedOrCurrent ? Colors.white : AppColors.textGrey,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.small),

              // Step Label
              Text(
                stepTitle,
                style: TextStyle(
                  color: isCompletedOrCurrent ? AppColors.primary : AppColors.textGrey,
                  fontSize: 13,
                  fontWeight: isCurrent ? FontWeight.bold : FontWeight.w500,
                ),
              ),

              // Connecting Divider (if not last)
              if (index < steps.length - 1) ...[
                const SizedBox(width: AppSpacing.medium),
                Container(
                  width: 20,
                  height: 1,
                  color: AppColors.border,
                ),
                const SizedBox(width: AppSpacing.medium),
              ],
            ],
          );
        }),
      ),
    );
  }
}
