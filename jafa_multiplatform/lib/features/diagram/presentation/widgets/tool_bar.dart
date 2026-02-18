import 'package:flutter/material.dart';
import '../resources/diagram_strings.dart';
import '../theme/diagram_theme.dart';

class DiagramToolbar extends StatelessWidget {
  final VoidCallback onAddNode;

  const DiagramToolbar({super.key, required this.onAddNode});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final diagramTheme = theme.extension<DiagramTheme>();

    return Positioned(
      bottom: 32, // Cách đáy màn hình 32px
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: diagramTheme?.menuBackgroundColor ?? theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(12), // Bo tròn mạnh
            boxShadow: [
              BoxShadow(
                color: theme.shadowColor.withOpacity(0.15),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(icon: const Icon(Icons.near_me), onPressed: () {}, tooltip: 'Select'),
              IconButton(icon: const Icon(Icons.pan_tool_outlined), onPressed: () {}, tooltip: 'Hand Tool'),
              Container(height: 24, width: 1, color: theme.dividerColor, margin: const EdgeInsets.symmetric(horizontal: 8)),
              IconButton(
                icon: const Icon(Icons.add_box_outlined), 
                // Thêm node vào giữa canvas (tọa độ giả định 25000, 25000)
                onPressed: onAddNode, 
                tooltip: context.strings.addNode
              ),
              IconButton(icon: const Icon(Icons.text_fields), onPressed: () {}, tooltip: 'Text'),
              Container(height: 24, width: 1, color: theme.dividerColor, margin: const EdgeInsets.symmetric(horizontal: 8)),
              IconButton(icon: const Icon(Icons.undo), onPressed: () {}, tooltip: 'Undo'),
              IconButton(icon: const Icon(Icons.redo), onPressed: () {}, tooltip: 'Redo'),
            ],
          ),
        ),
      ),
    );
  }
  }