import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:what_if/core/constants/const.dart';

class ReplicateAIService {
  // Add your Replicate API key here from https://replicate.com/account/api-tokens
  static const String _apiKey = replicateApiToken;
  static const String _baseUrl = baseurl;

  final Dio _dio = Dio(
    BaseOptions(
      validateStatus: (status) => status! < 500,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  Future<String?> generateImageFromPrompt({
    required String imagePath,
    required String prompt,
    double strength = 0.8,
  }) async {
    try {
      log('🚀 Starting AI generation...');

      // Read and convert image to base64
      final imageFile = File(imagePath);
      if (!await imageFile.exists()) {
        log('❌ Image file does not exist');
        return null;
      }

      final imageBytes = await imageFile.readAsBytes();
      log('📷 Image size: ${imageBytes.length} bytes');

      // Limit image size to prevent base64 being too large
      if (imageBytes.length > 5 * 1024 * 1024) {
        // 5MB limit
        log('⚠️ Image is too large, may cause issues');
      }

      final base64Image = base64Encode(imageBytes);
      final imageDataUri = 'data:image/jpeg;base64,$base64Image';

      log('✅ Image converted to base64');

      // Create prediction
      final predictionId = await _createPrediction(
        imageDataUri: imageDataUri,
        prompt: prompt,
        strength: strength,
      );

      if (predictionId == null) {
        log('❌ Failed to create prediction');
        return null;
      }

      log('✅ Prediction created: $predictionId');

      // Poll for result
      final resultUrl = await _pollForResult(predictionId);

      if (resultUrl == null) {
        log('❌ Failed to get result');
        return null;
      }

      log('✅ Generation complete!');
      return resultUrl;
    } catch (e, stackTrace) {
      log('❌ AI Service Error: $e');
      log('Stack trace: $stackTrace');
      return null;
    }
  }

  Future<String?> _createPrediction({
    required String imageDataUri,
    required String prompt,
    required double strength,
  }) async {
    try {
      log('📤 Creating prediction...');

      // Using stable-diffusion-xl with img2img
      // This is a reliable, well-tested model
      final requestBody = {
        'version':
            '39ed52f2a78e934b3ba6e2a89f5b1c712de7dfea535525255b1aa35c5565e08b',
        'input': {
          'image': imageDataUri,
          'prompt': prompt,
          'strength': strength,
          'num_inference_steps': 20, // Reduced for faster generation
          'guidance_scale': 7.5,
        },
      };

      final response = await _dio.post(
        '$_baseUrl/predictions',
        options: Options(
          headers: {
            'Authorization': 'Bearer $_apiKey',
            'Content-Type': 'application/json',
          },
        ),
        data: jsonEncode(requestBody),
      );

      if (response.statusCode == 201) {
        final id = response.data['id'];
        log('✅ Got prediction ID: $id');
        return id as String;
      } else {
        log('❌ Bad response: ${response.statusCode}');
        log('Response: ${response.data}');

        // Check for specific errors
        if (response.data != null && response.data['detail'] != null) {
          log('Error detail: ${response.data['detail']}');
        }

        return null;
      }
    } on DioException catch (e) {
      log('❌ DioException: ${e.type}');
      log('Status: ${e.response?.statusCode}');

      if (e.response?.data != null) {
        log('Error response: ${e.response?.data}');

        // Parse error message
        final errorData = e.response?.data;
        if (errorData is Map && errorData['detail'] != null) {
          log('API Error: ${errorData['detail']}');
        }
      }

      return null;
    } catch (e) {
      log('❌ Unexpected error in _createPrediction: $e');
      return null;
    }
  }

  Future<String?> _pollForResult(String predictionId) async {
    try {
      int attempts = 0;
      const maxAttempts = 90; // 3 minutes max (90 * 2 seconds)

      log('⏳ Waiting for result...');

      while (attempts < maxAttempts) {
        await Future.delayed(const Duration(seconds: 2));

        final response = await _dio.get(
          '$_baseUrl/predictions/$predictionId',
          options: Options(
            headers: {
              'Authorization': 'Bearer $_apiKey',
            },
          ),
        );

        if (response.statusCode != 200) {
          log('❌ Polling failed with status: ${response.statusCode}');
          return null;
        }

        final data = response.data;
        final status = data['status'];

        if (attempts % 5 == 0) {
          // Log every 10 seconds
          log('⏳ Status: $status (${attempts * 2}s elapsed)');
        }

        if (status == 'succeeded') {
          log('✅ Generation succeeded!');
          final output = data['output'];

          if (output is List && output.isNotEmpty) {
            return output[0] as String;
          } else if (output is String) {
            return output;
          }

          log('❌ Unexpected output format: $output');
          return null;
        } else if (status == 'failed') {
          log('❌ Generation failed');
          if (data['error'] != null) {
            log('Error: ${data['error']}');
          }
          return null;
        } else if (status == 'canceled') {
          log('❌ Generation was canceled');
          return null;
        }

        // Still processing...
        attempts++;
      }

      log('❌ Timeout after ${maxAttempts * 2} seconds');
      return null;
    } on DioException catch (e) {
      log('❌ Polling error: ${e.type}');
      log('Status: ${e.response?.statusCode}');
      return null;
    } catch (e) {
      log('❌ Unexpected polling error: $e');
      return null;
    }
  }

  Future<String?> downloadGeneratedImage(String imageUrl) async {
    try {
      log('⬇️ Downloading generated image from: $imageUrl');

      final response = await _dio.get(
        imageUrl,
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: const Duration(seconds: 60),
        ),
      );

      if (response.statusCode != 200) {
        log('❌ Download failed: ${response.statusCode}');
        return null;
      }

      final tempDir = await Directory.systemTemp.createTemp('whatif_');
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final filePath = '${tempDir.path}/generated_$timestamp.png';

      final file = File(filePath);
      await file.writeAsBytes(response.data);

      log('✅ Saved to: $filePath');
      return filePath;
    } on DioException catch (e) {
      log('❌ Download error: ${e.type}');
      return null;
    } catch (e) {
      log('❌ Unexpected download error: $e');
      return null;
    }
  }
}
