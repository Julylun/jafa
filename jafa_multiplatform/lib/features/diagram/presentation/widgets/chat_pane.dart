import 'package:flutter/material.dart';
import '../theme/diagram_theme.dart';
import '../resources/diagram_strings.dart';

class ChatPane extends StatelessWidget {
  final VoidCallback onClose;

  const ChatPane({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final diagramTheme = theme.extension<DiagramTheme>();
    final backgroundColor =
        diagramTheme?.menuBackgroundColor ?? theme.colorScheme.surface;
    final textColor = theme.textTheme.bodyMedium?.color;

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 8, 10),
      decoration: BoxDecoration(
        color: Color.fromARGB(0, 255, 255, 255), // Màu nền trong suốt
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: theme.shadowColor.withOpacity(0.15),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(
                0,
                246,
                247,
                255,
              ).withOpacity(0.95), // Màu nền chính với độ mờ
              Color.fromARGB(
                0,
                246,
                255,
                247,
              ).withOpacity(0.95), // Màu nền chính với độ mờ
              Color.fromARGB(
                0,
                255,
                242,
                242,
              ).withOpacity(0.95), // Màu nền chính với độ mờ
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //Logo + Title
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 16,
                        backgroundImage: AssetImage(
                          'assets/images/ai_logo.png',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'MIE MIE AI', // Tái sử dụng string "Ask AI" hoặc tạo mới "Chat"
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: onClose,
                    tooltip: context.strings.cancel,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Divider(
                height: 0.5,
                thickness: 0.5,
                color: Color.fromARGB(255, 210, 210, 210),
              ),
            ),
            // Message List (Placeholder)
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: 3,
                itemBuilder: (context, index) {
                  final isUser = index % 2 == 0;
                  return Align(
                    alignment: isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isUser
                            ? theme.colorScheme.primary
                            : theme.colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        isUser
                            ? "Hello AI, help me check this node."
                            : "Sure! I'm analyzing the family tree...",
                        style: TextStyle(
                          color: isUser
                              ? theme.colorScheme.onPrimary
                              : textColor,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Input Area
            Container(
              padding: const EdgeInsets.fromLTRB(8,4,8,4),
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: theme.shadowColor.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Theme(
                      data: theme.copyWith(
                        inputDecorationTheme: const InputDecorationTheme(
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                        ),
                        textTheme: theme.textTheme.copyWith(
                          bodyLarge: TextStyle(fontSize: 12, color: textColor),
                        ),
                      ),
                      child: TextFormField(
                        minLines: 1,
                        maxLines: 3,
                        style: TextStyle(color: textColor),
                        
                        decoration: InputDecoration(
                          hintStyle: TextStyle(
                            color: textColor?.withOpacity(0.6),
                            fontSize: 12
                          ),
                          hintText: "Type a message...",
                          isDense: false,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(icon: const Icon(Icons.send), onPressed: () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
