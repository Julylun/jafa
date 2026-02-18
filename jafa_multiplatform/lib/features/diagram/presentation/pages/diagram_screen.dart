import 'package:dio/dio.dart';
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/diagram_remote_data_source.dart';
import '../../data/repositories/diagram_repository_impl.dart';
import '../../domain/models/node_model.dart';
import '../../domain/models/edge_model.dart';
import '../widgets/diagram_canvas.dart';
import '../widgets/tool_bar.dart';
import '../widgets/chat_pane.dart';
import 'dart:developer' as developer; // Dùng để log chi tiết hơn khi cần thiết
import '../theme/diagram_theme.dart';
import '../resources/diagram_strings.dart';
import '../../../../core/theme/app_theme_provider.dart';

class DiagramScreen extends ConsumerStatefulWidget {
  const DiagramScreen({super.key});

  @override
  ConsumerState<DiagramScreen> createState() => _DiagramScreenState();
}

class _DiagramScreenState extends ConsumerState<DiagramScreen>
    with SingleTickerProviderStateMixin {
  List<NodeModel>? _nodes;
  String? _errorMessage;
  final List<EdgeModel> edges = [];
  final TransformationController _transformationController = TransformationController();
  bool _isCentered = false;
  bool _isChatOpen = false; // Trạng thái đóng mở Chat Pane
  late final AnimationController _dashAnimationController;

  @override
  void initState() {
    super.initState();

    if (kIsWeb) {
      BrowserContextMenu.disableContextMenu();
    }

    // Khởi tạo animation controller chạy vô tận
    _dashAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();

    _initData();
  }

  // Tách logic khởi tạo API ra hàm riêng
  void _initData() {
    // 1. Cấu hình Base URL
    String baseUrl = _getBaseUrl();

    // 2. Khởi tạo Dio & Repository
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
    ));
    final dataSource = DiagramRemoteDataSourceImpl(dio: dio);
    final repository = DiagramRepositoryImpl(remoteDataSource: dataSource);

    // 3. Gọi API
    _fetchNodes(repository);
  }

  String _getBaseUrl() {
    if (kIsWeb) return 'http://localhost:8080/api';
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8080/api';
    }
    return 'http://localhost:8080/api';
  }

  @override
  void dispose() {
    if (kIsWeb) {
      BrowserContextMenu.enableContextMenu();
    }
    _transformationController.dispose();
    _dashAnimationController.dispose();
    super.dispose();
  }

  Future<void> _fetchNodes(DiagramRepositoryImpl repository) async {
    try {
      final nodes = await repository.getNodes();
      if (mounted) {
        setState(() {
          _nodes = nodes;
          _errorMessage = null;
          _calculateEdges();
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
          _nodes = null;
        });
      }
    }
  }

  // Tách logic tính toán Edges
  void _calculateEdges() {
    edges.clear();
    if (_nodes == null) return;

    for (var node in _nodes!) {
      // Dời toạ độ (0,0) của API ra giữa Canvas (25000, 25000)
      node.position += const Offset(25000, 25000);

      if (node.dad != null) {
        edges.add(EdgeModel(id: '${node.id}-${node.dad!.id}', fromNodeId: node.id, toNodeId: node.dad!.id, isSelected: false, type: 'parent'));
      }
      if (node.mom != null) {
        edges.add(EdgeModel(id: '${node.id}-${node.mom!.id}', fromNodeId: node.id, toNodeId: node.mom!.id, isSelected: false, type: 'parent'));
      }
    }
  }

  void _showContextMenu(Offset globalPosition, Offset localPosition) {
    // Lấy theme hiện tại từ context (đã được Provider cấp ở App)
    final diagramTheme = Theme.of(context).extension<DiagramTheme>();
    
    showMenu(
      context: context,
      color: diagramTheme?.menuBackgroundColor ?? Theme.of(context).colorScheme.surface,
      position: RelativeRect.fromLTRB(
        globalPosition.dx,
        globalPosition.dy,
        globalPosition.dx,
        globalPosition.dy,
      ),
      items: <PopupMenuEntry<dynamic>>[
        PopupMenuItem(
          value: 'add',
          child: Text(context.strings.addNode),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value:'ask_ai',
          child: Text(context.strings.askAi),
        ),
        PopupMenuItem(
          value: 'switch_theme',
          child: Text(context.strings.switchToLight),
        ),
      ],
    ).then((value) {
        switch (value) {
          case 'add':
            _showNodeDialog(position: localPosition);
            break;
          case 'ask_ai':
            // Ví dụ: Chuyển sang Light Theme thông qua Provider
            ref.read(appThemeProvider.notifier).setLight();
            break;
          case 'switch_theme':
            // Ví dụ: Chuyển sang Dark Theme thông qua Provider
            ref.read(appThemeProvider.notifier).setDark();
            break;
        }
    });
  }

  void _showNodeContextMenu(NodeModel node, Offset globalPosition, Offset localPosition) {
    final diagramTheme = Theme.of(context).extension<DiagramTheme>();

    showMenu(
      context: context,
      color: diagramTheme?.menuBackgroundColor ?? Theme.of(context).colorScheme.surface,
      position: RelativeRect.fromLTRB(
        globalPosition.dx,
        globalPosition.dy,
        globalPosition.dx,
        globalPosition.dy,
      ),
      items: <PopupMenuEntry<dynamic>>[
        PopupMenuItem(
          value: 'edit',
          child: Text(context.strings.editNode), // Cần chạy flutter gen-l10n
        ),
        PopupMenuItem(
          value: 'ask_ai_node',
          child: Text("${context.strings.askAi} (${node.firstName})"),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: 'delete',
          child: Text(context.strings.deleteNode, style: const TextStyle(color: Colors.red)),
        ),
      ],
    ).then((value) {
      switch (value) {
        case 'edit':
          _showNodeDialog(node: node);
          break;
        case 'delete':
          setState(() {
            _nodes!.removeWhere((n) => n.id == node.id);
            _calculateEdges(); // Tính toán lại đường nối
          });
          break;
        case 'ask_ai_node':
          setState(() => _isChatOpen = true);
          break;
      }
    });
  }

  void _showNodeDialog({NodeModel? node, Offset? position}) {
    final isEditing = node != null;
    final firstNameController = TextEditingController(text: node?.firstName ?? '');
    final lastNameController = TextEditingController(text: node?.lastName ?? '');

    showDialog(
      context: context,
      barrierColor: Theme.of(context).colorScheme.shadow.withOpacity(0.2), // Màu nền mờ nhẹ theo theme
      builder: (context) {
        // BackdropFilter tạo hiệu ứng blur cho tất cả widget nằm phía sau nó
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: AlertDialog(
              backgroundColor: Theme.of(context).colorScheme.surface,
              title: Text(isEditing ? context.strings.editNode : context.strings.addMemberTitle),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: firstNameController,
                    decoration: InputDecoration(labelText: context.strings.firstNameLabel),
                  ),
                  TextField(
                    controller: lastNameController,
                    decoration: InputDecoration(labelText: context.strings.lastNameLabel),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(context.strings.cancel),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (firstNameController.text.isNotEmpty && lastNameController.text.isNotEmpty) {
                      setState(() {
                        if (isEditing) {
                          // Logic sửa
                          final index = _nodes!.indexWhere((n) => n.id == node.id);
                          if (index != -1) {
                            // Tạo bản sao mới để trigger update (immutable style)
                            // Lưu ý: NodeModel hiện tại fields là final, nên cần copyWith hoặc tạo mới
                            // Ở đây tạo mới giữ nguyên ID và Position
                            _nodes![index] = NodeModel(
                              id: node.id,
                              position: node.position,
                              firstName: firstNameController.text,
                              lastName: lastNameController.text,
                              alive: node.alive,
                              image: node.image,
                              dad: node.dad,
                              mom: node.mom,
                              isExpanded: node.isExpanded,
                              isSelected: node.isSelected,
                            );
                          }
                        } else {
                          // Logic thêm mới
                          final newId = DateTime.now().millisecondsSinceEpoch;
                          _nodes!.add(NodeModel(
                            id: newId,
                            position: position!,
                            firstName: firstNameController.text,
                            lastName: lastNameController.text,
                            alive: true,
                            image: 'assets/images/default.png',
                          ));
                        }
                      });
                      Navigator.pop(context);
                    }
                  },
                  child: Text(isEditing ? "Lưu" : context.strings.add),
                ),
              ],
            ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: _nodes == null
            ? (_errorMessage != null
                ? Center(child: Text("${context.strings.errorLoading}$_errorMessage"))
                : const Center(child: CircularProgressIndicator()))
            : LayoutBuilder(
                builder: (context, constraints) {
                  // Tự động scroll đến giữa canvas khi mới vào
                  if (!_isCentered) {
                    _isCentered = true;
                    final x = -25000.0 + constraints.maxWidth / 2;
                    final y = -25000.0 + constraints.maxHeight / 2;
                    _transformationController.value = Matrix4.identity()..translate(x, y);
                  }
                  
                  // Sử dụng Widget DiagramCanvas đã tách
                  return Stack(
                    children: [
                      DiagramCanvas(
                        nodes: _nodes!,
                        edges: edges,
                        dashAnimation: _dashAnimationController, // Truyền animation xuống
                        transformationController: _transformationController,
                        onBackgroundTap: _showContextMenu,
                        onNodeContextMenu: _showNodeContextMenu, // Truyền hàm xử lý menu node
                        onNodeDrag: (node, delta) {
                          setState(() => node.position += delta);
                        },
                        onNodeToggleExpand: (node) {
                          setState(() => node.isExpanded = !node.isExpanded);
                        },
                      ),
                      DiagramToolbar(
                        onAddNode: () => _showNodeDialog(position: const Offset(25000, 25000)),
                      ),
                      
                      // Nút mở Chat (Góc trên phải)
                      Positioned(
                        top: 16,
                        right: 16,
                        child: FloatingActionButton.small(
                          heroTag: 'chat_toggle',
                          onPressed: () => setState(() => _isChatOpen = !_isChatOpen),
                          child: Icon(_isChatOpen ? Icons.close : Icons.chat_bubble_outline),
                        ),
                      ),

                      // Chat Pane (Trượt từ phải sang)
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        top: 0,
                        bottom: 0,
                        right: _isChatOpen ? 0 : -350, // Ẩn bằng cách đẩy sang phải âm chiều rộng
                        width: 350,
                        child: ChatPane(
                          onClose: () => setState(() => _isChatOpen = false),
                        ),
                      ),
                    ],
                  );
                },
              ),
    );
  }
}
