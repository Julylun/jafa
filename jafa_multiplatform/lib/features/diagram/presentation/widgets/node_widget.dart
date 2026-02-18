import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/models/node_model.dart';
import '../resources/diagram_strings.dart';
import '../theme/diagram_theme.dart';

class NodeWidget extends StatefulWidget {
  final NodeModel node;
  final Function(Offset delta) onDrag;
  final VoidCallback onToggleExpand;
  final Function(Offset globalPosition, Offset localPosition) onContextMenu;

  const NodeWidget({
    super.key,
    required this.node,
    required this.onDrag,
    required this.onToggleExpand,
    required this.onContextMenu,
  });

  @override
  State<NodeWidget> createState() => _NodeWidgetState();
}

class _NodeWidgetState extends State<NodeWidget> {
  Timer? _hoverTimer;
  Timer? _closeTimer; // Timer để trì hoãn việc đóng overlay
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  void dispose() {
    _hoverTimer?.cancel();
    _closeTimer?.cancel();
    _removeOverlay();
    super.dispose();
  }

  void _onHoverEnter(PointerEvent event) {
    _closeTimer?.cancel(); // Hủy việc đóng nếu chuột quay lại node
    _hoverTimer?.cancel(); // Reset timer mở
    _hoverTimer = Timer(const Duration(milliseconds: 200), () {
      _showOverlay();
    });
  }

  void _onHoverExit(PointerEvent event) {
    _hoverTimer?.cancel();
    // Đợi 300ms trước khi đóng để người dùng kịp di chuột sang overlay
    _closeTimer = Timer(const Duration(milliseconds: 300), _removeOverlay);
  }

