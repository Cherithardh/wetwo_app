import 'package:flutter/material.dart';
import 'package:wetwo_app/Design System/colors.dart';

class RateUsDialog extends StatefulWidget {
  const RateUsDialog({super.key});

  @override
  State<RateUsDialog> createState() => _RateUsDialogState();
}

class _RateUsDialogState extends State<RateUsDialog> {
  int _selectedEmojiIndex = -1;
  bool _isSubmitted = false;
  final TextEditingController _commentController = TextEditingController();

  // Emojis matching the mood scale
  final List<String> _emojis = ["😠", "😞", "😐", "😌", "😍"];

  void _submitRating() {
    setState(() {
      _isSubmitted = true;
    });

    // Close dialog automatically after 2 seconds of showing "Thank You"
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: 337,
        // Dynamic height based on state
        constraints: BoxConstraints(minHeight: _isSubmitted ? 292 : 288),
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _isSubmitted ? _buildThankYouView() : _buildRatingForm(),
        ),
      ),
    );
  }

  // --- STATE 1: RATING FORM ---
  Widget _buildRatingForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          "Rate us!",
          style: TextStyle(
            color: Colors.black,
            fontFamily: "Geist",
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          "How would you rate our app?",
          style: TextStyle(
            color: Colors.black,
            fontFamily: "Geist",
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 20),

        // Emoji Selector
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(_emojis.length, (index) {
            final isSelected = _selectedEmojiIndex == index;
            return GestureDetector(
              onTap: () => setState(() => _selectedEmojiIndex = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.turkishOrange.withValues(alpha: 0.2)
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  _emojis[index],
                  style: TextStyle(fontSize: isSelected ? 32 : 28),
                ),
              ),
            );
          }),
        ),

        const SizedBox(height: 20),

        // Message Box (with 20% opacity border)
        Container(
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: Colors.black.withValues(alpha: 0.2)),
          ),
          child: TextField(
            controller: _commentController,
            style: const TextStyle(color: Colors.black, fontSize: 12),
            decoration: const InputDecoration(
              hintText: "Add a comment...",
              hintStyle: TextStyle(color: Colors.grey, fontSize: 12),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Send Button
        SizedBox(
          width: double.infinity,
          height: 34,
          child: ElevatedButton(
            onPressed: _submitRating,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.turkishOrange, // Turkish Orange
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              elevation: 0,
              padding: EdgeInsets.zero,
            ),
            child: const Text(
              "Send",
              style: TextStyle(
                fontFamily: "Geist",
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // --- STATE 2: THANK YOU ---
  Widget _buildThankYouView() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Thank You!",
          style: TextStyle(
            color: Colors.black,
            fontFamily: "Geist",
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 36),

        // Checkmark GIF
        SizedBox(
          width: 100,
          height: 100,
          child: Image.asset(
            "assets/gifs/tick_mark.gif",
            fit: BoxFit.contain,
            // Fallback if asset is missing
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.check_circle,
                color: AppColors.turkishOrange,
                size: 80,
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
