// d:\2 - Private\Dev\Repositories\jafa\jafa_multiplatform\lib\features\diagram\presentation\theme\diagram_theme.dart

import 'package:flutter/material.dart';

class NodeColor extends ThemeExtension<NodeColor> {
  final Color containerBackgroundColor;
  final Color dividerColor;
  final Color aliveTextColor;
  final Color deceasedTextColor;
  final Color highLightTextColor;
  final Color smallTextColor;

  const NodeColor({
    required this.containerBackgroundColor,
    required this.dividerColor,
    required this.aliveTextColor,
    required this.deceasedTextColor,
    required this.highLightTextColor,
    required this.smallTextColor,

  });
  
  @override
  ThemeExtension<NodeColor> copyWith() {
    return NodeColor(
      containerBackgroundColor: containerBackgroundColor,
      dividerColor: dividerColor,
      aliveTextColor: aliveTextColor,
      deceasedTextColor: deceasedTextColor,
      highLightTextColor: highLightTextColor,
      smallTextColor: smallTextColor,
     );
  }
  
  @override
  ThemeExtension<NodeColor> lerp(covariant ThemeExtension<NodeColor>? other, double t) {
    if (other is! NodeColor) {
      return this;
    }
    return NodeColor(
      containerBackgroundColor: Color.lerp(containerBackgroundColor, other.containerBackgroundColor, t)!,
      dividerColor: Color.lerp(dividerColor, other.dividerColor, t)!,
      aliveTextColor: Color.lerp(aliveTextColor, other.aliveTextColor, t)!,
      deceasedTextColor: Color.lerp(deceasedTextColor, other.deceasedTextColor, t)!,
      highLightTextColor: Color.lerp(highLightTextColor, other.highLightTextColor, t)!,
      smallTextColor: Color.lerp(smallTextColor, other.smallTextColor, t)!,
     );
  }
}
class DiagramTheme extends ThemeExtension<DiagramTheme> {
  final Color canvasColor;
  final Color menuBackgroundColor;
  final Color edgeColor;
  final NodeColor nodeColor;

  const DiagramTheme({
    required this.canvasColor,
    required this.menuBackgroundColor,
    required this.nodeColor,
    required this.edgeColor,
  });

  @override
  DiagramTheme copyWith({
    Color? canvasColor,
    Color? menuBackgroundColor,
    NodeColor? nodeColor,
  }) {
    return DiagramTheme(
      canvasColor: canvasColor ?? this.canvasColor,
      menuBackgroundColor: menuBackgroundColor ?? this.menuBackgroundColor,
      nodeColor: nodeColor ?? this.nodeColor,
      edgeColor: edgeColor,
    );
  }

  @override
  DiagramTheme lerp(ThemeExtension<DiagramTheme>? other, double t) {
    if (other is! DiagramTheme) {
      return this;
    }
    return DiagramTheme(
      canvasColor: Color.lerp(canvasColor, other.canvasColor, t)!,
      menuBackgroundColor: Color.lerp(menuBackgroundColor, other.menuBackgroundColor, t)!,
      nodeColor: nodeColor.lerp(other.nodeColor, t) as NodeColor,
      edgeColor: Color.lerp(edgeColor, other.edgeColor, t)!,
    );
  }

  // Helper để tạo theme mặc định (Light)
  static const light = DiagramTheme(
    canvasColor: Color(0xFFFDF3D2),
    menuBackgroundColor: Colors.white,
    edgeColor: Colors.black,
    nodeColor: NodeColor(
      containerBackgroundColor: Colors.white,
      dividerColor: Color.fromARGB(255, 205, 205, 205),
      aliveTextColor: Colors.green,
      deceasedTextColor: Colors.red,
      highLightTextColor: Colors.orange,
      smallTextColor: Colors.black54,
     ),
  );

  // Helper để tạo theme tối (Dark)
  static const dark = DiagramTheme(
    canvasColor: Color(0xFF1E1E1E), // Màu xám đậm cho nền tối
    menuBackgroundColor: Color(0xFF2C2C2C),
    edgeColor: Colors.white,
    nodeColor: NodeColor(
      containerBackgroundColor: Color(0xFF424242), // Màu xám cho node
      dividerColor: Color(0xFF616161), // Màu xám nhạt hơn cho divider
      aliveTextColor: Colors.greenAccent, // Màu xanh sáng cho text còn sống
      deceasedTextColor: Colors.redAccent, // Màu đỏ sáng cho text đã mất
      highLightTextColor: Colors.yellowAccent, // Màu vàng sáng cho text nổi bật
      smallTextColor: Colors.white70, // Màu trắng mờ cho text nhỏ
    ),
  );
  
  // Ví dụ: Theme kiểu bản vẽ kỹ thuật (Blueprint)
  static const blueprint = DiagramTheme(
    canvasColor: Color(0xFF0D47A1), // Xanh dương đậm
    menuBackgroundColor: Color(0xFF1565C0),
    edgeColor: Colors.white,
    nodeColor: NodeColor( 
      containerBackgroundColor: Color(0xFF1976D2), // Xanh dương vừa
      dividerColor: Color(0xFF42A5F5), // Xanh dương sáng hơn cho divider
      aliveTextColor: Colors.lightBlueAccent, // Màu xanh sáng cho text còn sống
      deceasedTextColor: Colors.redAccent, // Màu đỏ sáng cho text đã mất
      highLightTextColor: Colors.yellowAccent, // Màu vàng sáng cho text nổi bật
      smallTextColor: Colors.white70, // Màu trắng mờ cho text nhỏ
     ),
  );
}
