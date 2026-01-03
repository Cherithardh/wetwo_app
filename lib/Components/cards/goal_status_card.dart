import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GoalStatusCard extends StatelessWidget {
  final String title;
  final String amount;
  final String date;
  final String iconPath;
  final bool isAchieved;
  final bool isShared;
  final List<String> sharedAvatarUrls;
  final double progress;
  final String? savedAmount;
  final String? remainingAmount;
  final String? contributionThisMonth;
  final String? motivationalText;

  const GoalStatusCard({
    super.key,
    required this.title,
    required this.amount,
    required this.date,
    required this.iconPath,
    this.isAchieved = false,
    this.isShared = false,
    this.sharedAvatarUrls = const [],
    this.progress = 0.0,
    this.savedAmount,
    this.remainingAmount,
    this.contributionThisMonth,
    this.motivationalText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 20, bottom: 14, left: 20, right: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E20),
        borderRadius: BorderRadius.circular(24),
      ),
      child: isAchieved ? _buildAchievedLayout() : _buildInProgressLayout(),
    );
  }

  Widget _buildAchievedLayout() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildIconBubble(),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Achieved on $date",
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
            Text(
              amount,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        if (isShared) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              const Text(
                "Shared Goal",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(width: 12),
              _buildSharedAvatars(),
            ],
          ),
        ],
        const SizedBox(height: 10,)
      ],
    );
  }

  Widget _buildInProgressLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(
                    color: Color(0x80D6D4CE),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            Text(
              amount,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _buildIconBubble(),

            const Spacer(),
            Expanded(
              flex: 2,
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      width: 1,
                      color: Colors.grey,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                    ),
                    Expanded(
                      flex: (progress * 100).toInt(),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildGraphLabel(
                            "Saved",
                            savedAmount ?? "₹0",
                            CrossAxisAlignment.start,
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(
                                image: AssetImage('assets/saved-texture.png'),
                                fit: BoxFit.cover,
                                repeat: ImageRepeat.repeat,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 1,
                      color: Colors.grey,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                    ),
                    Expanded(
                      flex: ((1.0 - progress) * 100).toInt(),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _buildGraphLabel(
                            "Remaining",
                            remainingAmount ?? "₹0",
                            CrossAxisAlignment.end,
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 25,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: AssetImage(
                                  'assets/remaining-texture.png',
                                ),
                                fit: BoxFit.cover,
                                repeat: ImageRepeat.repeat,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 1,
                      color: Colors.grey,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),
        const Divider(color: Color(0xFF2C2C30), thickness: 2),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "+$contributionThisMonth",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  TextSpan(
                    text: " Contributed this month",
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            const Text(
              "On Track",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),

        if (motivationalText != null) ...[
          const SizedBox(height: 4),
          Center(
            child: Text(
              motivationalText!,
              style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildGraphLabel(
    String label,
    String value,
    CrossAxisAlignment alignment,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Column(
        crossAxisAlignment: alignment,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 10)),
          Text(
            value,
            style: const TextStyle(
              color: Color(0x80D6D4CE),
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconBubble() {
    return CircleAvatar(
      radius: 24,
      backgroundColor: const Color(0xFF646470),
      child: SvgPicture.asset(
        iconPath,
        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        width: 24,
        height: 24,
      ),
    );
  }

  Widget _buildSharedAvatars() {
    if (sharedAvatarUrls.isEmpty) return const SizedBox();
    const double avatarRadius = 10;
    const double overlap = 8;
    return SizedBox(
      height: avatarRadius * 2,
      width:
          (avatarRadius * 2) +
          (sharedAvatarUrls.length - 1) * (avatarRadius * 2 - overlap),
      child: Stack(
        children: List.generate(sharedAvatarUrls.length, (index) {
          return Positioned(
            left: index * (avatarRadius * 2 - overlap),
            child: CircleAvatar(
              radius: avatarRadius,
              backgroundColor: const Color(0xFF1E1E20),
              child: CircleAvatar(
                radius: avatarRadius - 1.5,
                backgroundImage: NetworkImage(sharedAvatarUrls[index]),
              ),
            ),
          );
        }),
      ),
    );
  }
}
