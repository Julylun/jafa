import 'package:flutter/material.dart';
import 'dart:ui';
import '../../domain/models/node_model.dart';
import '../../domain/models/edge_model.dart';

class EdgePainter extends CustomPainter {
  final List<NodeModel> nodes;
  final List<EdgeModel> edges;
  final Color edgeColor;
  final Color selectionColor;
  final Animation<double> animation;

  EdgePainter({
    required this.nodes,
    required this.edges,
    required this.edgeColor,
    required this.selectionColor,
    required this.animation,
  }) : super(repaint: animation); // Repaint khi animation thay đổi

  @override
  void paint(Canvas canvas, Size size) {
    for (final edge in edges) {
      final fromNode =
          nodes.firstWhere((n) => n.id == edge.fromNodeId);
      final toNode =
          nodes.firstWhere((n) => n.id == edge.toNodeId);

      // fromNode (Con): Chính giữa trên cùng (Top Center)
      final start = fromNode.position + const Offset(110, 0); // 110 = 220/2 (width/2)
      
      // toNode (Cha/Mẹ): Chính giữa dưới cùng (Bottom Center) - Tính thêm chiều cao khi expand
      // Node height min là 250, width khi đóng là 220. Center X = 110.
      // Khi expand width là 500, nhưng vị trí neo (anchor) vẫn nên tính từ gốc
      final end = toNode.position + Offset(110, toNode.isExpanded ? 300 : 250);

      final paint = Paint()
        ..color = edge.isSelected ? selectionColor : edgeColor
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke;

      // Vẽ đường thẳng vuông góc (kiểu gia phả)
      final path = Path();
      path.moveTo(start.dx, start.dy);
      
      // Logic vẽ đường vuông góc:
      // 1. Đi lên một chút từ node con
      // 2. Đi ngang sang vị trí X của node cha
      // 3. Đi thẳng lên node cha
      
      final midY = (start.dy + end.dy) / 2;

      // Cách 1: Vuông góc đơn giản (Manhattan)
      path.lineTo(start.dx, midY);
      path.lineTo(end.dx, midY);
      path.lineTo(end.dx, end.dy);

      // Vẽ nét đứt có animation
      if (edge.type == 'dashed' || true) { // Áp dụng cho tất cả hoặc check type
        _drawDashedPath(canvas, path, paint);
      } else {
        canvas.drawPath(path, paint);
      }

      _drawArrow(canvas, end, paint);
    }
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    const double dashWidth = 10.0;
    const double dashSpace = 5.0;
    final double distance = (dashWidth + dashSpace) * (1.0 - animation.value);

    for (final PathMetric metric in path.computeMetrics()) {
      double start = -distance; // Bắt đầu từ vị trí âm để tạo hiệu ứng trôi
      while (start < metric.length) {
        final double end = start + dashWidth;
        // Chỉ vẽ phần nằm trong độ dài thực của path
        final double drawStart = start < 0 ? 0 : start;
        final double drawEnd = end > metric.length ? metric.length : end;

        if (drawEnd > drawStart) {
          canvas.drawPath(
            metric.extractPath(drawStart, drawEnd),
            paint,
          );
        }
        start += dashWidth + dashSpace;
      }
    }
  }

  void _drawArrow(Canvas canvas, Offset end, Paint paint) {
    final arrowSize = 8;

    final path = Path();
    path.moveTo(end.dx, end.dy);
    path.lineTo(end.dx - arrowSize, end.dy - arrowSize);
    path.moveTo(end.dx, end.dy);
    path.lineTo(end.dx - arrowSize, end.dy + arrowSize);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant EdgePainter oldDelegate) {
    return oldDelegate.nodes != nodes ||
        oldDelegate.edges != edges ||
        oldDelegate.edgeColor != edgeColor ||
        oldDelegate.selectionColor != selectionColor ||
        oldDelegate.animation != animation;
  }
}
