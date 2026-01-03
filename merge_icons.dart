import 'dart:io';
import 'package:image/image.dart';

void main() async {
  // Load the images
  final contentFile = File('assets/icons/other/budget_streak_fire_colored.png');
  final maskFile = File('assets/icons/other/budget_streak_fire_mask.png');

  if (!contentFile.existsSync() || !maskFile.existsSync()) {
    print('Files not found');
    return;
  }

  final contentImg = decodePng(contentFile.readAsBytesSync());
  final maskImg = decodePng(maskFile.readAsBytesSync());

  if (contentImg == null || maskImg == null) {
    print('Failed to decode images');
    return;
  }

  // Ensure same size (they should be)
  if (contentImg.width != maskImg.width ||
      contentImg.height != maskImg.height) {
    print(
      'Width/Height mismatch: ${contentImg.width}x${contentImg.height} vs ${maskImg.width}x${maskImg.height}',
    );
  }

  // Iterate over pixels and set alpha of content based on mask luminance
  for (var y = 0; y < contentImg.height; y++) {
    for (var x = 0; x < contentImg.width; x++) {
      final maskPixel = maskImg.getPixel(x, y);
      // Get luminance of mask - INVERT: black should be transparent
      final alpha = 255 - maskPixel.r.toInt();

      // Get content pixel
      final contentPixel = contentImg.getPixel(x, y);

      // Set alpha
      // contentPixel.a = alpha; // In 'image' v4, direct property access might vary, verify API
      // For 'image' v4 package, pixels are often accessed via iterators or setPixel/getPixel returning Color objects or using methods.
      // Let's use setPixelRgba for safety with v4 or just modification.

      // Actually 'image' v3/v4 diffs are significant. 'flutter pub add image' likely added v4.
      // contentImg.setPixel(x, y, contentImg.getPixel(x,y)..a = alpha);
      // Simpler:

      contentImg.setPixelRgba(
        x,
        y,
        contentPixel.r,
        contentPixel.g,
        contentPixel.b,
        alpha,
      );
    }
  }

  // Write output
  final outFile = File('assets/icons/other/budget_streak_fire_final.png');
  outFile.writeAsBytesSync(encodePng(contentImg));
  print('Saved final image to ${outFile.path}');
}
