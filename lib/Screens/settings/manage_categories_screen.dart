import 'package:flutter/material.dart';
import '../../Design System/colors.dart';
import '../../constants/app_icons.dart';

// ==============================================================================
// 1. MAIN MENU: MANAGE CATEGORIES
// ==============================================================================

class ManageCategoriesScreen extends StatelessWidget {
  const ManageCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx, // UPDATED
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // --- TOP BAR ---
              Padding(
                padding: const EdgeInsets.only(
                  top: 10,
                  left: 16,
                  right: 16,
                  bottom: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.lightNavyBlue, // UPDATED
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0x33FFFFFF),
                            width: 1,
                          ), // UPDATED
                        ),
                        child: const Icon(
                          Icons.chevron_left,
                          color: AppColors.cloudWhite,
                          size: 24,
                        ),
                      ),
                    ),
                    const Text(
                      "Manage Categories",
                      style: TextStyle(
                        color: AppColors.cloudWhite,
                        fontFamily: "Helvetica Neue",
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),

              // --- MENU OPTIONS ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.darkGrey, // UPDATED
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      // 1. Edit Categories Navigation
                      _buildNavigationRow(
                        icon: Icons.edit_outlined,
                        label: "Edit Categories",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const EditCategoriesScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 16),
                      const Divider(
                        height: 1,
                        color: const Color(0x1AFFFFFF),
                      ), // UPDATED
                      const SizedBox(height: 16),

                      // 2. Smart Categorize Navigation
                      _buildNavigationRow(
                        icon: Icons.grid_view,
                        label: "Smart Categorize",
                        subLabel: "Categorize for specific merchants",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SmartCategorizeScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationRow({
    required IconData icon,
    required String label,
    String? subLabel,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.cloudWhite, size: 24),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: AppColors.cloudWhite,
                      fontFamily: "Geist",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (subLabel != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subLabel,
                      style: const TextStyle(
                        color: AppColors.lightPurple, // UPDATED
                        fontFamily: "Helvetica Neue",
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
          const Icon(
            Icons.chevron_right,
            color: AppColors.turkishOrange,
            size: 20,
          ), // UPDATED
        ],
      ),
    );
  }
}

// ==============================================================================
// 2. EDIT CATEGORIES SCREEN
// ==============================================================================

class EditCategoriesScreen extends StatefulWidget {
  const EditCategoriesScreen({super.key});

  @override
  State<EditCategoriesScreen> createState() => _EditCategoriesScreenState();
}

class _EditCategoriesScreenState extends State<EditCategoriesScreen> {
  final List<Map<String, dynamic>> _categories = [
    {
      "name": "Essentials",
      "icon": Icons.home_outlined,
      "color": AppColors.turkishOrange,
    },
    {
      "name": "Food",
      "icon": Icons.local_pizza_outlined,
      "color": AppColors.purple,
    },
    {
      "name": "Shopping",
      "icon": Icons.shopping_bag_outlined,
      "color": const Color(0xFFFFB300),
    },
    {
      "name": "Groceries",
      "icon": Icons.local_grocery_store_outlined,
      "color": AppColors.green,
    },
    {
      "name": "Petrol",
      "icon": Icons.local_gas_station_outlined,
      "color": AppColors.davysGrey,
    },
  ];

