import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/theme/app_theme.dart';

class CreateScreen extends StatelessWidget {
  const CreateScreen({super.key});

  Future<void> _handleMediaSelection(BuildContext context, String type) async {
    final ImagePicker picker = ImagePicker();
    try {
      HapticFeedback.mediumImpact();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Starting your $type creation...'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.grey[900],
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error selecting media')),
        );
      }
    }
  }

  void _handleBoardCreation(BuildContext context) {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Board creation functionality coming soon!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Pinterest dark mode feel
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Start creating now',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 48),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCreateOption(
                  context, 
                  Icons.push_pin_rounded, 
                  'Pin', 
                  () => _handleMediaSelection(context, 'Pin'),
                ),
                _buildCreateOption(
                  context, 
                  Icons.collections_rounded, 
                  'Board', 
                  () => _handleBoardCreation(context),
                ),
                _buildCreateOption(
                  context, 
                  Icons.edit_note_rounded, 
                  'Idea Pin', 
                  () => _handleMediaSelection(context, 'Idea Pin'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreateOption(BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFF262626),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 32, color: Colors.white),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
