import 'package:material_ui/material_ui.dart';
import '../models/organ_models.dart';
import '../theme/vita_theme.dart';

class InteractiveBodyMap extends StatefulWidget {
  const InteractiveBodyMap({
    super.key,
    required this.sex,
    required this.organs,
    required this.selectedOrgan,
    required this.selectedRegion,
    required this.onSelectOrgan,
  });

  final BiologicalSex sex;
  final List<OrganInfo> organs;
  final OrganInfo selectedOrgan;
  final BodyRegion? selectedRegion;
  final ValueChanged<OrganInfo> onSelectOrgan;

  @override
  State<InteractiveBodyMap> createState() => _InteractiveBodyMapState();
}

class _InteractiveBodyMapState extends State<InteractiveBodyMap> {
  final TransformationController _transformController =
      TransformationController();

  @override
  void didUpdateWidget(covariant InteractiveBodyMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedRegion != widget.selectedRegion) {
      _transformController.value = Matrix4.identity();
    }
  }

  @override
  void dispose() {
    _transformController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sexAccent = VitaTheme.sexColor(widget.sex, dark: isDark);

    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0, -0.15),
          radius: 1.05,
          colors: isDark
              ? [
                  sexAccent.withValues(alpha: 0.14),
                  const Color(0xFF0C1820),
                ]
              : [
                  sexAccent.withValues(alpha: 0.09),
                  const Color(0xFFFFFFFF),
                ],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.09)
              : sexAccent.withValues(alpha: 0.18),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            // Subtle clinical grid lines
            Positioned.fill(
              child: CustomPaint(
                painter: _ClinicalGridPainter(
                  color: (isDark ? Colors.white : Colors.teal)
                      .withValues(alpha: isDark ? 0.035 : 0.045),
                ),
              ),
            ),

            // Interactive zoomable body canvas
            Positioned.fill(
              child: InteractiveViewer(
                transformationController: _transformController,
                minScale: 1.0,
                maxScale: 2.8,
                boundaryMargin: const EdgeInsets.all(24),
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 0.56,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final w = constraints.maxWidth;
                        final h = constraints.maxHeight;
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned.fill(
                              child: CustomPaint(
                                painter: _AnatomySilhouettePainter(
                                  sex: widget.sex,
                                  accent: sexAccent,
                                  isDark: isDark,
                                  highlightRegion: widget.selectedRegion,
                                ),
                              ),
                            ),
                            ...widget.organs.map((organ) {
                              final isSelected =
                                  organ.id == widget.selectedOrgan.id;
                              final isSexSpecific =
                                  organ.visibility != OrganVisibility.both;
                              final pinSize = isSelected ? 22.0 : 14.0;
                              final left = organ.mapX * w - pinSize / 2;
                              final top = organ.mapY * h - pinSize / 2;

                              return Positioned(
                                left: left,
                                top: top,
                                child: Tooltip(
                                  message:
                                      '${organ.name} (${organ.system.label})',
                                  child: GestureDetector(
                                    onTap: () => widget.onSelectOrgan(organ),
                                    child: AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 220),
                                      width: pinSize,
                                      height: pinSize,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isSelected
                                            ? organ.system.color
                                            : organ.system.color
                                                .withValues(alpha: 0.88),
                                        border: Border.all(
                                          color: isSelected
                                              ? Colors.white
                                              : (isSexSpecific
                                                  ? sexAccent
                                                  : Colors.white
                                                      .withValues(alpha: 0.9)),
                                          width: isSelected ? 2.6 : 1.7,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: organ.system.color
                                                .withValues(
                                              alpha: isSelected ? 0.65 : 0.32,
                                            ),
                                            blurRadius: isSelected ? 12 : 4,
                                            spreadRadius: isSelected ? 2.5 : 0,
                                          ),
                                        ],
                                      ),
                                      child: isSelected
                                          ? const Icon(
                                              Icons.circle,
                                              size: 7,
                                              color: Colors.white,
                                            )
                                          : null,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),

            // Top-left live anatomy mode badge
            Positioned(
              left: 12,
              top: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: (isDark ? const Color(0xFF0E1B24) : Colors.white)
                      .withValues(alpha: 0.90),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: sexAccent.withValues(alpha: 0.35)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(widget.sex.icon, size: 15, color: sexAccent),
                    const SizedBox(width: 5),
                    Text(
                      '${widget.sex.label} Atlas • ${widget.organs.length} pins',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: sexAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Top-right reset zoom button
            Positioned(
              right: 10,
              top: 10,
              child: IconButton.filledTonal(
                tooltip: 'Reset Zoom',
                style: IconButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  backgroundColor:
                      (isDark ? const Color(0xFF13222C) : Colors.white)
                          .withValues(alpha: 0.90),
                ),
                onPressed: () {
                  _transformController.value = Matrix4.identity();
                },
                icon: const Icon(Icons.center_focus_strong_rounded, size: 18),
              ),
            ),

            // Bottom subtle pinch hint
            Positioned(
              right: 12,
              bottom: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (isDark ? Colors.black : Colors.white)
                      .withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Pinch or scroll to zoom • Tap any pin',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.62),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ClinicalGridPainter extends CustomPainter {
  const _ClinicalGridPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const step = 28.0;
    for (double x = step; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = step; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ClinicalGridPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _AnatomySilhouettePainter extends CustomPainter {
  const _AnatomySilhouettePainter({
    required this.sex,
    required this.accent,
    required this.isDark,
    required this.highlightRegion,
  });

  final BiologicalSex sex;
  final Color accent;
  final bool isDark;
  final BodyRegion? highlightRegion;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final isMale = sex == BiologicalSex.male;

    // Anatomically proportioned Male vs Female front-view silhouette
    final shoulderX = isMale ? 0.20 : 0.25;
    final waistX = isMale ? 0.30 : 0.34;
    final hipX = isMale ? 0.28 : 0.23;
    final neckX = isMale ? 0.425 : 0.438;

    final bodyPath = Path();
    // Head oval top center -> right side
    bodyPath.moveTo(w * 0.50, h * 0.028);
    // Right cranium & jaw
    bodyPath.cubicTo(
      w * 0.60,
      h * 0.028,
      w * 0.615,
      h * 0.115,
      w * (1 - neckX),
      h * 0.155,
    );
    // Right neck to shoulder
    bodyPath.cubicTo(
      w * (1 - neckX + 0.01),
      h * 0.185,
      w * (1 - shoulderX - 0.03),
      h * 0.195,
      w * (1 - shoulderX),
      h * 0.225,
    );
    // Right arm outer contour
    bodyPath.cubicTo(
      w * (1 - shoulderX + 0.075),
      h * 0.29,
      w * (1 - shoulderX + 0.115),
      h * 0.45,
      w * (1 - shoulderX + 0.125),
      h * 0.57,
    );
    // Right hand & inner arm back up to axilla
    bodyPath.quadraticBezierTo(
      w * (1 - shoulderX + 0.085),
      h * 0.60,
      w * (1 - shoulderX + 0.045),
      h * 0.56,
    );
    bodyPath.cubicTo(
      w * (1 - shoulderX + 0.025),
      h * 0.46,
      w * (1 - shoulderX - 0.015),
      h * 0.35,
      w * (1 - shoulderX - 0.065),
      h * 0.30,
    );
    // Right torso -> waist -> hip
    bodyPath.cubicTo(
      w * (1 - waistX),
      h * 0.41,
      w * (1 - waistX),
      h * 0.49,
      w * (1 - hipX),
      h * 0.60,
    );
    // Right outer leg -> ankle -> foot
    bodyPath.cubicTo(
      w * (1 - hipX + 0.015),
      h * 0.72,
      w * 0.67,
      h * 0.85,
      w * 0.65,
      h * 0.96,
    );
    bodyPath.quadraticBezierTo(w * 0.60, h * 0.985, w * 0.565, h * 0.96);
    // Right inner leg up to pelvic floor
    bodyPath.cubicTo(
      w * 0.565,
      h * 0.84,
      w * 0.545,
      h * 0.76,
      w * 0.50,
      h * 0.75,
    );
    // Left inner leg down to left foot
    bodyPath.cubicTo(
      w * 0.455,
      h * 0.76,
      w * 0.435,
      h * 0.84,
      w * 0.435,
      h * 0.96,
    );
    bodyPath.quadraticBezierTo(w * 0.40, h * 0.985, w * 0.35, h * 0.96);
    // Left outer leg up to left hip
    bodyPath.cubicTo(
      w * 0.33,
      h * 0.85,
      w * (hipX - 0.015),
      h * 0.72,
      w * hipX,
      h * 0.60,
    );
    // Left waist -> left axilla
    bodyPath.cubicTo(
      w * waistX,
      h * 0.49,
      w * waistX,
      h * 0.41,
      w * (shoulderX + 0.065),
      h * 0.30,
    );
    // Left inner arm down to hand & outer arm back up to shoulder
    bodyPath.cubicTo(
      w * (shoulderX + 0.015),
      h * 0.35,
      w * (shoulderX - 0.025),
      h * 0.46,
      w * (shoulderX - 0.045),
      h * 0.56,
    );
    bodyPath.quadraticBezierTo(
      w * (shoulderX - 0.085),
      h * 0.60,
      w * (shoulderX - 0.125),
      h * 0.57,
    );
    bodyPath.cubicTo(
      w * (shoulderX - 0.115),
      h * 0.45,
      w * (shoulderX - 0.075),
      h * 0.29,
      w * shoulderX,
      h * 0.225,
    );
    // Left shoulder -> neck -> cranium top
    bodyPath.cubicTo(
      w * (shoulderX + 0.03),
      h * 0.195,
      w * (neckX - 0.01),
      h * 0.185,
      w * neckX,
      h * 0.155,
    );
    bodyPath.cubicTo(
      w * 0.385,
      h * 0.115,
      w * 0.40,
      h * 0.028,
      w * 0.50,
      h * 0.028,
    );
    bodyPath.close();

    // Soft anatomical silhouette fill
    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          accent.withValues(alpha: isDark ? 0.24 : 0.16),
          accent.withValues(alpha: isDark ? 0.11 : 0.07),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(bodyPath, fillPaint);

    // Crisp outline stroke
    final strokePaint = Paint()
      ..color = accent.withValues(alpha: isDark ? 0.62 : 0.52)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawPath(bodyPath, strokePaint);

    // Subtle internal anatomical guide rings (ribcage, diaphragm, pelvis, midline)
    final guidePaint = Paint()
      ..color = accent.withValues(alpha: isDark ? 0.20 : 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    // Midline spine guide
    canvas.drawLine(
      Offset(w * 0.50, h * 0.16),
      Offset(w * 0.50, h * 0.66),
      guidePaint,
    );
    // Cranial contour
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.075),
        width: w * 0.17,
        height: h * 0.085,
      ),
      guidePaint,
    );
    // Thoracic rib cage outline
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.295),
        width: w * (isMale ? 0.34 : 0.30),
        height: h * 0.14,
      ),
      guidePaint,
    );
    // Diaphragm dome arch
    final diaphragmPath = Path()
      ..moveTo(w * 0.34, h * 0.365)
      ..quadraticBezierTo(w * 0.50, h * 0.325, w * 0.66, h * 0.365);
    canvas.drawPath(diaphragmPath, guidePaint);

    // Pelvic cradle guide
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.69),
        width: w * (isMale ? 0.31 : 0.36),
        height: h * 0.11,
      ),
      guidePaint,
    );

    // Optional active region spotlight ring
    if (highlightRegion != null && highlightRegion != BodyRegion.systemic) {
      final (cy, rx, ry) = switch (highlightRegion!) {
        BodyRegion.headNeck => (0.115, 0.20, 0.105),
        BodyRegion.chest => (0.295, 0.25, 0.10),
        BodyRegion.abdomen => (0.495, 0.24, 0.145),
        BodyRegion.pelvis => (0.715, 0.24, 0.10),
        BodyRegion.systemic => (0.50, 0.45, 0.45),
      };
      final spotPaint = Paint()
        ..color = accent.withValues(alpha: 0.14)
        ..style = PaintingStyle.fill;
      final spotBorder = Paint()
        ..color = accent.withValues(alpha: 0.48)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6;
      final rect = Rect.fromCenter(
        center: Offset(w * 0.50, h * cy),
        width: w * rx * 2,
        height: h * ry * 2,
      );
      canvas.drawOval(rect, spotPaint);
      canvas.drawOval(rect, spotBorder);
    }
  }

  @override
  bool shouldRepaint(covariant _AnatomySilhouettePainter oldDelegate) =>
      oldDelegate.sex != sex ||
      oldDelegate.isDark != isDark ||
      oldDelegate.highlightRegion != highlightRegion;
}