  void _openAddSheet() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _AddCategorySheet(),
    );

    if (result != null) {
      setState(() => _categories.add(result));
      if (mounted)
        _showToast("'${result['name']}' category added!", AppColors.green);
    }
  }

  void _openEditSheet(Map<String, dynamic> category, int index) async {
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _EditCategorySheet(category: category),
    );

    if (result == 'delete') {
      setState(() => _categories.removeAt(index));
      if (mounted) _showToast("'${category['name']}' deleted", AppColors.red);
    }
  }

  void _showToast(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx, // UPDATED
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.lightNavyBlue,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0x33FFFFFF),
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            Icons.chevron_left,
                            color: AppColors.cloudWhite,
                            size: 24,
                          ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      const Text(
                        "Edit Categories",
                        style: TextStyle(
                          color: AppColors.cloudWhite,
                          fontFamily: "Helvetica Neue",
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                    itemCount: _categories.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 24),
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      return Row(
                        children: [
                          Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              color: cat['color'],
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              cat['icon'],
                              color: AppColors.cloudWhite,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              cat['name'],
                              style: const TextStyle(
                                color: AppColors.cloudWhite,
                                fontFamily: "Geist",
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _openEditSheet(cat, index),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.darkGrey,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: const Color(0x1AFFFFFF),
                                ),
                              ),
                              child: const Text(
                                "Edit",
                                style: TextStyle(
                                  color: AppColors.alabaster,
                                  fontSize: 12,
                                  fontFamily: "Geist",
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: _openAddSheet,
                  child: Container(
                    width: 180,
                    height: 46,
                    decoration: BoxDecoration(
                      color: AppColors.cloudWhite,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add, color: AppColors.onyx, size: 18),
                        SizedBox(width: 8),
                        Text(
                          "Add New Category",
                          style: TextStyle(
                            color: AppColors.onyx,
                            fontFamily: "Geist",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- OVERLAYS FOR EDIT CATEGORIES ---

class _AddCategorySheet extends StatelessWidget {
  const _AddCategorySheet();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppColors.alabaster,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ), // UPDATED
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 24),
              const Text(
                "Add Category",
                style: TextStyle(
                  color: AppColors.onyx,
                  fontFamily: "Geist",
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, color: AppColors.onyx),
              ),
            ],
          ),
          const SizedBox(height: 32),
          _buildSheetInput(
            "Name",
            child: const Text(
              "Childcare",
              style: TextStyle(color: AppColors.davysGrey, fontSize: 16),
            ),
          ),
          const SizedBox(height: 16),
          _buildSheetInput(
            "Color",
            child: const CircleAvatar(
              backgroundColor: AppColors.turkishOrange,
              radius: 12,
            ),
          ),
          const SizedBox(height: 16),
          _buildSheetInput(
            "Icon",
            child: const Icon(
              Icons.home_filled,
              color: AppColors.turkishOrange,
              size: 24,
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide.none,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    "Cancel",
                    style: TextStyle(
                      color: AppColors.onyx,
                      fontFamily: "Geist",
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context, {
                    "name": "Childcare",
                    "icon": Icons.child_care,
                    "color": AppColors.turkishOrange,
                  }),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.onyx,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    "Add Category",
                    style: TextStyle(
                      color: AppColors.cloudWhite,
                      fontFamily: "Geist",
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSheetInput(String label, {required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.cloudWhite,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.onyx,
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _EditCategorySheet extends StatelessWidget {
  final Map<String, dynamic> category;
  const _EditCategorySheet({required this.category});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppColors.cloudWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 24),
              const Text(
                "Edit Categories",
                style: TextStyle(
                  color: AppColors.onyx,
                  fontFamily: "Geist",
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, color: AppColors.onyx),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.davysGrey.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: category['color'],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    category['icon'],
                    color: AppColors.cloudWhite,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  category['name'],
                  style: const TextStyle(
                    color: AppColors.onyx,
                    fontFamily: "Geist",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () => Navigator.pop(context, 'delete'),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  "Delete Category",
                  style: TextStyle(
                    color: AppColors.onyx,
                    fontFamily: "Geist",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 8),
                Icon(
                  Icons.delete_outline,
                  color: AppColors.turkishOrange,
                  size: 24,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.davysGrey),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    "Cancel",
                    style: TextStyle(
                      color: AppColors.onyx,
                      fontFamily: "Geist",
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.onyx,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    "Save Changes",
                    style: TextStyle(
                      color: AppColors.cloudWhite,
                      fontFamily: "Geist",
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ==============================================================================
// 3. SMART CATEGORIZE SCREEN
// ==============================================================================

class SmartCategorizeScreen extends StatefulWidget {
  const SmartCategorizeScreen({super.key});

  @override
  State<SmartCategorizeScreen> createState() => _SmartCategorizeScreenState();
}

class _SmartCategorizeScreenState extends State<SmartCategorizeScreen> {
  final List<Map<String, dynamic>> _merchants = [
    {
      "name": "Netflix",
      "icon": AppIcons.categoryMovie, // Replaced: merchantNetflix deleted
      "color": AppColors.red,
      "category": "Entertainment",
    },
    {
      "name": "Swiggy",
      "icon": AppIcons.categoryPizza, // Replaced: merchantSwiggy deleted
      "color": AppColors.turkishOrange,
      "category": "Food",
    },
    {
      "name": "McDonald’s",
      "icon": AppIcons.categoryPizza, // Replaced: merchantMcdonalds deleted
      "color": const Color(0xFFFFB300),
      "category": "Food",
    },
  ];

  void _openAddSheet() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _AddMerchantSheet(),
    );

    if (result != null) {
      setState(() => _merchants.add(result));
      if (mounted) _showToast("${result['name']} added!", AppColors.purple);
    }
  }

  void _openEditSheet(Map<String, dynamic> merchant, int index) async {
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _EditMerchantSheet(merchant: merchant),
    );

    if (result != null) {
      setState(() {
        if (result == 'delete') {
          _merchants.removeAt(index);
          _showToast("Merchant deleted", AppColors.red);
        } else {
          _merchants[index] = result as Map<String, dynamic>;
          _showToast("Merchant updated", AppColors.purple);
        }
      });
    }
  }

  void _showToast(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.lightNavyBlue,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0x33FFFFFF),
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            Icons.chevron_left,
                            color: AppColors.cloudWhite,
                            size: 24,
                          ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      const Text(
                        "Smart Categorize",
                        style: TextStyle(
                          color: AppColors.cloudWhite,
                          fontFamily: "Helvetica Neue",
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                    itemCount: _merchants.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 32),
                    itemBuilder: (context, index) {
                      final merchant = _merchants[index];
                      return Row(
                        children: [
                          merchant['icon'] is String
                              ? Image.asset(
                                  merchant['icon'],
                                  width: 24,
                                  height: 24,
                                  fit: BoxFit.contain,
                                )
                              : Icon(
                                  merchant['icon'],
                                  color: merchant['color'],
                                  size: 24,
                                ),
                          const SizedBox(width: 16),
                          SizedBox(
                            width: 100,
                            child: Text(
                              merchant['name'],
                              style: const TextStyle(
                                color: AppColors.cloudWhite,
                                fontFamily: "Geist",
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12.0),
                            child: Icon(
                              Icons.arrow_right_alt,
                              color: AppColors.davysGrey,
                              size: 20,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              merchant['category'],
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                color: AppColors.cloudWhite,
                                fontFamily: "Geist",
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          GestureDetector(
                            onTap: () => _openEditSheet(merchant, index),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.darkGrey,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                "Edit",
                                style: TextStyle(
                                  color: AppColors.alabaster,
                                  fontSize: 12,
                                  fontFamily: "Geist",
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: _openAddSheet,
                  child: Container(
                    width: 200,
                    height: 46,
                    decoration: BoxDecoration(
                      color: AppColors.cloudWhite,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add, color: AppColors.onyx, size: 20),
                        SizedBox(width: 8),
                        Text(
                          "Add New Merchant",
                          style: TextStyle(
                            color: AppColors.onyx,
                            fontFamily: "Geist",
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- OVERLAYS FOR SMART CATEGORIZE ---

class _AddMerchantSheet extends StatefulWidget {
  const _AddMerchantSheet();
  @override
  State<_AddMerchantSheet> createState() => _AddMerchantSheetState();
}

class _AddMerchantSheetState extends State<_AddMerchantSheet> {
  final TextEditingController _nameController = TextEditingController();
  String _selectedCategory = "Food";
  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      padding: EdgeInsets.fromLTRB(20, 24, 20, 40 + bottomPadding),
      decoration: const BoxDecoration(
        color: AppColors.alabaster,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 24),
              const Text(
                "Add Merchant - Category",
                style: TextStyle(
                  color: AppColors.onyx,
                  fontFamily: "Geist",
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, color: AppColors.onyx),
              ),
            ],
          ),
          const SizedBox(height: 32),
          _buildTextField("Merchant:", _nameController, "Ex: Uber"),
          const SizedBox(height: 16),
          _buildDropdown(
            "Choose Category:",
            _selectedCategory,
            (val) => setState(() => _selectedCategory = val!),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide.none,
                    backgroundColor: AppColors.cloudWhite,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    "Cancel",
                    style: TextStyle(
                      color: AppColors.onyx,
                      fontFamily: "Geist",
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if (_nameController.text.isNotEmpty)
                      Navigator.pop(context, {
                        "name": _nameController.text,
                        "category": _selectedCategory,
                        "icon": Icons.storefront,
                        "color": Colors.blue,
                      });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.onyx,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    "Add Merchant",
                    style: TextStyle(
                      color: AppColors.cloudWhite,
                      fontFamily: "Geist",
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    String hint,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.cloudWhite,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.onyx,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
                hintStyle: const TextStyle(color: AppColors.davysGrey),
              ),
              style: const TextStyle(color: AppColors.onyx, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    String currentVal,
    Function(String?) onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cloudWhite,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.onyx,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey[600],
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButton<String>(
              value: currentVal,
              underline: const SizedBox(),
              dropdownColor: Colors.grey[700],
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.cloudWhite,
              ),
              style: const TextStyle(
                color: AppColors.cloudWhite,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              onChanged: onChanged,
              items: [
                "Food",
                "Entertainment",
                "Transport",
                "Shopping",
                "Bills",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditMerchantSheet extends StatefulWidget {
  final Map<String, dynamic> merchant;
  const _EditMerchantSheet({required this.merchant});
  @override
  State<_EditMerchantSheet> createState() => _EditMerchantSheetState();
}

class _EditMerchantSheetState extends State<_EditMerchantSheet> {
  late TextEditingController _nameController;
  late String _selectedCategory;
  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.merchant['name']);
    _selectedCategory = widget.merchant['category'];
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      padding: EdgeInsets.fromLTRB(20, 24, 20, 40 + bottomPadding),
      decoration: const BoxDecoration(
        color: AppColors.cloudWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 24),
              const Text(
                "Edit Merchant",
                style: TextStyle(
                  color: AppColors.onyx,
                  fontFamily: "Geist",
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, color: AppColors.onyx),
              ),
            ],
          ),
          const SizedBox(height: 32),
          _buildTextField("Merchant:", _nameController),
          const SizedBox(height: 16),
          _buildDropdown(
            "Choose Category:",
            _selectedCategory,
            (val) => setState(() => _selectedCategory = val!),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context, 'delete'),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.cloudWhite,
                    side: BorderSide.none,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        "Delete",
                        style: TextStyle(
                          color: AppColors.onyx,
                          fontFamily: "Geist",
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.delete_outline,
                        color: AppColors.turkishOrange,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context, {
                    "name": _nameController.text,
                    "category": _selectedCategory,
                    "icon": widget.merchant['icon'],
                    "color": widget.merchant['color'],
                  }),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.onyx,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    "Save Changes",
                    style: TextStyle(
                      color: AppColors.cloudWhite,
                      fontFamily: "Geist",
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.davysGrey.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.onyx,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              textAlign: TextAlign.right,
              decoration: const InputDecoration(border: InputBorder.none),
              style: const TextStyle(color: AppColors.onyx, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    String currentVal,
    Function(String?) onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.davysGrey.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.onyx,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey[600],
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButton<String>(
              value: currentVal,
              underline: const SizedBox(),
              dropdownColor: Colors.grey[700],
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.cloudWhite,
              ),
              style: const TextStyle(
                color: AppColors.cloudWhite,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              onChanged: onChanged,
              items: [
                "Food",
                "Entertainment",
                "Transport",
                "Shopping",
                "Bills",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
