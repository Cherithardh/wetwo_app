# Implementation Plan - Dynamic Bill Logo Assignment

**Goal**: Automatically assign the correct SVG logo to a bill based on user input.

---

## Strategy Overview

Create a **`MerchantIconHelper`** class with **prioritized two-tier matching**:

1.  **Tier 1 (Brands)**: Contains match for known brand names (Netflix, Spotify, Jio, etc.)
2.  **Tier 2 (Categories)**: Contains match for utility/category keywords (electricity, gym, rent, etc.)
3.  **Fallback**: Return a generic bill icon if no match found

> [!NOTE]
> Asset paths below are **placeholders**. Final paths will be provided before implementation.

---

## Asset Maps

### Tier 1: Brands (Checked First)
```dart
static const Map<String, String> _brandLogos = {
  'netflix': '<path_to_netflix_svg>',
  'spotify': '<path_to_spotify_svg>',
  'amazon': '<path_to_amazon_svg>',
  'zomato': '<path_to_zomato_svg>',
  'swiggy': '<path_to_swiggy_svg>',
  'jio': '<path_to_jio_svg>',
  'airtel': '<path_to_airtel_svg>',
  // More brands as needed...
};
```

### Tier 2: Categories (Checked Second)
Uses `List<MapEntry>` to preserve iteration order.
```dart
static const List<MapEntry<String, String>> _categoryKeywords = [
  // Electricity
  MapEntry('electricity', '<path_to_electricity_svg>'),
  MapEntry('bescom', '<path_to_electricity_svg>'),
  
  // Water
  MapEntry('water', '<path_to_water_svg>'),
  
  // Housing
  MapEntry('maintenance', '<path_to_maintenance_svg>'),
  MapEntry('society', '<path_to_maintenance_svg>'),
  MapEntry('rent', '<path_to_rent_svg>'),
  
  // Lifestyle
  MapEntry('internet', '<path_to_internet_svg>'),
  MapEntry('broadband', '<path_to_internet_svg>'),
  MapEntry('gym', '<path_to_gym_svg>'),
  MapEntry('fitness', '<path_to_gym_svg>'),
];
```

### Fallback
```dart
static const String _fallbackIcon = '<path_to_generic_bill_svg>';
```

---

## Resolution Logic

```dart
static String getIconForName(String billName) {
  final normalized = billName.toLowerCase().trim();
  
  // Step 1: Check Brands (priority)
  for (final brand in _brandLogos.keys) {
    if (normalized.contains(brand)) {
      return _brandLogos[brand]!;
    }
  }
  
  // Step 2: Check Categories (in order)
  for (final entry in _categoryKeywords) {
    if (normalized.contains(entry.key)) {
      return entry.value;
    }
  }
  
  // Step 3: Fallback
  return _fallbackIcon;
}
```

---

## Proposed Files

| Action | Path |
|--------|------|
| **[NEW]** | `lib/utils/merchant_icon_helper.dart` |

---

## Integration

Replace hardcoded `logoPath` in `home_screen.dart`:
```dart
logoPath: MerchantIconHelper.getIconForName(bill.name),
```

---

## Verification Plan

| Test Input | Expected Result |
|------------|-----------------|
| `"Netflix"` | Brand: netflix.svg |
| `"gym"` | Category: gym.svg |
| `"Bangalore Electricity Bill"` | Category: electricity.svg |
| `"Random Unknown Bill"` | Fallback: generic.svg |
