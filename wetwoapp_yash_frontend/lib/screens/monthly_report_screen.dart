import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wetwoapp_yash_frontend/widgets/bill_card.dart';
import 'package:wetwoapp_yash_frontend/widgets/budget_card.dart';
import 'package:wetwoapp_yash_frontend/widgets/goal_status_card.dart';
import 'package:wetwoapp_yash_frontend/widgets/goals_greeting_card.dart';
import 'package:wetwoapp_yash_frontend/widgets/insight_text_card.dart';
import 'package:wetwoapp_yash_frontend/widgets/large_transaction_card.dart';
import 'package:wetwoapp_yash_frontend/widgets/milestone_card.dart';
import 'package:wetwoapp_yash_frontend/widgets/month_selector.dart';
import 'package:wetwoapp_yash_frontend/widgets/portfolio_card.dart';
import 'package:wetwoapp_yash_frontend/widgets/spending_overview_card.dart';
import 'package:wetwoapp_yash_frontend/widgets/stat_card.dart';

class MonthlyReportScreen extends StatefulWidget {
  const MonthlyReportScreen({super.key});

  @override
  State<MonthlyReportScreen> createState() => _MonthlyReportScreenState();
}

class _MonthlyReportScreenState extends State<MonthlyReportScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Scaffold(
        backgroundColor: Color(0xFF010101),
        appBar: AppBar(
          actionsPadding: EdgeInsets.only(right: 16),
          title: Text(
            "Monthly Report",
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          backgroundColor: Color(0xFF010101),
          leading: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: SvgPicture.asset(
                'assets/back-button.svg',
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
              padding: EdgeInsets.all(8),
              style: IconButton.styleFrom(
                backgroundColor: const Color(0xFF2F2F39),
                shape: const CircleBorder(),
              ),
            ),
          ),
          actions: [
            IconButton(
              icon: SvgPicture.asset(
                'assets/share-button.svg',
                width: 18,
                height: 18,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
              onPressed: () {},
              padding: EdgeInsets.all(14),
              style: IconButton.styleFrom(
                backgroundColor: const Color(0xFF2F2F39),
                shape: const CircleBorder(),
              ),
            ),
          ],
          toolbarHeight: 70,
          surfaceTintColor: Color(0xFF010101),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MonthSelector(),
              const SizedBox(height: 22),
              const Text(
                "Your October at a Glance",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              StatCard(title: "Income", amount: "24,000", showGraph: false),
              const SizedBox(height: 8),
              StatCard(
                title: "Spending",
                amount: "₹19,500",
                showGraph: true,
                graphAssetPath: 'assets/graph-up.svg',
                arrowAssetPath: 'assets/up-arrow-red.svg',
                percent: "+4.8%",
                percentageColor: Color(0xFFDE5550),
              ),
              const SizedBox(height: 8),
              StatCard(
                title: "Savings",
                amount: "₹6,500",
                showGraph: true,
                graphAssetPath: 'assets/graph-up.svg',
                arrowAssetPath: 'assets/up-arrow-green.svg',
                percent: "+4.8%",
                percentageColor: Color(0xFF86AD33),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(2),
                    child: SvgPicture.asset(
                      "assets/down-arrow-button.svg",
                      width: 14,
                      height: 7,
                      colorFilter: ColorFilter.mode(
                        Colors.grey,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "Insights",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              InsightTextCard(
                text: "You spent ₹2,100 over budget on Food this month",
              ),
              const SizedBox(height: 6),
              InsightTextCard(
                text:
                    "68% of your monthly income was spent in the first two weeks",
              ),
              const SizedBox(height: 6),
              InsightTextCard(
                text:
                    "Weekend spending accounted for 35% of your total expenses",
              ),
              const SizedBox(height: 6),
              InsightTextCard(
                text:
                    "You made 89 small transactions under ₹100, totaling ₹4,500",
              ),
              const SizedBox(height: 6),
              InsightTextCard(
                text:
                    "Top 3 merchants (Zomato, BigBasket, Amazon) accounted for 45% of your spending",
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(2),
                    child: SvgPicture.asset(
                      "assets/right-arrow-button.svg",
                      width: 7,
                      height: 14,
                      colorFilter: ColorFilter.mode(
                        Colors.grey,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "Additional Insights",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                "Spending Overview",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),
              SpendingOverviewCard(
                totalAmount: "₹75,670",
                items: [
                  SpendingItem(
                    name: "Home and Living",
                    amount: "₹35,652",
                    percentage: 0.46,
                    color: const Color(0xFFF86748),
                    isHatched: true,
                  ),
                  SpendingItem(
                    name: "Groceries",
                    amount: "₹15,562",
                    percentage: 0.21,
                    color: const Color(0xFF8DC044),
                  ),
                  SpendingItem(
                    name: "Food",
                    amount: "₹15,000",
                    percentage: 0.20,
                    color: const Color(0xFF7B81FF),
                  ),
                  SpendingItem(
                    name: "Shopping",
                    amount: "₹7,552",
                    percentage: 0.10,
                    color: const Color(0xFFFFC107),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                "Transactions Summary",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              StatCard(
                title: "Total Transactions",
                amount: "89",
                showGraph: false,
              ),
              const SizedBox(height: 8),
              StatCard(
                title: "Largest Transaction",
                amount: "₹25,000",
                showGraph: false,
              ),
              const SizedBox(height: 8),
              StatCard(
                title: "Average Transaction",
                amount: "₹3,500",
                showGraph: true,
                graphAssetPath: 'assets/graph-down.svg',
                arrowAssetPath: 'assets/down-arrow-green.svg',
                percent: "+4.8%",
                percentageColor: Color(0xFF86AD33),
              ),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Large Transactions",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  LargeTransactionCard(
                    iconPath: 'assets/rent.png',
                    title: 'Rent',
                    category: 'Home and Living',
                    date: '07 Oct',
                    amount: '- ₹15,000',
                  ),
                  const SizedBox(height: 12),
                  LargeTransactionCard(
                    iconPath: 'assets/hnm.png',
                    title: 'H&M',
                    category: 'Shopping',
                    date: '14 Oct',
                    amount: '- ₹8,000',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                "Budgets",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              BudgetCard(
                label: "Food",
                dotColor: Color(0xFF6C63FF),
                spentAmount: "8k",
                totalAmount: "6k",
                percentageUsed: "133% Used",
                statusText: "Overspent: ₹2,100",
                progressColor: Color(0xFFFF5E5E),
                progressValue: 1.0,
              ),
              const SizedBox(height: 12),
              BudgetCard(
                label: "Shopping",
                dotColor: Color(0xFFFFC107),
                spentAmount: "7.5k",
                totalAmount: "20k",
                percentageUsed: "37% Used",
                statusText: "Remaining: ₹12,500",
                progressColor: Color(0xFFFFC107),
                progressValue: 0.37,
              ),
              const SizedBox(height: 20),
              const Text(
                "Bills Summary",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: BillCard(
                      icon: "assets/water.png",
                      title: "Water",
                      amount: "₹400",
                      frequency: "/month",
                      status: "Paid 7 days late",
                      statusColor: Colors.grey,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: BillCard(
                      icon: "assets/netflix.png",
                      title: "Netflix",
                      amount: "₹650",
                      frequency: "/month",
                      status: "Unpaid: 15 days",
                      statusColor: Color(0xFFFF5E5E),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: BillCard(
                      icon: "assets/all-bills.png",
                      title: "Rest 18 bills",
                      amount: "Paid",
                      frequency: "",
                      status: "on time",
                      statusColor: Colors.grey,
                      isTextAmount: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                "Savings & Goals",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Savings",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: StatCard(
                      title: "Savings this month",
                      amount: "₹6,500",
                      showGraph: true,
                      graphAssetPath: 'assets/graph-down.svg',
                      arrowAssetPath: 'assets/down-arrow-green.svg',
                      percent: "+4.8%",
                      percentageColor: Color(0xFF86AD33),
                    ),
                  ),
                  SizedBox(width: 4),
                  StatCard(
                    title: "Savings Rate",
                    amount: "21%",
                    showGraph: false,
                    isCenter: true,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              PortfolioCard(
                title: "Your Portfolio",
                amount: "₹20,25,626",
                percent: "4.8%",
                footerTitle: "Total Savings",
                footerAmount: "₹17,56,580",
                arrowAssetPath: 'assets/up-arrow-green.svg',
              ),
              const SizedBox(height: 12),
              const Text(
                "Goals",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              GoalsGreetingCard(),
              const SizedBox(height: 8),
              GoalStatusCard(
                title: "Vacation",
                amount: "₹300,000",
                date: "Nov 23, 2025",
                iconPath: "assets/cheers.svg",
                isAchieved: true,
                isShared: true,
                sharedAvatarUrls: [
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOALqcMjby_cOSIr-3GFWRO_zY_j0qcB4zRA&s',
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOALqcMjby_cOSIr-3GFWRO_zY_j0qcB4zRA&s',
                ],
              ),
              const SizedBox(height: 8),
              GoalStatusCard(
                title: "Bike",
                amount: "₹4,50,000",
                date: "Nov 23, 2025",
                iconPath: "assets/cheers.svg",
                isAchieved: true,
                isShared: false,
              ),
              const SizedBox(height: 8),
              GoalStatusCard(
                title: "Emergency Fund",
                amount: "₹180,000",
                date: "Oct 30, 2025",
                iconPath: "assets/bank.svg",
                progress: 0.65,
                isAchieved: false,
                savedAmount: "₹1.18L",
                remainingAmount: "₹61.2k",
                contributionThisMonth: "₹5,000",
                motivationalText:
                    "Great! You will reach this goal by Oct 30, 2025",
              ),
              const SizedBox(height: 8),
              MilestoneCard(percentage: 75),
            ],
          ),
        ),
      ),
    );
  }
}
