import 'dart:io';
import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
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
  final TransformationController _transformationController =
      TransformationController();

  // Key to capture the image area for cropping
  final GlobalKey _imageKey = GlobalKey();

  // Store circle size for cropping
  late double _circleSize;

  bool _isCropping = false;

  @override
  void initState() {
    super.initState();
    _currentPhoto = widget.photo;
  }

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  // Handle Cancel - go back to User Data Screen
  void _handleCancel() {
    Navigator.pop(context); // Returns null, overlay handles this
  }

  // Handle Choose - crop the image and return it
  Future<void> _handleChoose() async {
    if (_isCropping) return; // Prevent double-tap

    setState(() => _isCropping = true);

    try {
      final File? croppedFile = await _cropImage();
      if (croppedFile != null && mounted) {
        Navigator.pop(context, croppedFile);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isCropping = false);
      }
    }
  }

  // Crop the image to the circular area
  Future<File?> _cropImage() async {
    try {
      // Get the RenderRepaintBoundary from the image area
      final RenderRepaintBoundary? boundary =
          _imageKey.currentContext?.findRenderObject()
              as RenderRepaintBoundary?;

      if (boundary == null) return null;

      // Capture the image at device pixel ratio for quality
      final double pixelRatio = MediaQuery.of(context).devicePixelRatio;
      final ui.Image fullImage = await boundary.toImage(pixelRatio: pixelRatio);

      // Calculate crop area (center of the captured image)
      final double imageWidth = fullImage.width.toDouble();
      final double imageHeight = fullImage.height.toDouble();
      final double cropSize = _circleSize * pixelRatio;

      // Calculate the crop rectangle (centered)
      final double left = (imageWidth - cropSize) / 2;
      final double top = (imageHeight - cropSize) / 2;

      // Create a new image with just the cropped area
      final ui.PictureRecorder recorder = ui.PictureRecorder();
      final Canvas canvas = Canvas(recorder);

      // Draw the cropped portion
      canvas.drawImageRect(
        fullImage,
        Rect.fromLTWH(left, top, cropSize, cropSize), // Source rect
        Rect.fromLTWH(0, 0, cropSize, cropSize), // Destination rect
        Paint(),
      );

      final ui.Image croppedImage = await recorder.endRecording().toImage(
        cropSize.toInt(),
        cropSize.toInt(),
      );

      // Convert to bytes
      final ByteData? byteData = await croppedImage.toByteData(
        format: ui.ImageByteFormat.png,
      );

      if (byteData == null) return null;

      // Save to a temporary file
      final Directory tempDir = await getTemporaryDirectory();
      final String fileName =
          'cropped_profile_${DateTime.now().millisecondsSinceEpoch}.png';
      final File file = File('${tempDir.path}/$fileName');

      await file.writeAsBytes(byteData.buffer.asUint8List());

      return file;
    } catch (e) {
      debugPrint('Error cropping image: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Calculate circle size based on screen width (with some padding)
    final screenWidth = MediaQuery.of(context).size.width;
    _circleSize = screenWidth - 80; // 40px padding on each side

    // Disable iOS swipe-back gesture to prevent accidental navigation
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.onyx,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  'Move and scale',
                  style: AppTypography.paragraph.copyWith(
                    color: AppColors.cloudWhite,
                  ),
                ),
              ),

              // MIDDLE: Image area with circular crop overlay
              Expanded(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // The image with zoom/pan - wrapped in RepaintBoundary for cropping
                    RepaintBoundary(
                      key: _imageKey,
                      child: ClipRect(
                        child: InteractiveViewer(
                          transformationController: _transformationController,
                          minScale: 1.0,
                          maxScale: 4.0,
                          // Margin allows photo edges to reach the circle
                          boundaryMargin: EdgeInsets.all(_circleSize / 2),
                          child: Image.file(
                            _currentPhoto,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                      ),
                    ),

                    // Dark overlay with circular hole
                    IgnorePointer(
                      child: CustomPaint(
                        size: Size.infinite,
                        painter: CircleCropOverlayPainter(
                          circleSize: _circleSize,
                          overlayColor: AppColors.onyx.withValues(alpha: 0.7),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // BOTTOM: Cancel and Choose buttons
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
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
      ),
    );
  }
}

/// Custom painter that draws a dark overlay with a circular transparent hole
class CircleCropOverlayPainter extends CustomPainter {
  final double circleSize;
  final Color overlayColor;

  CircleCropOverlayPainter({
    required this.circleSize,
    required this.overlayColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = overlayColor;

    // Create a path for the entire screen
    final backgroundPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));

    // Create a path for the circular hole (centered)
    final circleCenter = Offset(size.width / 2, size.height / 2);
    final circlePath = Path()
      ..addOval(Rect.fromCircle(center: circleCenter, radius: circleSize / 2));

    // Subtract the circle from the background
    final overlayPath = Path.combine(
      PathOperation.difference,
      backgroundPath,
      circlePath,
    );

    // Draw the overlay with the hole
    canvas.drawPath(overlayPath, paint);
  }

  @override
  bool shouldRepaint(CircleCropOverlayPainter oldDelegate) =>
      oldDelegate.circleSize != circleSize ||
      oldDelegate.overlayColor != overlayColor;
}
