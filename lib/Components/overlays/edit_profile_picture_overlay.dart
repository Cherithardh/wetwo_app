import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/constants/app_icons.dart';
import 'package:wetwo_app/Components/feedback/toast_message.dart';
import 'package:wetwo_app/Components/overlays/image_cropper_preview.dart';

/// Edit Profile Picture Overlay
/// Self-contained component that handles camera, gallery, and delete options
/// Returns the selected/captured image via onImageSelected callback
class EditProfilePictureOverlay extends StatelessWidget {
  /// Called when user captures/selects an image, returns the File
  final Function(File) onImageSelected;

  /// Called when user wants to delete their profile picture
  final VoidCallback onDeletePhoto;

  const EditProfilePictureOverlay({
    super.key,
    required this.onImageSelected,
    required this.onDeletePhoto,
  });

  // Handle taking photo with camera
  Future<void> _handleTakePhoto(BuildContext context) async {
    // Request camera permission first
    final cameraStatus = await Permission.camera.request();

    if (!cameraStatus.isGranted) {
      // Close overlay first so toast appears on top
      Navigator.pop(context);

      if (context.mounted) {
        if (cameraStatus.isPermanentlyDenied) {
          showToastMessage(
            context,
            'Enable camera access in Settings',
            type: 'error',
          );
        } else {
          showToastMessage(context, 'Camera permission denied', type: 'error');
        }
      }
      return;
    }

    final ImagePicker picker = ImagePicker();

    try {
      final XFile? photo = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
        preferredCameraDevice: CameraDevice.front,
      );

      if (photo != null) {
        Navigator.pop(context);
        onImageSelected(File(photo.path));
      }
    } catch (e) {
      // Handle camera access denied or error
      Navigator.pop(context);
      if (context.mounted) {
        showToastMessage(context, 'Could not access camera', type: 'error');
      }
    }
  }

  // Handle choosing photo from gallery
  Future<void> _handleChoosePhoto(BuildContext context) async {
    // Request photos permission first
    final photosStatus = await Permission.photos.request();

    if (!photosStatus.isGranted) {
      // Close overlay first so toast appears on top
      Navigator.pop(context);

      if (context.mounted) {
        if (photosStatus.isPermanentlyDenied) {
          showToastMessage(
            context,
            'Enable photo access in Settings',
            type: 'error',
          );
        } else {
          showToastMessage(context, 'Photos permission denied', type: 'error');
        }
      }
      return;
    }

    final ImagePicker picker = ImagePicker();

    try {
      final XFile? photo = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 1080,
        maxHeight: 1080,
      );

      if (photo != null) {
        Navigator.pop(context); // Close the overlay

        // Navigate to cropper and wait for result
        final File? croppedPhoto = await Navigator.push<File>(
          context,
          MaterialPageRoute(
            builder: (context) => ImageCropperPreview(photo: File(photo.path)),
          ),
        );

        // If user chose a photo in cropper, return it
        if (croppedPhoto != null) {
          onImageSelected(croppedPhoto);
        }
      }
    } catch (e) {
      // Handle gallery access denied or error
      Navigator.pop(context);
      if (context.mounted) {
        showToastMessage(context, 'Could not access photos', type: 'error');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        8,
        8,
        8,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E20), // Dark Grey
        borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title Section
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Spacer(),
                const Text(
                  'Edit Profile Picture',
                  style: TextStyle(
                    color: AppColors.cloudWhite,
                    fontFamily: 'Geist',
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.close,
                    color: AppColors.cloudWhite,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Options List Container
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF202027),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                // Option 1: Take Photo
                GestureDetector(
                  onTap: () => _handleTakePhoto(context),
                  child: Container(
                    height: 36,
                    padding: const EdgeInsets.only(bottom: 12),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Color(0x1AFFFFFF), // 10% white
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Take Photo',
                          style: TextStyle(
                            color: AppColors.cloudWhite,
                            fontFamily: 'Geist',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SvgPicture.asset(
                          AppIcons.camera,
                          width: 24,
                          height: 24,
                          colorFilter: const ColorFilter.mode(
                            AppColors.cloudWhite,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Option 2: Choose Photo
                GestureDetector(
                  onTap: () => _handleChoosePhoto(context),
                  child: Container(
                    height: 24,
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Choose Photo',
                          style: TextStyle(
                            color: AppColors.cloudWhite,
                            fontFamily: 'Geist',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SvgPicture.asset(
                          AppIcons.gallery,
                          width: 24,
                          height: 24,
                          colorFilter: const ColorFilter.mode(
                            AppColors.cloudWhite,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Delete Photo Section
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
              onDeletePhoto();
            },
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
              decoration: BoxDecoration(
                color: const Color(0xFF202027),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Delete Photo',
                    style: TextStyle(
                      color: Colors.red,
                      fontFamily: 'Geist',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SvgPicture.asset(
                    AppIcons.delete,
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(
                      Colors.red,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
