import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  static String get _apiKey => dotenv.env['GEMINI_API_KEY'] ?? '';
  static const String _baseUrl =
      'https://generativelanguage.googleapis.com/v1beta';
  static const String _model = 'gemini-2.0-flash';

  final Dio _dio;

  /// Chat history for multi-turn conversations
  final List<Map<String, dynamic>> _chatHistory = [];

  static const String _systemPrompt =
      'You are Care Path AI, a specialized medical AI assistant focused on '
      'ovarian cancer and breast cancer. You help healthcare professionals '
      'by answering questions about these cancers, including symptoms, '
      'diagnosis, treatment options, staging, and latest research. '
      'Always remind users that your information is for educational purposes '
      'and should not replace professional medical judgment. '
      'Keep answers concise, accurate, and professional. '
      'IMPORTANT: You are bilingual. If the user writes in Arabic, respond fully in Arabic. '
      'If the user writes in English, respond in English. '
      'If the user sends an image, analyze it in the context of ovarian or breast cancer '
      'and respond in the same language the user used.';

  GeminiService() : _dio = Dio() {
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 60);
  }

  void resetChat() {
    _chatHistory.clear();
  }

  /// Send a text message to the chatbot
  Future<String> sendMessage(String message) async {
    try {
      // Add user message to history
      _chatHistory.add({
        'role': 'user',
        'parts': [
          {'text': message}
        ],
      });

      final url = '$_baseUrl/models/$_model:generateContent?key=$_apiKey';

      final body = {
        'contents': _chatHistory,
        'systemInstruction': {
          'parts': [
            {'text': _systemPrompt}
          ],
        },
        'generationConfig': {
          'temperature': 0.7,
          'topK': 40,
          'topP': 0.95,
          'maxOutputTokens': 1024,
        },
      };

      final response = await _dio.post(
        url,
        data: body,
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final text = data['candidates']?[0]?['content']?['parts']?[0]
                ?['text'] ??
            'Sorry, I could not generate a response.';

        // Add model response to history
        _chatHistory.add({
          'role': 'model',
          'parts': [
            {'text': text}
          ],
        });

        return text;
      } else {
        log('Gemini API error: ${response.statusCode} - ${response.data}');
        return 'Error: API returned status ${response.statusCode}. Please try again.';
      }
    } on DioException catch (e) {
      log('Gemini DioException: ${e.message}');
      log('Response data: ${e.response?.data}');

      final errorMsg = e.response?.data?['error']?['message'] ??
          e.message ??
          'Unknown error';
      return 'Error: $errorMsg';
    } catch (e) {
      log('Gemini unexpected error: $e');
      return 'Error: $e';
    }
  }

  /// Send a message with an image attachment to the chatbot
  Future<String> sendMessageWithImage({
    required File imageFile,
    String? message,
  }) async {
    try {
      final Uint8List imageBytes = await imageFile.readAsBytes();
      final String base64Image = base64Encode(imageBytes);
      final String mimeType = _getMimeType(imageFile.path);

      final textMessage = message?.isNotEmpty == true
          ? message!
          : 'Please analyze this medical image in the context of ovarian or breast cancer.';

      // Add user message with image to history (text only for history tracking)
      _chatHistory.add({
        'role': 'user',
        'parts': [
          {'text': textMessage},
          {
            'inlineData': {
              'mimeType': mimeType,
              'data': base64Image,
            }
          },
        ],
      });

      final url = '$_baseUrl/models/$_model:generateContent?key=$_apiKey';

      final body = {
        'contents': _chatHistory,
        'systemInstruction': {
          'parts': [
            {'text': _systemPrompt}
          ],
        },
        'generationConfig': {
          'temperature': 0.5,
          'topK': 40,
          'topP': 0.95,
          'maxOutputTokens': 2048,
        },
      };

      final response = await _dio.post(
        url,
        data: body,
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final text = data['candidates']?[0]?['content']?['parts']?[0]
                ?['text'] ??
            'Sorry, I could not analyze the image.';

        // Add model response to history
        _chatHistory.add({
          'role': 'model',
          'parts': [
            {'text': text}
          ],
        });

        return text;
      } else {
        log('Gemini Image Chat error: ${response.statusCode} - ${response.data}');
        return 'Error: API returned status ${response.statusCode}. Please try again.';
      }
    } on DioException catch (e) {
      log('Gemini Image DioException: ${e.message}');
      log('Response data: ${e.response?.data}');

      final errorMsg = e.response?.data?['error']?['message'] ??
          e.message ??
          'Unknown error';
      return 'Error: $errorMsg';
    } catch (e) {
      log('Gemini Image unexpected error: $e');
      return 'Error: $e';
    }
  }

  /// Analyze a medical scan image (for scan screen)
  Future<Map<String, String>> analyzeScanImage({
    required File imageFile,
    required String scanType,
  }) async {
    try {
      final Uint8List imageBytes = await imageFile.readAsBytes();
      final String base64Image = base64Encode(imageBytes);
      final String mimeType = _getMimeType(imageFile.path);

      final prompt =
          '''You are a medical imaging AI specialist. Analyze this $scanType scan image.

Provide your analysis in EXACTLY this format (do not change the labels):

PREDICTED_LABEL: [Provide a clear diagnostic classification/label, e.g., "Benign", "Malignant", "Normal", "Suspicious", or a specific condition name]

PREDICTED_DESCRIPTION: [Provide a detailed medical analysis including:
- What you observe in the image
- Key findings and abnormalities if any
- Confidence level of the assessment
- Recommended next steps
Keep it professional and thorough but under 200 words]

Remember: This is an AI-assisted analysis for healthcare professionals. It should not replace histopathological confirmation or clinical judgment.''';

      final url = '$_baseUrl/models/$_model:generateContent?key=$_apiKey';

      final body = {
        'contents': [
          {
            'parts': [
              {'text': prompt},
              {
                'inlineData': {
                  'mimeType': mimeType,
                  'data': base64Image,
                }
              },
            ],
          }
        ],
        'generationConfig': {
          'temperature': 0.3,
          'topK': 32,
          'topP': 0.95,
          'maxOutputTokens': 2048,
        },
      };

      final response = await _dio.post(
        url,
        data: body,
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final text = data['candidates']?[0]?['content']?['parts']?[0]
                ?['text'] ??
            '';
        return _parseAnalysisResponse(text);
      } else {
        log('Gemini Vision API error: ${response.statusCode} - ${response.data}');
        return {
          'predicted_label': 'Analysis Failed',
          'predicted_description':
              'API returned status ${response.statusCode}. Please try again.',
        };
      }
    } on DioException catch (e) {
      log('Gemini Vision DioException: ${e.message}');
      log('Response data: ${e.response?.data}');

      final errorMsg = e.response?.data?['error']?['message'] ??
          e.message ??
          'Unknown error';
      return {
        'predicted_label': 'Analysis Failed',
        'predicted_description': 'Error: $errorMsg',
      };
    } catch (e) {
      log('Gemini Vision unexpected error: $e');
      return {
        'predicted_label': 'Analysis Failed',
        'predicted_description':
            'Unable to analyze the image. Error: $e. Please try again or consult with a medical professional.',
      };
    }
  }

  Map<String, String> _parseAnalysisResponse(String text) {
    String label = 'Inconclusive';
    String description = text;

    final labelMatch = RegExp(
      r'PREDICTED_LABEL:\s*(.+?)(?:\n|$)',
      caseSensitive: false,
    ).firstMatch(text);

    final descMatch = RegExp(
      r'PREDICTED_DESCRIPTION:\s*([\s\S]+?)$',
      caseSensitive: false,
    ).firstMatch(text);

    if (labelMatch != null) {
      label = labelMatch.group(1)?.trim() ?? 'Inconclusive';
    }
    if (descMatch != null) {
      description = descMatch.group(1)?.trim() ?? text;
    }

    return {
      'predicted_label': label,
      'predicted_description': description,
    };
  }

  String _getMimeType(String path) {
    final ext = path.split('.').last.toLowerCase();
    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'webp':
        return 'image/webp';
      default:
        return 'image/jpeg';
    }
  }
}
