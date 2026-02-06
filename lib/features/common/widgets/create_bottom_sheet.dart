import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../create/ui/gallery_permission_screen.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/theme/app_theme.dart';

class CreateBottomSheet extends StatelessWidget {
  const CreateBottomSheet({super.key});

  Future<void> _handlePinCreation(BuildContext context) async {
    Navigator.pop(context); // Close sheet first
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const GalleryPermissionScreen()),
    );
  }

  void _handleOtherCreation(BuildContext context, String type) {
    HapticFeedback.lightImpact();
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Creating $type functionality coming soon!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2B2B) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
              const Expanded(
                child: Text(
                  'Start creating now',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 48), // Spacer to center title
            ],
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCreateOption(
                context, 
                Icons.push_pin, 
                'Pin', 
                () => _handlePinCreation(context),
              ),
              _buildCreateOption(
                context, 
                Icons.content_cut, 
                'Collage', 
                () => _handleOtherCreation(context, 'Collage'),
              ),
              _buildCreateOption(
                context, 
                Icons.grid_view, 
                'Board', 
                () => _handleOtherCreation(context, 'Board'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCreateOption(BuildContext context, IconData icon, String label, VoidCallback onTap) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF3D3D3D) : AppTheme.lightGray,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, size: 32),
          ),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
