import 'package:flutter/material.dart';
import '../../domain/models/edge_model.dart';
import '../../domain/models/node_model.dart';
import '../theme/diagram_theme.dart';
import 'edge_painter.dart';
import 'node_widget.dart';

class DiagramCanvas extends StatelessWidget {
  final List<NodeModel> nodes;
  final List<EdgeModel> edges;
  final Animation<double> dashAnimation;
  final TransformationController transformationController;
  final Function(NodeModel node, Offset delta) onNodeDrag;
  final Function(NodeModel node) onNodeToggleExpand;
  final Function(Offset globalPosition, Offset localPosition) onBackgroundTap;
  final Function(NodeModel node, Offset globalPosition, Offset localPosition) onNodeContextMenu;

  const DiagramCanvas({
    super.key,
    required this.nodes,
    required this.edges,
    required this.dashAnimation,
    required this.transformationController,
    required this.onNodeDrag,
    required this.onNodeToggleExpand,
    required this.onBackgroundTap,
    required this.onNodeContextMenu,
  });

  @override
  Widget build(BuildContext context) {
    // Lấy theme từ context (đã được wrap bởi Theme widget ở cha hoặc global)
    final diagramTheme = Theme.of(context).extension<DiagramTheme>();
    final backgroundColor = diagramTheme?.canvasColor ?? Theme.of(context).colorScheme.surface;

    return InteractiveViewer(
      transformationController: transformationController,
      minScale: 0.01,
      maxScale: 5.0,
      boundaryMargin: const EdgeInsets.all(double.infinity),
      constrained: false,
      child: SizedBox(
        width: 50000,
        height: 50000,
        child: Stack(
          children: [
            GestureDetector(
              onSecondaryTapUp: (details) => onBackgroundTap(details.globalPosition, details.localPosition),
              onLongPressStart: (details) => onBackgroundTap(details.globalPosition, details.localPosition),
              child: Container(
                color: backgroundColor,
                width: 50000,
                height: 50000,
                child: CustomPaint(
                  size: const Size(50000, 50000),
                  painter: EdgePainter(
                    nodes: nodes, 
                    edges: edges,
                    animation: dashAnimation, // Truyền animation vào painter
                    edgeColor: diagramTheme?.edgeColor ?? Colors.black,
                    selectionColor: diagramTheme?.nodeColor.highLightTextColor ?? Colors.orange,
                  ),
                ),
              ),
            ),
            ...nodes.map((node) => NodeWidget(
                  node: node,
                  onDrag: (delta) => onNodeDrag(node, delta),
                  onToggleExpand: () => onNodeToggleExpand(node),
                  onContextMenu: (global, local) => onNodeContextMenu(node, global, local),
                )),
          ],
        ),
      ),
    );
  }
}