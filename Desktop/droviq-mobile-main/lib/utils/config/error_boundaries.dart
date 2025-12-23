import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Professional error boundary widget with beautiful UI
class ErrorBoundary extends StatefulWidget {
  final Widget child;
  final Widget? fallback;
  final Function(FlutterErrorDetails)? onError;
  final bool showErrorDetails;

  const ErrorBoundary({
    super.key,
    required this.child,
    this.fallback,
    this.onError,
    this.showErrorDetails = false,
  });

  @override
  State<ErrorBoundary> createState() => _ErrorBoundaryState();
}

class _ErrorBoundaryState extends State<ErrorBoundary>
    with SingleTickerProviderStateMixin {
  FlutterErrorDetails? _errorDetails;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animations
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    // Set up error handling
    FlutterError.onError = (FlutterErrorDetails details) {
      widget.onError?.call(details);

      debugPrint('ErrorBoundary caught error: ${details.exception}');
      if (details.stack != null) {
        debugPrint('Stack trace: ${details.stack}');
      }

      if (mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() {
              _errorDetails = details;
            });
            _animationController.forward();
          }
        });
      }
    };
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_errorDetails != null) {
      final fallback = widget.fallback ?? _buildDefaultErrorWidget();
      return Directionality(
        textDirection: TextDirection.ltr,
        child: Material(color: const Color(0xFFF7F7F9), child: fallback),
      );
    }

    return widget.child;
  }

  Widget _buildDefaultErrorWidget() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated error icon with gradient
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFFD83D32).withOpacity(0.1),
                      const Color(0xFFD83D32).withOpacity(0.05),
                    ],
                  ),
                ),
                child: Icon(
                  Icons.error_outline_rounded,
                  size: 64,
                  color: const Color(0xFFD83D32),
                ),
              ),
              const SizedBox(height: 32),

              // Error title
              Text(
                'اوه! مشکلی پیش آمد',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff161A22),
                  fontFamily: 'Poppins',
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // Error message
              Text(
                'متأسفانه خطایی رخ داده است.\nلطفاً دوباره تلاش کنید.',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff6D6D6D),
                  fontFamily: 'Poppins',
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              // Error details (if enabled)
              if (widget.showErrorDetails && _errorDetails != null) ...[
                const SizedBox(height: 24),
                Container(
                  constraints: const BoxConstraints(maxHeight: 200),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xffEEEEEE),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xffD3D3D3),
                      width: 1,
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      _errorDetails!.exception.toString(),
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        color: Color(0xff6D6D6D),
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 40),

              // Retry button with beautiful design
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _animationController.reverse().then((_) {
                      if (mounted) {
                        setState(() {
                          _errorDetails = null;
                        });
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff1877F2),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'تلاش مجدد',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Network error boundary with specific UI
class NetworkErrorBoundary extends StatefulWidget {
  final Widget child;
  final Widget? fallback;
  final VoidCallback? onRetry;

  const NetworkErrorBoundary({
    super.key,
    required this.child,
    this.fallback,
    this.onRetry,
  });

  @override
  State<NetworkErrorBoundary> createState() => _NetworkErrorBoundaryState();
}

class _NetworkErrorBoundaryState extends State<NetworkErrorBoundary>
    with SingleTickerProviderStateMixin {
  bool _hasError = false;
  String? _errorMessage;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      final fallback = widget.fallback ?? _buildNetworkErrorWidget();
      return Directionality(
        textDirection: TextDirection.ltr,
        child: Material(
          color: const Color(0xFFF7F7F9),
          child: FadeTransition(opacity: _fadeAnimation, child: fallback),
        ),
      );
    }

    return widget.child;
  }

  Widget _buildNetworkErrorWidget() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Network icon with animation
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFFE5AF30).withOpacity(0.15),
                  const Color(0xFFE5AF30).withOpacity(0.05),
                ],
              ),
            ),
            child: Icon(
              Icons.wifi_off_rounded,
              size: 56,
              color: const Color(0xFFE5AF30),
            ),
          ),
          const SizedBox(height: 28),

          Text(
            'مشکل اتصال',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: const Color(0xff161A22),
              fontFamily: 'Poppins',
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          Text(
            _errorMessage ??
                'لطفاً اتصال اینترنت خود را بررسی کنید و دوباره تلاش کنید.',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: const Color(0xff6D6D6D),
              fontFamily: 'Poppins',
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          ElevatedButton.icon(
            onPressed: () {
              _animationController.reverse().then((_) {
                if (mounted) {
                  setState(() {
                    _hasError = false;
                    _errorMessage = null;
                  });
                  widget.onRetry?.call();
                }
              });
            },
            icon: const Icon(Icons.refresh_rounded, size: 20),
            label: Text(
              'تلاش مجدد',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff1877F2),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void setError(String? message) {
    if (mounted) {
      setState(() {
        _hasError = true;
        _errorMessage = message;
      });
      _animationController.forward();
    }
  }
}

/// Image error boundary
class ImageErrorBoundary extends StatefulWidget {
  final Widget child;
  final String? imageUrl;
  final Widget? fallback;

  const ImageErrorBoundary({
    super.key,
    required this.child,
    this.imageUrl,
    this.fallback,
  });

  @override
  State<ImageErrorBoundary> createState() => _ImageErrorBoundaryState();
}

class _ImageErrorBoundaryState extends State<ImageErrorBoundary> {
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      final fallback = widget.fallback ?? _buildImageErrorWidget();
      return Directionality(textDirection: TextDirection.ltr, child: fallback);
    }

    return widget.child;
  }

  Widget _buildImageErrorWidget() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffEEEEEE),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.broken_image_rounded,
            size: 40,
            color: const Color(0xffC5C5C5),
          ),
          const SizedBox(height: 8),
          Text(
            'تصویر در دسترس نیست',
            style: TextStyle(
              color: const Color(0xff6D6D6D),
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }

  void setError() {
    if (mounted) {
      setState(() {
        _hasError = true;
      });
    }
  }
}