  void _showOverlay() {
    if (_overlayEntry != null) return;

    final overlayState = Overlay.of(context);
    final diagramTheme = Theme.of(context).extension<DiagramTheme>();
    final nodeColor = diagramTheme?.nodeColor;

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          width: 300, // Chiều rộng của Float Node
          child: CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: const Offset(230, 0), // Hiển thị bên phải node (220 width + 10 gap)
              child: MouseRegion(
                onEnter: (_) => _closeTimer?.cancel(), // Chuột vào panel -> Hủy đóng
                onExit: (_) => _closeTimer = Timer(const Duration(milliseconds: 300), _removeOverlay), // Chuột ra panel -> Đóng sau 300ms
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic, // Hiệu ứng trượt nhẹ nhàng
                  builder: (context, value, child) {
                    return Transform.translate(
                      offset: Offset(0, 20 * (1 - value)), // Trượt từ dưới lên 20px
                      child: Opacity(
                        opacity: value,
                        child: child,
                      ),
                    );
                  },
                  child: Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.transparent,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: nodeColor?.containerBackgroundColor ?? Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: nodeColor?.dividerColor ?? Colors.grey.withOpacity(0.5),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.strings.expandedInfo,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: nodeColor?.highLightTextColor,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 12),
                          // Dạng Text thường
                          NodeInfoRow(
                            label: 'Quê quán',
                            value: 'Hà Nội, Việt Nam',
                            labelColor: nodeColor?.highLightTextColor,
                            valueColor: nodeColor?.smallTextColor,
                          ),
                          const SizedBox(height: 8),
                          // Dạng Button
                          NodeInfoButtonRow(
                          label: 'Hành động',
                          buttonText: 'Xem chi tiết',
                          onPressed: () {
                            ScaffoldMessenger.of(this.context).showSnackBar(
                              const SnackBar(content: Text("Đã bấm xem chi tiết")),
                            );
                          },
                          labelColor: nodeColor?.highLightTextColor,
                        ),
                          const SizedBox(height: 8),
                          // Dạng Link
                          NodeInfoLinkRow(
                            label: 'Website',
                            displayText: 'Truy cập Jafa',
                            url: 'https://google.com', // Link thực tế sẽ mở
                            labelColor: nodeColor?.highLightTextColor,
                          ),
                          const SizedBox(height: 8),
                          // Dạng Hover Float (Nested)
                          NodeInfoHoverRow(
                            label: 'Gia phả',
                            value: 'Rê chuột vào đây',
                            hoverContent: 'Đây là thông tin phụ\nđược hiển thị trong\nmột panel khác.',
                            labelColor: nodeColor?.highLightTextColor,
                            valueColor: Colors.purple,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        );
      },
    );

    overlayState.insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    final diagramTheme = Theme.of(context).extension<DiagramTheme>();
    final nodeColor = diagramTheme?.nodeColor;

    return Positioned(
      left: widget.node.position.dx,
      top: widget.node.position.dy,
      child: CompositedTransformTarget(
        link: _layerLink,
        child: MouseRegion(
          onEnter: _onHoverEnter,
          onExit: _onHoverExit,
          child: GestureDetector(
            onPanUpdate: (details) {
              widget.onDrag(details.delta);
              // Ẩn overlay khi đang kéo node để tránh rối mắt
              _removeOverlay();
            },
            // onTap: widget.onToggleExpand, // Bỏ click expand
            onSecondaryTapUp: (details) =>
                widget.onContextMenu(details.globalPosition, details.localPosition),
            child: RepaintBoundary(
              child: Container(
                width: 220, // Kích thước cố định, không expand nữa
                constraints: const BoxConstraints(minHeight: 250),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: nodeColor?.containerBackgroundColor ?? Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: widget.node.isSelected
                        ? (nodeColor?.highLightTextColor ?? Colors.blue)
                        : (nodeColor?.containerBackgroundColor ??
                              Colors.transparent),
                    width: widget.node.isSelected ? 2 : 0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).shadowColor.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage(widget.node.image),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      height: 0.5,
                      color: nodeColor?.dividerColor ?? Colors.grey,
                      margin: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 20,
                      ),
                    ),
                    Text(
                      "${widget.node.firstName} ${widget.node.lastName}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Inter",
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                    Text(
                      "2009",
                      style: TextStyle(
                        fontSize: 14,
                        color: nodeColor?.smallTextColor ?? Colors.grey,
                        fontFamily: "Inter",
                      ),
                    ),
                    Text(
                      widget.node.alive
                          ? context.strings.alive
                          : context.strings.deceased,
                      style: TextStyle(
                        fontSize: 14,
                        color: widget.node.alive
                            ? (nodeColor?.aliveTextColor ?? Colors.green)
                            : (nodeColor?.deceasedTextColor ?? Colors.red),
                        fontFamily: "Inter",
                      ),
                    ),
                    //Add divider giữa 2 phần thông tin
                    Container(
                      width: double.infinity,
                      height: 0.5,
                      color: nodeColor?.dividerColor ?? Colors.grey,
                      margin: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 45,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      height: 0.5,
                      color: nodeColor?.dividerColor ?? Colors.grey,
                      margin: const EdgeInsets.symmetric(
                        vertical: 3,
                        horizontal: 65,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NodeInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? labelColor;
  final Color? valueColor;

  const NodeInfoRow({
    required this.label,
    required this.value,
    this.labelColor,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$label: ',
          style: TextStyle(fontWeight: FontWeight.bold, color: labelColor),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(color: valueColor),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class NodeInfoButtonRow extends StatelessWidget {
  final String label;
  final String buttonText;
  final VoidCallback onPressed;
  final Color? labelColor;

  const NodeInfoButtonRow({
    super.key,
    required this.label,
    required this.buttonText,
    required this.onPressed,
    this.labelColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$label: ',
          style: TextStyle(fontWeight: FontWeight.bold, color: labelColor),
        ),
        InkWell(
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.blue.withOpacity(0.5)),
            ),
            child: Text(
              buttonText,
              style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );
  }
}

class NodeInfoLinkRow extends StatelessWidget {
  final String label;
  final String displayText;
  final String url;
  final Color? labelColor;

  const NodeInfoLinkRow({
    super.key,
    required this.label,
    required this.displayText,
    required this.url,
    this.labelColor,
  });

  Future<void> _launchUrl() async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $uri');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$label: ',
          style: TextStyle(fontWeight: FontWeight.bold, color: labelColor),
        ),
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: _launchUrl,
            behavior: HitTestBehavior.opaque, // Bắt sự kiện click trên toàn bộ vùng text
            child: Text(
              displayText,
              style: const TextStyle(
                color: Colors.blue,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class NodeInfoHoverRow extends StatefulWidget {
  final String label;
  final String value;
  final String hoverContent;
  final Color? labelColor;
  final Color? valueColor;

  const NodeInfoHoverRow({
    super.key,
    required this.label,
    required this.value,
    required this.hoverContent,
    this.labelColor,
    this.valueColor,
  });

  @override
  State<NodeInfoHoverRow> createState() => _NodeInfoHoverRowState();
}

class _NodeInfoHoverRowState extends State<NodeInfoHoverRow> {
  final LayerLink _link = LayerLink();
  OverlayEntry? _entry;

  @override
  void dispose() {
    _hide();
    super.dispose();
  }

  void _show() {
    if (_entry != null) return;
    _entry = OverlayEntry(
      builder: (context) => Positioned(
        width: 200,
        child: CompositedTransformFollower(
          link: _link,
          offset: const Offset(10, 20), // Hiển thị lệch xuống dưới một chút
          child: Material(
            elevation: 10,
            borderRadius: BorderRadius.circular(8),
            color: Colors.black87,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                widget.hoverContent,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(_entry!);
  }

  void _hide() {
    _entry?.remove();
    _entry = null;
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _link,
      child: MouseRegion(
        onEnter: (_) => _show(),
        onExit: (_) => _hide(),
        child: Row(
          children: [
            Text(
              '${widget.label}: ',
              style: TextStyle(fontWeight: FontWeight.bold, color: widget.labelColor),
            ),
            Text(
              widget.value,
              style: TextStyle(
                color: widget.valueColor,
                fontStyle: FontStyle.italic,
                decoration: TextDecoration.underline,
                decorationStyle: TextDecorationStyle.dotted
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.info_outline, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
