import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wetwo_app/Design%20System/colors.dart';

// -----------------------------------------------------------------------------
// Custom Radio Button
// -----------------------------------------------------------------------------

class CustomRadioButton extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;

  const CustomRadioButton({
    super.key,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      // The outer container animates its padding in selected state to create space for inner thumb
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
        width: 20,
        height: 20,
        // State 2: width 20, padding 3px => inner content 14px?
        // Wait, spec says:
        // State 1: 20x20, justify-center. Inner thumb 20x20. (Effectively full size)
        // State 2: 20x20, Padding 3px. Inner thumb flex.
        // So padding animates from 0 to 3.
        padding: EdgeInsets.all(isSelected ? 3.0 : 0.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: AppColors.onyx,
            width: 0.833, // Precise border width
          ),
        ),
        child: _buildThumb(),
      ),
    );
  }

  Widget _buildThumb() {
    // The thumb itself changes from "Bordered Circle" (State 1) to "Filled Circle" (State 2)?
    // Spec State 1 inner thumb: width 20, border 0.833 solid Onyx.
    // Spec State 2 inner thumb: flex, background Onyx.
    //
    // Wait, outer container ALREADY has the border in both states.
    // State 1: Outer container has border. Inner thumb has... border too? OR
    // Maybe State 1 is just the outer border, and inner thumb is empty/transparent.
    // Let's re-read carefully: "inside this box there a box called thumb... border: 0.833px solid".
    // So State 1 looks like a double border? Or perhaps the *outer* box IS the thumb in State 1.
    // "State 1... justify-center... inside this box a box called thumb... 20x20... border...".
    // This implies State 1 has a border on the inner thumb.
    // BUT State 2 has border on the outer box, and inner thumb is filled.
    //
    // Simpler interpretation (Standard Radio):
    // Unselected: Circle with Border.
    // Selected: Circle with Border + Inner Filler.
    //
    // Let's match the visuals of the CSS logic provided:
    // State 1 Thumb: 20x20, Border 0.833. (Matches outer size).
    // State 2 Thumb: Background Onyx.
    //
    // Implementation:
    // We animate the "fill" of the inner circle.
    // In Unselected state: Inner circle is transparent (or white?).
    // In Selected state: Inner circle is Onyx.
    // And opacity/scale?
    // User asked for "Smart animate, ease in 300ms".
    //
    // Let's us AnimatedContainer for the inner thumb decoration.
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeIn,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.onyx : Colors.transparent,
        borderRadius: BorderRadius.circular(100),
        // If specific border logic needed for inner unselected:
        // State 1 inner has border. Outer has border?
        // Code likely wants:
        // Outer always border 0.833.
        // Inner: Unselected = Transparent. Selected = Onyx.
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Custom Checkbox
// -----------------------------------------------------------------------------

class CustomCheckbox extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;

  const CustomCheckbox({
    super.key,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          // State 1: Border 1px Onyx. State 2: Bg Onyx (Border distinct? or part of fill?)
          // Usually check has no visible border if filled black.
          // Or border matches bg.
          border: Border.all(
            color: AppColors.onyx,
            width: 1.0,
            // If selected, border is effectively hidden by matching bg or we can remove it.
            // Spec State 2 says: "background: var(--Onyx)". No border listed?
            // Let's keep border for smoothness or set to transparent if cleaner.
            // Setting color to Onyx works for both.
            style: isSelected ? BorderStyle.none : BorderStyle.solid,
            // Wait, switching style might jump. Swapping color is safer.
            // Actually, if bg is Onyx, border Onyx is fine.
          ),
          color: isSelected ? AppColors.onyx : Colors.transparent,
        ),
        child: Center(
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeIn,
            opacity: isSelected ? 1.0 : 0.0,
            child: SvgPicture.string(
              '''<svg xmlns="http://www.w3.org/2000/svg" width="15" height="11" viewBox="0 0 15 11" fill="none">
  <path d="M13.0216 0C13.1536 0 13.2845 0.0254032 13.4064 0.0761719C13.5281 0.126895 13.6387 0.201315 13.7316 0.294922C13.8331 0.388546 13.9145 0.502437 13.9699 0.628906C14.0253 0.755395 14.0539 0.892184 14.0539 1.03027C14.0539 1.16838 14.0253 1.30514 13.9699 1.43164C13.9145 1.55813 13.8331 1.67199 13.7316 1.76562L5.57144 9.92578C5.47855 10.0193 5.36794 10.0938 5.24625 10.1445C5.12443 10.1953 4.99344 10.2207 4.86148 10.2207C4.72955 10.2207 4.5985 10.1953 4.47671 10.1445C4.35501 10.0938 4.24439 10.0194 4.15152 9.92578L0.311675 6.08496C0.215244 5.99176 0.137593 5.88081 0.0841358 5.75781C0.0306662 5.63479 0.00249543 5.50228 0.000151396 5.36816C-0.00217007 5.23398 0.0222365 5.10044 0.0714405 4.97559C0.12058 4.85097 0.193269 4.73701 0.286284 4.64062C0.379523 4.5441 0.491331 4.46658 0.614409 4.41309C0.737477 4.3596 0.86989 4.33045 1.00406 4.32812C1.13823 4.32581 1.27179 4.35021 1.39664 4.39941C1.52139 4.4486 1.63514 4.52208 1.7316 4.61523L4.86148 7.75488L12.3117 0.294922C12.4046 0.201312 12.5151 0.126907 12.6369 0.0761719C12.7587 0.0254128 12.8896 9.91627e-06 13.0216 0Z" fill="white"/>
</svg>''',
              width: 14.054,
              height: 10.221,
            ),
          ),
        ),
      ),
    );
  }
}