/// Global error handler
class GlobalErrorHandler {
  static void initialize() {
    FlutterError.onError = (FlutterErrorDetails details) {
      _logError(details.exception, details.stack);

      if (kDebugMode) {
        FlutterError.presentError(details);
      }
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      _logError(error, stack);
      return true;
    };
  }

  static void _logError(dynamic error, StackTrace? stack) {
    debugPrint('Global error caught: $error');
    if (stack != null) {
      debugPrint('Stack trace: $stack');
    }
  }
}

/// Beautiful fallback states
class FallbackStates {
  static Widget loading({String? message, double size = 32}) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: size,
              height: size,
              child: const CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xff1877F2)),
              ),
            ),
            if (message != null) ...[
              const SizedBox(height: 16),
              Text(
                message,
                style: TextStyle(
                  color: const Color(0xff6D6D6D),
                  fontSize: 14,
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  static Widget error({
    String? message,
    VoidCallback? onRetry,
    IconData icon = Icons.error_outline_rounded,
  }) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Material(
        color: Colors.transparent,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 56, color: const Color(0xFFD83D32)),
                const SizedBox(height: 16),
                Text(
                  message ?? 'مشکلی پیش آمد',
                  style: TextStyle(
                    color: const Color(0xFFD83D32),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                  textAlign: TextAlign.center,
                ),
                if (onRetry != null) ...[
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: const Text(
                      'تلاش مجدد',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff1877F2),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget empty({
    String? message,
    IconData icon = Icons.inbox_outlined,
    VoidCallback? onAction,
    String? actionLabel,
  }) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Material(
        color: Colors.transparent,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 72, color: const Color(0xffC5C5C5)),
                const SizedBox(height: 20),
                Text(
                  message ?? 'داده‌ای وجود ندارد',
                  style: TextStyle(
                    color: const Color(0xff6D6D6D),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Poppins',
                  ),
                  textAlign: TextAlign.center,
                ),
                if (onAction != null && actionLabel != null) ...[
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: onAction,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff1877F2),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      actionLabel,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget networkError({String? message, VoidCallback? onRetry}) {
    return error(
      message: message ?? 'خطای اتصال به اینترنت',
      onRetry: onRetry,
      icon: Icons.wifi_off_rounded,
    );
  }

  static Widget imageError({double? width, double? height}) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: const Color(0xffEEEEEE),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.broken_image_rounded,
              size: 32,
              color: const Color(0xffC5C5C5),
            ),
            const SizedBox(height: 6),
            Text(
              'تصویر در دسترس نیست',
              style: TextStyle(
                color: const Color(0xff6D6D6D),
                fontSize: 11,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Mixin for widgets that need error boundary functionality
mixin ErrorBoundaryMixin<T extends StatefulWidget> on State<T> {
  bool _hasError = false;
  String? _errorMessage;

  bool get hasError => _hasError;
  String? get errorMessage => _errorMessage;

  void setError(String? message) {
    if (mounted) {
      setState(() {
        _hasError = true;
        _errorMessage = message;
      });
    }
  }

  void clearError() {
    if (mounted) {
      setState(() {
        _hasError = false;
        _errorMessage = null;
      });
    }
  }

  Widget buildErrorWidget() {
    return FallbackStates.error(message: _errorMessage, onRetry: clearError);
  }

  Widget buildWithErrorBoundary(Widget child) {
    if (_hasError) {
      return buildErrorWidget();
    }
    return child;
  }
}

/// Performance-aware error boundary
class PerformanceAwareErrorBoundary extends StatefulWidget {
  final Widget child;
  final Widget? fallback;
  final bool reduceAnimationsOnError;

  const PerformanceAwareErrorBoundary({
    super.key,
    required this.child,
    this.fallback,
    this.reduceAnimationsOnError = true,
  });

  @override
  State<PerformanceAwareErrorBoundary> createState() =>
      _PerformanceAwareErrorBoundaryState();
}

class _PerformanceAwareErrorBoundaryState
    extends State<PerformanceAwareErrorBoundary> {
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      final errorWidget =
          widget.fallback ??
          FallbackStates.error(
            onRetry: () {
              setState(() {
                _hasError = false;
              });
            },
          );

      final widgetToReturn = widget.reduceAnimationsOnError
          ? AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: errorWidget,
            )
          : errorWidget;

      return Directionality(
        textDirection: TextDirection.ltr,
        child: Material(color: const Color(0xFFF7F7F9), child: widgetToReturn),
      );
    }

    return ErrorBoundary(
      onError: (details) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() {
              _hasError = true;
            });
          }
        });
      },
      child: widget.child,
    );
  }
}
