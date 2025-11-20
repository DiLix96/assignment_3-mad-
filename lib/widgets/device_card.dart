import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../models/device.dart';

class DeviceCard extends StatefulWidget {
  final Device device;
  final VoidCallback onToggle;
  final VoidCallback onTap;

  const DeviceCard({
    super.key,
    required this.device,
    required this.onToggle,
    required this.onTap,
  });

  @override
  State<DeviceCard> createState() => _DeviceCardState();
}

class _DeviceCardState extends State<DeviceCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    _animationController.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    _animationController.reverse();
    widget.onTap();
  }

  void _handleTapCancel() {
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Card(
          elevation: AppElevation.md,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppBorderRadius.lg),
          ),
      color: widget.device.isOn ? AppColors.white : AppColors.grey100.withAlpha(128),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppBorderRadius.lg),
              border: Border.all(
        color: widget.device.isOn ? AppColors.primaryColor.withAlpha(77) : AppColors.grey300,
                width: 1,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Section: Icon and Toggle
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Device Icon
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
              color: widget.device.isOn ? AppColors.primaryLight.withAlpha(51) : AppColors.grey200,
                          borderRadius:
                              BorderRadius.circular(AppBorderRadius.md),
                        ),
                        child: Text(
                          widget.device.type.iconPath,
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                      // Toggle Switch
                      Transform.scale(
                        scale: 0.9,
                        child: Switch(
                          value: widget.device.isOn,
                          onChanged: (value) {
                            widget.onToggle();
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Device Name
                  Text(
                    widget.device.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.titleMedium,
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  // Room Name
                  Text(
                    widget.device.room,
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.grey500,
                    ),
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Status Indicator and Text
                  Row(
                    children: [
                      // Status Dot
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: widget.device.isOn
                              ? AppColors.deviceOnColor
                              : AppColors.deviceOffColor,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      // Status Text
                      Expanded(
                        child: Text(
                          widget.device.isOn ? 'ON' : 'OFF',
                          style: AppTypography.labelMedium.copyWith(
                            color: widget.device.isOn
                                ? AppColors.deviceOnColor
                                : AppColors.deviceOffColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Device Details (Brightness/Speed/Temperature)
                  if (widget.device.isOn)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor.withAlpha(26),
                        borderRadius: BorderRadius.circular(AppBorderRadius.sm),
                      ),
                      child: Text(
                        _getDetailText(),
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _getDetailText() {
    switch (widget.device.type) {
      case DeviceType.light:
        return 'Brightness: ${widget.device.brightness}%';
      case DeviceType.fan:
        return 'Speed: ${widget.device.brightness}%';
      case DeviceType.airConditioner:
        final temp = 20 + (widget.device.brightness ~/ 10);
        return 'Temperature: $temp°C';
      case DeviceType.securityCamera:
        return 'Recording...';
    }
  }
}
