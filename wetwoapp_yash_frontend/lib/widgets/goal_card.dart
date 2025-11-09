import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import '../models/goals_model.dart';

class GoalCard extends StatelessWidget {
  final GoalsModel goal;
  const GoalCard({super.key, required this.goal});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E1E20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildTopRow(context),
            const SizedBox(height: 8),
            _buildBottomRow(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTopRow(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              goal.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              DateFormat.yMMMd().format(goal.date),
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              _formatCurrency(goal.targetAmount),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            _buildParticipantAvatars(),
          ],
        ),
      ],
    );
  }

  Widget _buildBottomRow(BuildContext context) {
    final remainingAmount = goal.targetAmount - goal.savedAmount;
    final progressPercent = goal.savedAmount / goal.targetAmount;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  const Spacer(flex: 1),
                  Expanded(
                    flex: 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Saved",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 10,
                              ),
                            ),
                            Text(
                              _formatCurrencyShort(goal.savedAmount),
                              style: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              "Remaining",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 10,
                              ),
                            ),
                            Text(
                              _formatCurrencyShort(remainingAmount),
                              style: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: const Color(0xFF646470),
                    child: SvgPicture.asset(
                      goal.iconData,
                      height: 24,
                      width: 24,
                      colorFilter: ColorFilter.mode(
                        Colors.white,

                        BlendMode.srcIn,
                      ),
                    ),
                  ),

                  const Spacer(flex: 2),

                  Expanded(
                    flex: 3,
                    child: ClipRRect(
                      child: SizedBox(
                        height: 30,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              flex: (progressPercent * 100).toInt(),
                              child: Container(
                                height: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  image: DecorationImage(
                                    image: AssetImage(
                                      'assets/saved-texture.png',
                                    ),
                                    fit: BoxFit.cover,
                                    repeat: ImageRepeat.repeat,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: ((1.0 - progressPercent) * 100).toInt(),
                              child: Container(
                                height: 20,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                      'assets/remaining-texture.png',
                                    ),
                                    fit: BoxFit.cover,
                                    repeat: ImageRepeat.repeat,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 3),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildParticipantAvatars() {
    if (goal.participants.isEmpty) {
      return const SizedBox(height: 18);
    }
    const double avatarRadius = 9;
    const double overlap = 4;
    return SizedBox(
      height: avatarRadius * 2,
      width:
          (avatarRadius * 2) +
          (goal.participants.length - 1) * (avatarRadius * 2 - overlap),
      child: Stack(
        children: goal.participants.asMap().entries.map((entry) {
          final index = entry.key;
          final imageUrl = entry.value;
          return Positioned(
            left: index * (avatarRadius * 2 - overlap),
            child: CircleAvatar(
              radius: avatarRadius,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: avatarRadius - 1,
                backgroundImage: NetworkImage(imageUrl),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _formatCurrency(int amount) {
    final format = NumberFormat.currency(
      locale: 'en_US',
      symbol: '₹',
      decimalDigits: 0,
    );
    return format.format(amount);
  }

  String _formatCurrencyShort(int amount) {
    if (amount > 9999999) {
      // Crores
      double crore = amount / 10000000;
      return "₹${crore.toStringAsFixed(crore.truncateToDouble() == crore ? 0 : 1)}Cr";
    } else if (amount > 99999) {
      // Lakhs
      double lakh = amount / 100000;
      return "₹${lakh.toStringAsFixed(lakh.truncateToDouble() == lakh ? 0 : 1)}L";
    } else if (amount > 999) {
      // Thousands
      double thousand = amount / 1000;
      return "₹${thousand.toStringAsFixed(thousand.truncateToDouble() == thousand ? 0 : 1)}k";
    } else {
      return "₹$amount";
    }
  }
}
