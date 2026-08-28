import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class AvatarWidget extends StatelessWidget {
  final String? imageUrl;
  final double size;
  final bool hasBorder;
  final Color? borderColor;

  const AvatarWidget({
    super.key,
    this.imageUrl,
    this.size = 40,
    this.hasBorder = false,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: hasBorder
            ? Border.all(
                color: borderColor ?? AppColors.primaryFixed,
                width: 2,
              )
            : null,
      ),
      child: ClipOval(
        child: imageUrl != null
            ? Image.network(
                imageUrl!,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _placeholderAvatar(),
              )
            : _placeholderAvatar(),
      ),
    );
  }

  Widget _placeholderAvatar() {
    return Container(
      width: size,
      height: size,
      color: AppColors.surfaceContainerHigh,
      child: Icon(
        Icons.person,
        size: size * 0.5,
        color: AppColors.onSurfaceVariant,
      ),
    );
  }
}
