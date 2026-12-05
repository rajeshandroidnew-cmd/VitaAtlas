import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';

class NetworkMedicalImage extends StatelessWidget {
  const NetworkMedicalImage({
    super.key,
    required this.url,
    required this.fallbackIcon,
    required this.accentColor,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.borderRadius = const BorderRadius.all(Radius.circular(14)),
    this.caption,
    this.allowFullscreen = false,
    this.backgroundColor,
  });

  static const String kUserAgent =
      'VitaAtlasApp/1.0 (Educational Human Anatomy Atlas; https://vitaatlas.app)';

  final String url;
  final IconData fallbackIcon;
  final Color accentColor;
  final double? height;
  final double? width;
  final BoxFit fit;
  final BorderRadius borderRadius;
  final String? caption;
  final bool allowFullscreen;
  final Color? backgroundColor;

  Map<String, String>? get _headers =>
      kIsWeb ? null : const {'User-Agent': kUserAgent};

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = backgroundColor ??
        (isDark
            ? accentColor.withValues(alpha: 0.14)
            : accentColor.withValues(alpha: 0.08));

    final image = ClipRRect(
      borderRadius: borderRadius,
      child: Container(
        width: width,
        height: height,
        color: bg,
        child: Image.network(
          url,
          width: width,
          height: height,
          fit: fit,
          headers: _headers,
          filterQuality: FilterQuality.medium,
          frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
            if (wasSynchronouslyLoaded || frame != null) {
              return AnimatedOpacity(
                opacity: 1,
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOut,
                child: child,
              );
            }
            return _LoadingPlaceholder(
              accentColor: accentColor,
              icon: fallbackIcon,
            );
          },
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return _LoadingPlaceholder(
              accentColor: accentColor,
              icon: fallbackIcon,
              value: progress.expectedTotalBytes != null
                  ? progress.cumulativeBytesLoaded /
                      progress.expectedTotalBytes!
                  : null,
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return _OfflineFallback(
              icon: fallbackIcon,
              accentColor: accentColor,
            );
          },
        ),
      ),
    );

    if (!allowFullscreen) return image;

    return GestureDetector(
      onTap: () => _openFullscreen(context),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          image,
          Positioned(
            right: 10,
            bottom: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.58),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.zoom_in_rounded, color: Colors.white, size: 15),
                  SizedBox(width: 4),
                  Text(
                    'Zoom',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openFullscreen(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.90),
      builder: (ctx) => Dialog.fullscreen(
        backgroundColor: Colors.black,
        child: SafeArea(
          child: Stack(
            children: [
              Center(
                child: InteractiveViewer(
                  minScale: 0.8,
                  maxScale: 4.5,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Image.network(
                      url,
                      headers: _headers,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => _OfflineFallback(
                        icon: fallbackIcon,
                        accentColor: accentColor,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: IconButton.filled(
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.18),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ),
              if (caption != null)
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 20,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.14),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          caption!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Source: Wikimedia Commons (CC / Public Domain) • Pinch to zoom',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.72),
                            fontSize: 11,
                          ),
                        ),
                      ],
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

class _LoadingPlaceholder extends StatelessWidget {
  const _LoadingPlaceholder({
    required this.accentColor,
    required this.icon,
    this.value,
  });

  final Color accentColor;
  final IconData icon;
  final double? value;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxHeight < 80;
        return Center(
          child: compact
              ? SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    value: value,
                    strokeWidth: 2,
                    color: accentColor,
                  ),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon,
                        color: accentColor.withValues(alpha: 0.35), size: 26),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        value: value,
                        strokeWidth: 2.2,
                        color: accentColor,
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}

class _OfflineFallback extends StatelessWidget {
  const _OfflineFallback({
    required this.icon,
    required this.accentColor,
  });

  final IconData icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxHeight < 92;
        return Center(
          child: compact
              ? Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: accentColor, size: 22),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, color: accentColor, size: 24),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Offline preview',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: accentColor.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
