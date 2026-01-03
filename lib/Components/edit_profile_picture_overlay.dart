import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/constants/app_icons.dart';

/// Edit Profile Picture Overlay
/// Shows options to take photo, choose photo, or delete photo
class EditProfilePictureOverlay extends StatelessWidget {
  final VoidCallback onTakePhoto;
  final VoidCallback onChoosePhoto;
  final VoidCallback onDeletePhoto;

  const EditProfilePictureOverlay({
    super.key,
    required this.onTakePhoto,
    required this.onChoosePhoto,
    required this.onDeletePhoto,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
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
                  onTap: onTakePhoto,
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
                  onTap: onChoosePhoto,
                  child: SizedBox(
                    height: 24,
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
            onTap: onDeletePhoto,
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
