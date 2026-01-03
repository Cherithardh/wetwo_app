import 'dart:io';
import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/Design%20System/typography.dart';

class ImageCropperPreview extends StatefulWidget {
  final File photo;

  const ImageCropperPreview({super.key, required this.photo});

  @override
  State<ImageCropperPreview> createState() => _ImageCropperPreviewState();
}

class _ImageCropperPreviewState extends State<ImageCropperPreview> {
  late File _currentPhoto;

  @override
  void initState() {
    super.initState();
    _currentPhoto = widget.photo;
  }

  // Handle Cancel - go back to User Data Screen
  void _handleCancel() {
    Navigator.pop(context); // Returns null, overlay handles this
  }

  // Handle Choose - return the current photo
  void _handleChoose() {
    Navigator.pop(context, _currentPhoto);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 20),
              child: Text(
                'Move and scale',
                style: AppTypography.paragraph.copyWith(
                  color: AppColors.cloudWhite,
                ),
              ),
            ),

            // MIDDLE: Image area (takes remaining space)
            Expanded(
              child: Center(
                child: Image.file(_currentPhoto, fit: BoxFit.contain),
              ),
            ),

            // BOTTOM: Cancel and Choose buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: _handleCancel,
                    child: Text(
                      'Cancel',
                      style: AppTypography.label1.copyWith(
                        color: AppColors.cloudWhite,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _handleChoose,
                    child: Text(
                      'Choose',
                      style: AppTypography.label1.copyWith(
                        color: AppColors.cloudWhite,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
