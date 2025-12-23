import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';

/// Shadcn-style Button component
class ShadButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final ButtonVariant variant;
  final ButtonSize size;
  final bool isLoading;
  final double? width;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final IconData? icon;
  final Color? iconColor;
  final BorderRadius? borderRadius;
  final double? elevation;

  const ShadButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.variant = ButtonVariant.default_,
    this.size = ButtonSize.default_,
    this.isLoading = false,
    this.width,
    this.backgroundColor,
    this.foregroundColor,
    this.icon,
    this.iconColor,
    this.borderRadius,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? context.yellow;
    final fgColor = foregroundColor ?? context.black;
    final iconClr = iconColor ?? fgColor;
    final btnBorderRadius = borderRadius ?? BorderRadius.circular(6);
    final btnElevation = elevation ?? 0;

    Widget buttonChild = child;
    if (icon != null && !isLoading) {
      buttonChild = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconClr, size: 20),
          SizedBox(width: 8),
          child,
        ],
      );
    }

    Widget button;
    switch (variant) {
      case ButtonVariant.default_:
        button = ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            foregroundColor: fgColor,
            elevation: btnElevation,
            shadowColor: btnElevation > 0
                ? Colors.black.withValues(alpha: 0.2)
                : Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: btnBorderRadius),
            padding: _getPadding(size),
            minimumSize: Size(width ?? 0, _getHeight(size)),
          ),
          child: isLoading
              ? SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(fgColor),
                  ),
                )
              : buttonChild,
        );
        break;
      case ButtonVariant.outline:
        button = OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: fgColor,
            side: BorderSide(color: bgColor, width: 1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            padding: _getPadding(size),
            minimumSize: Size(width ?? 0, _getHeight(size)),
          ),
          child: isLoading
              ? SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(fgColor),
                  ),
                )
              : child,
        );
        break;
      case ButtonVariant.ghost:
        button = TextButton(
          onPressed: isLoading ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: fgColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            padding: _getPadding(size),
            minimumSize: Size(width ?? 0, _getHeight(size)),
          ),
          child: isLoading
              ? SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(fgColor),
                  ),
                )
              : child,
        );
        break;
      case ButtonVariant.link:
        button = TextButton(
          onPressed: isLoading ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: bgColor,
            padding: EdgeInsets.zero,
            minimumSize: Size(0, 0),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: isLoading
              ? SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(bgColor),
                  ),
                )
              : child,
        );
        break;
    }

    if (width != null) {
      return SizedBox(width: width, child: button);
    }
    return button;
  }

  EdgeInsets _getPadding(ButtonSize size) {
    switch (size) {
      case ButtonSize.sm:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 6);
      case ButtonSize.default_:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 10);
      case ButtonSize.lg:
        return const EdgeInsets.symmetric(horizontal: 32, vertical: 16);
      case ButtonSize.icon:
        return const EdgeInsets.all(10);
    }
  }

  double _getHeight(ButtonSize size) {
    switch (size) {
      case ButtonSize.sm:
        return 32;
      case ButtonSize.default_:
        return 40;
      case ButtonSize.lg:
        return 48;
      case ButtonSize.icon:
        return 40;
    }
  }
}

enum ButtonVariant { default_, outline, ghost, link }

enum ButtonSize { sm, default_, lg, icon }

/// Shadcn-style Input component
class ShadInput extends StatelessWidget {
  final TextEditingController controller;
  final String? placeholder;
  final String? label;
  final String? errorText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onSuffixIconTap;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? errorBorderColor;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  const ShadInput({
    super.key,
    required this.controller,
    this.placeholder,
    this.label,
    this.errorText,
    this.obscureText = false,
    this.keyboardType,
    this.maxLength,
    this.maxLines,
    this.minLines,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixIconTap,
    this.backgroundColor,
    this.borderColor,
    this.errorBorderColor,
    this.inputFormatters,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? context.backgroundCard;
    final border = borderColor ?? Colors.transparent;
    final errorBorder = errorBorderColor ?? context.error;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Padding(
            padding: EdgeInsets.only(bottom: context.h(8)),
            child: Text(
              label!,
              style: TextStyle(
                fontFamily: context.poppins,
                fontSize: context.fs(14),
                fontWeight: FontWeight.w500,
                color: context.textSecondary,
              ),
            ),
          ),
        ],
        Container(
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: errorText != null ? errorBorder : border,
              width: errorText != null ? 1 : 0,
            ),
          ),
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            maxLength: maxLength,
            // Obscured fields must be single-line in Flutter
            maxLines: obscureText ? 1 : maxLines,
            minLines: obscureText ? 1 : minLines,
            inputFormatters: inputFormatters,
            onChanged: onChanged,
            style: TextStyle(
              fontFamily: context.poppins,
              fontSize: context.fs(14),
              color: context.textPrimary,
            ),
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: TextStyle(
                fontFamily: context.poppins,
                fontSize: context.fs(14),
                color: context.textTertiary,
              ),
              prefixIcon: prefixIcon,
              suffixIcon: suffixIcon != null
                  ? GestureDetector(onTap: onSuffixIconTap, child: suffixIcon)
                  : null,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: context.w(12),
                vertical: context.h(10),
              ),
              counterText: '',
            ),
          ),
        ),
        if (errorText != null) ...[
          SizedBox(height: context.h(4)),
          Padding(
            padding: EdgeInsets.only(left: context.w(4)),
            child: Text(
              errorText!,
              style: TextStyle(
                fontFamily: context.poppins,
                fontSize: context.fs(12),
                color: errorBorder,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Shadcn-style Card component
class ShadCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final VoidCallback? onTap;

  const ShadCard({
    super.key,
    required this.child,
    this.padding,
    this.backgroundColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? context.backgroundCard;
    final card = Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.backgroundElevated, width: 1),
      ),
      padding: padding,
      child: child,
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: card,
      );
    }

    return card;
  }
}

/// Shadcn-style Badge component
class ShadBadge extends StatelessWidget {
  final Widget child;
  final BadgeVariant variant;
  final BadgeSize size;

  const ShadBadge({
    super.key,
    required this.child,
    this.variant = BadgeVariant.default_,
    this.size = BadgeSize.default_,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    switch (variant) {
      case BadgeVariant.default_:
        bgColor = context.yellow;
        textColor = context.black;
        break;
      case BadgeVariant.secondary:
        bgColor = context.backgroundElevated;
        textColor = context.textSecondary;
        break;
      case BadgeVariant.destructive:
        bgColor = context.error;
        textColor = Colors.white;
        break;
      case BadgeVariant.outline:
        bgColor = Colors.transparent;
        textColor = context.textPrimary;
        break;
    }

    return Container(
      padding: _getPadding(size),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(9999),
        border: variant == BadgeVariant.outline
            ? Border.all(color: context.backgroundElevated, width: 1)
            : null,
      ),
      child: DefaultTextStyle(
        style: TextStyle(
          fontFamily: context.poppins,
          fontSize: _getFontSize(size),
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
        child: child,
      ),
    );
  }

  EdgeInsets _getPadding(BadgeSize size) {
    switch (size) {
      case BadgeSize.default_:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 2);
      case BadgeSize.sm:
        return const EdgeInsets.symmetric(horizontal: 6, vertical: 1);
      case BadgeSize.lg:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 4);
    }
  }

  double _getFontSize(BadgeSize size) {
    switch (size) {
      case BadgeSize.default_:
        return 12;
      case BadgeSize.sm:
        return 10;
      case BadgeSize.lg:
        return 14;
    }
  }
}

enum BadgeVariant { default_, secondary, destructive, outline }

enum BadgeSize { sm, default_, lg }
