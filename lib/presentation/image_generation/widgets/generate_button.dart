import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:what_if/core/di/providers.dart';
import 'package:what_if/core/services/gallery_service.dart';

class GenerateButton extends ConsumerStatefulWidget {
  final TextEditingController promptController;

  const GenerateButton({
    super.key,
    required this.promptController,
  });

  @override
  ConsumerState<GenerateButton> createState() => _GenerateButtonState();
}

class _GenerateButtonState extends ConsumerState<GenerateButton> {
  @override
  void initState() {
    super.initState();
    widget.promptController.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.promptController.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final imageState = ref.watch(imageUploadNotifierProvider);
    final aiState = ref.watch(aiGenerationNotifierProvider);
    final aiNotifier = ref.read(aiGenerationNotifierProvider.notifier);

    final hasImage = imageState.selectedImage != null;
    final hasPrompt = widget.promptController.text.trim().isNotEmpty;
    final canGenerate = hasImage && hasPrompt && !aiState.isGenerating;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: canGenerate
                ? () async {
                    FocusScope.of(context).unfocus();
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => const _GeneratingDialog(),
                    );

                    await aiNotifier.generateImage(
                      imagePath: imageState.selectedImage!.path,
                      prompt: widget.promptController.text.trim(),
                    );

                    if (context.mounted) {
                      Navigator.pop(context);
                      _showResultDialog(context, ref);
                    }
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  canGenerate ? const Color(0xFF667eea) : Colors.grey[200],
              disabledBackgroundColor: Colors.grey[200],
              elevation: canGenerate ? 8 : 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.auto_awesome,
                  color: canGenerate ? Colors.white : Colors.grey[500],
                  size: 20,
                ),
                const SizedBox(width: 10),
                Text(
                  'Generate Magic',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: canGenerate ? Colors.white : Colors.grey[500],
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (!hasImage || !hasPrompt) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.orange.shade200,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.08),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(Icons.info_rounded, color: Colors.orange[700], size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    !hasImage
                        ? 'Upload an image to get started'
                        : 'Describe what you want to create',
                    style: TextStyle(
                      color: Colors.orange[800],
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        if (aiState.errorMessage != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.red.shade200,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.red.withOpacity(0.08),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.error_rounded, color: Colors.red, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    aiState.errorMessage!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  void _showResultDialog(BuildContext context, WidgetRef ref) {
    final aiState = ref.read(aiGenerationNotifierProvider);
    final galleryService = GalleryService();

    if (aiState.generatedImage == null) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.error_outline,
                  color: Colors.red,
                  size: 48,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Generation Failed',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                aiState.errorMessage ?? 'Unknown error',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 50,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Image Generated! 🎉',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  aiState.generatedImage!,
                  height: 280,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        ref
                            .read(aiGenerationNotifierProvider.notifier)
                            .clearResult();
                      },
                      icon: const Icon(Icons.close),
                      label: const Text('Close'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) => const Center(
                            child: Card(
                              child: Padding(
                                padding: EdgeInsets.all(20),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CircularProgressIndicator(),
                                    SizedBox(height: 16),
                                    Text('Saving to gallery...'),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );

                        final success = await galleryService.saveToGallery(
                          aiState.generatedImage!.path,
                        );

                        if (context.mounted) {
                          Navigator.pop(context);

                          if (success) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Row(
                                  children: [
                                    Icon(Icons.check_circle,
                                        color: Colors.white),
                                    SizedBox(width: 8),
                                    Text('Saved to Gallery!'),
                                  ],
                                ),
                                backgroundColor: Colors.green,
                              ),
                            );
                            Navigator.pop(context);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Row(
                                  children: [
                                    Icon(Icons.error_outline,
                                        color: Colors.white),
                                    SizedBox(width: 8),
                                    Text('Failed to save. Check permissions.'),
                                  ],
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
                      },
                      icon: const Icon(Icons.download),
                      label: const Text('Save to Gallery'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF667eea),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GeneratingDialog extends ConsumerWidget {
  const _GeneratingDialog();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aiState = ref.watch(aiGenerationNotifierProvider);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF667eea)),
              strokeWidth: 2.5,
            ),
            const SizedBox(height: 20),
            const Text(
              'Generating Your Image...',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'This may take 15-30 seconds',
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),
            if (aiState.progress > 0) ...[
              const SizedBox(height: 16),
              LinearProgressIndicator(
                value: aiState.progress,
                backgroundColor: Colors.grey[200],
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF667eea),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${(aiState.progress * 100).toInt()}%',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
