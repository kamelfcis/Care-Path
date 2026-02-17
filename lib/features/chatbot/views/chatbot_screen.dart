import 'dart:io';
import 'dart:ui';

import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/localization/app_translations.dart';
import 'package:detect_ovarian_cancer/core/network/gemini/gemini_service.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/subscription/services/subscription_service.dart';
import 'package:detect_ovarian_cancer/features/subscription/views/widgets/upgrade_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final File? imageFile;

  ChatMessage({
    required this.text,
    required this.isUser,
    this.imageFile,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen>
    with TickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final GeminiService _geminiService = getIt<GeminiService>();
  final ImagePicker _imagePicker = ImagePicker();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;
  File? _pendingImage;

  List<String> get _quickQuestions {
    if (AppTranslations.isArabic) {
      return [
        'ما هي العلامات المبكرة لسرطان المبيض؟',
        'كيف يتم تشخيص سرطان الثدي؟',
        'ما هي خيارات علاج سرطان المبيض؟',
        'عوامل الخطر لسرطان الثدي؟',
      ];
    }
    return [
      'What are early signs of ovarian cancer?',
      'How is breast cancer diagnosed?',
      'What are treatment options for ovarian cancer?',
      'Risk factors for breast cancer?',
    ];
  }

  @override
  void initState() {
    super.initState();
    _messages.add(ChatMessage(
      text: AppTranslations.tr('chatbot_welcome'),
      isUser: false,
    ));
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? picked = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      if (picked != null) {
        setState(() {
          _pendingImage = File(picked.path);
        });
      }
    } catch (e) {
      // Silently handle image pick error
    }
  }

  void _showImageSourcePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF0F2557),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.15)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              context.tr('chatbot_upload_image'),
              style: AppTextStyles.title18WhiteBold,
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.cyan.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.photo_library_rounded,
                    color: Colors.cyan.shade200),
              ),
              title: Text(context.tr('gallery'),
                  style: const TextStyle(color: Colors.white)),
              subtitle: Text(context.tr('chatbot_pick_from_gallery'),
                  style: TextStyle(color: Colors.white.withOpacity(0.5))),
              onTap: () {
                Navigator.pop(ctx);
                _pickImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.camera_alt_rounded,
                    color: Colors.blue.shade200),
              ),
              title: Text(context.tr('camera'),
                  style: const TextStyle(color: Colors.white)),
              subtitle: Text(context.tr('chatbot_take_photo'),
                  style: TextStyle(color: Colors.white.withOpacity(0.5))),
              onTap: () {
                Navigator.pop(ctx);
                _pickImage(ImageSource.camera);
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Future<void> _sendMessage(String text) async {
    if (text.trim().isEmpty && _pendingImage == null) return;

    // Check chat usage limit
    final subscriptionService = getIt<SubscriptionService>();
    final doctorId =
        getIt<SupabaseClient>().auth.currentUser?.id ?? '';
    final canChat =
        await subscriptionService.canSendChatMessage(doctorId);
    if (!canChat && mounted) {
      final sub =
          await subscriptionService.getActiveSubscription(doctorId);
      showUpgradeDialog(
        context: context,
        featureName: 'chat prompt',
        dailyLimit: sub?.dailyChatLimit ?? 5,
        currentPlan: sub?.plan ?? 'free',
      );
      return;
    }

    final imageToSend = _pendingImage;
    final messageText = text.trim().isNotEmpty
        ? text.trim()
        : context.tr('chatbot_analyze_image');

    setState(() {
      _messages.add(ChatMessage(
        text: messageText,
        isUser: true,
        imageFile: imageToSend,
      ));
      _isTyping = true;
      _pendingImage = null;
    });
    _messageController.clear();
    _scrollToBottom();

    String response;
    if (imageToSend != null) {
      response = await _geminiService.sendMessageWithImage(
        imageFile: imageToSend,
        message: messageText,
      );
    } else {
      response = await _geminiService.sendMessage(messageText);
    }

    // Record chat usage
    await subscriptionService.recordUsage(
      doctorId: doctorId,
      usageType: 'chat',
    );

    if (mounted) {
      setState(() {
        _messages.add(ChatMessage(text: response, isUser: false));
        _isTyping = false;
      });
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 100,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final bottomSafeArea = MediaQuery.of(context).padding.bottom;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final isKeyboardOpen = keyboardHeight > 0;

    return Container(
      height: screenHeight * 0.85,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border.all(
          color: Colors.white.withOpacity(0.15),
          width: 1.5,
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF0F2557).withOpacity(0.97),
                  const Color(0xFF0A1A3E).withOpacity(0.98),
                  const Color(0xFF081230).withOpacity(0.99),
                ],
              ),
            ),
            child: Column(
              children: [
                // Handle bar
                _buildHandle(),

                // Header
                _buildHeader(screenWidth),

                // Messages
                Expanded(
                  child: _messages.length == 1
                      ? _buildWelcomeView(screenWidth)
                      : _buildMessageList(),
                ),

                // Typing indicator
                if (_isTyping) _buildTypingIndicator(),

                // Quick questions (only show when few messages and keyboard closed)
                if (_messages.length <= 2 && !_isTyping && !isKeyboardOpen)
                  _buildQuickQuestions(screenWidth),

                // Pending image preview
                if (_pendingImage != null) _buildPendingImagePreview(),

                // Input field
                _buildInputField(screenWidth, bottomSafeArea, isKeyboardOpen),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHandle() {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildHeader(double screenWidth) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.05,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withOpacity(0.08),
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Colors.cyan.withOpacity(0.3),
                  Colors.blue.withOpacity(0.15),
                ],
              ),
              border: Border.all(
                color: Colors.cyan.withOpacity(0.4),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.cyan.withOpacity(0.15),
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Icon(
              Icons.smart_toy_rounded,
              color: Colors.cyan.shade200,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr('chatbot_title'),
                  style: AppTextStyles.title18WhiteBold,
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.green.shade400,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.4),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      context.tr('online'),
                      style: AppTextStyles.title12White70.copyWith(
                        color: Colors.green.shade300,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Reset chat button
          GestureDetector(
            onTap: () {
              _geminiService.resetChat();
              setState(() {
                _messages.clear();
                _pendingImage = null;
                _messages.add(ChatMessage(
                  text: context.tr('chat_reset'),
                  isUser: false,
                ));
              });
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.white.withOpacity(0.12),
                ),
              ),
              child: Icon(
                Icons.refresh_rounded,
                color: Colors.white.withOpacity(0.6),
                size: 20,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).moveY(begin: -10, end: 0);
  }

  Widget _buildWelcomeView(double screenWidth) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.05,
        vertical: 20,
      ),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Colors.cyan.withOpacity(0.2),
                  Colors.blue.withOpacity(0.08),
                ],
              ),
              border: Border.all(
                color: Colors.cyan.withOpacity(0.3),
              ),
            ),
            child: Icon(
              Icons.psychology_rounded,
              color: Colors.cyan.shade200,
              size: 48,
            ),
          )
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .scaleXY(begin: 1.0, end: 1.05, duration: 2000.ms),
          const SizedBox(height: 20),
          Text(
            context.tr('ai_powered_detection'),
            style: AppTextStyles.title20WhiteBold,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            context.tr('chatbot_subtitle'),
            style: AppTextStyles.title14White70,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms, delay: 200.ms);
  }

  Widget _buildMessageList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        return _MessageBubble(
          message: message,
          showAvatar: !message.isUser &&
              (index == 0 || _messages[index - 1].isUser),
        )
            .animate()
            .fadeIn(duration: 300.ms)
            .moveX(
              begin: message.isUser ? 20 : -20,
              end: 0,
              duration: 300.ms,
              curve: Curves.easeOut,
            );
      },
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.cyan.withOpacity(0.15),
            ),
            child: Icon(
              Icons.smart_toy_rounded,
              color: Colors.cyan.shade200,
              size: 16,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: Colors.white.withOpacity(0.08),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                3,
                (i) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.cyan.shade200,
                  ),
                )
                    .animate(
                      onPlay: (c) => c.repeat(),
                    )
                    .scaleXY(
                      begin: 0.5,
                      end: 1.0,
                      duration: 600.ms,
                      delay: Duration(milliseconds: i * 200),
                      curve: Curves.easeInOut,
                    )
                    .then()
                    .scaleXY(
                      begin: 1.0,
                      end: 0.5,
                      duration: 600.ms,
                    ),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms);
  }

  Widget _buildQuickQuestions(double screenWidth) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
        child: Row(
          children: _quickQuestions.map((q) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => _sendMessage(q),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.cyan.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.cyan.withOpacity(0.25),
                    ),
                  ),
                  child: Text(
                    q,
                    style: TextStyle(
                      color: Colors.cyan.shade200,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    ).animate().fadeIn(duration: 400.ms, delay: 400.ms);
  }

  Widget _buildPendingImagePreview() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  _pendingImage!,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: -2,
                right: -2,
                child: GestureDetector(
                  onTap: () => setState(() => _pendingImage = null),
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: Colors.red.shade400,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.close, color: Colors.white, size: 14),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.tr('chatbot_image_ready'),
              style: TextStyle(
                color: Colors.cyan.shade200,
                fontSize: 13,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 200.ms).moveY(begin: 10, end: 0);
  }

  Widget _buildInputField(
      double screenWidth, double bottomSafeArea, bool isKeyboardOpen) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        screenWidth * 0.04,
        10,
        screenWidth * 0.04,
        isKeyboardOpen ? 10 : bottomSafeArea + 14,
      ),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(0.08),
          ),
        ),
      ),
      child: Row(
        children: [
          // Image attach button
          GestureDetector(
            onTap: _showImageSourcePicker,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _pendingImage != null
                    ? Colors.cyan.withOpacity(0.2)
                    : Colors.white.withOpacity(0.06),
                shape: BoxShape.circle,
                border: Border.all(
                  color: _pendingImage != null
                      ? Colors.cyan.withOpacity(0.4)
                      : Colors.white.withOpacity(0.12),
                ),
              ),
              child: Icon(
                Icons.image_rounded,
                color: _pendingImage != null
                    ? Colors.cyan.shade200
                    : Colors.white.withOpacity(0.5),
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withOpacity(0.12),
                ),
              ),
              child: TextField(
                controller: _messageController,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                maxLines: 3,
                minLines: 1,
                textDirection: AppTranslations.isArabic
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                decoration: InputDecoration(
                  hintText: context.tr('ask_about_cancer'),
                  hintStyle: TextStyle(
                    color: Colors.white.withOpacity(0.35),
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                ),
                onSubmitted: _sendMessage,
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => _sendMessage(_messageController.text),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.cyan.shade400,
                    Colors.blue.shade600,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyan.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool showAvatar;

  const _MessageBubble({
    required this.message,
    this.showAvatar = false,
  });

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;

    return Padding(
      padding: EdgeInsets.only(
        bottom: 12,
        left: isUser ? 40 : 0,
        right: isUser ? 0 : 40,
      ),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser && showAvatar) ...[
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.cyan.withOpacity(0.15),
                border: Border.all(
                  color: Colors.cyan.withOpacity(0.25),
                ),
              ),
              child: Icon(
                Icons.smart_toy_rounded,
                color: Colors.cyan.shade200,
                size: 16,
              ),
            ),
            const SizedBox(width: 8),
          ] else if (!isUser) ...[
            const SizedBox(width: 34),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: isUser
                    ? Colors.cyan.withOpacity(0.15)
                    : Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isUser ? 18 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 18),
                ),
                border: Border.all(
                  color: isUser
                      ? Colors.cyan.withOpacity(0.25)
                      : Colors.white.withOpacity(0.08),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Show image if present
                  if (message.imageFile != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        message.imageFile!,
                        width: double.infinity,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  SelectableText(
                    message.text,
                    style: TextStyle(
                      color:
                          isUser ? Colors.white : Colors.white.withOpacity(0.9),
                      fontSize: 14,
                      height: 1.45,
                    ),
                    textDirection: _detectTextDirection(message.text),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Auto-detect text direction based on first character
  TextDirection _detectTextDirection(String text) {
    if (text.isEmpty) return TextDirection.ltr;
    final firstChar = text.trimLeft();
    if (firstChar.isEmpty) return TextDirection.ltr;
    final code = firstChar.codeUnitAt(0);
    // Arabic Unicode range
    if (code >= 0x0600 && code <= 0x06FF ||
        code >= 0xFE70 && code <= 0xFEFF ||
        code >= 0x0750 && code <= 0x077F) {
      return TextDirection.rtl;
    }
    return TextDirection.ltr;
  }
}
