/// Central icon asset paths for the WeTwo app.
/// All icon paths are organized by category for easy reference.

class AppIcons {
  AppIcons._();

  // ============== BASE PATHS ==============
  static const String _basePath = 'assets/icons';
  static const String _goalsPath = '$_basePath/goals';
  static const String _billsPath = '$_basePath/bills';
  static const String _merchantsPath = '$_basePath/merchants';
  static const String _otherPath = '$_basePath/other';

  // ============== GOAL ICONS ==============
  static const String goalCheers = '$_goalsPath/cheers_icon.svg';
  static const String goalHome = '$_goalsPath/home_icon.svg';
  static const String goalPiggyBank = '$_goalsPath/piggy_bank_icon.svg';
  //   static const String goalTarget = '$_goalsPath/target_icon.png';
  static const String goalIcon = 'assets/goals.svg';

  // ============== BILL ICONS ==============
  static const String billAirtel = '$_billsPath/airtel_logo.svg';
  static const String billCrunchyroll = '$_billsPath/crunchyroll_logo.svg';
  static const String billGroupPeople = '$_billsPath/group_of_ppl_icon.svg';
  static const String billMetroHyd = '$_billsPath/metro_hyd_logo.svg';
  static const String billNetflix = '$_billsPath/netflix_logo.svg';
  static const String billPvr = '$_billsPath/pvr_logo.svg';
  static const String billThunder = '$_billsPath/thunder_icon.svg';
  static const String billWaterDrop = '$_billsPath/water_drop_icon.svg';
  static const String billYoutube = '$_billsPath/youtube_logo.svg';

  // ============== MERCHANT ICONS (PNG) ==============
  //   static const String merchantApple = '$_merchantsPath/apple_logo.png';
  //   static const String categoryShoppingBag =
  //       '$_merchantsPath/california_burrito_color.png';
  //   static const String merchantCrunchyroll =
  //       '$_merchantsPath/crunchyroll_color.png';
  static const String google = '$_merchantsPath/google_logo.svg';
  //   static const String merchantHm = '$_merchantsPath/h_and_m_color.png';
  //   static const String merchantMcdonalds = '$_merchantsPath/mcdonalds_color.png';
  //   static const String merchantMetroHyd = '$_merchantsPath/metro_hyd_color.png';
  //   static const String merchantNetflix = '$_merchantsPath/netflix_color.png';
  //   static const String merchantPvr = '$_merchantsPath/pvr_color.png';
  //   static const String merchantSwiggy = '$_merchantsPath/swiggy_color.png';
  //   static const String merchantYoutube = '$_merchantsPath/youtube_color.png';

  // ============== MERCHANT ICONS (PNG - for better rendering) ==============
  //   static const String pngNetflix = 'assets/netflix.png';
  //   static const String pngAirtel = 'assets/airtel.png';
  //   static const String pngHm = 'assets/hnm.png';
  //   static const String pngRent = 'assets/rent.png';
  //   static const String pngWater = 'assets/water.png';

  // ============== CATEGORY ICONS ==============
  // NOTE: Many original assets were missing. Mapped to available alternatives as placeholders.

  static const String categoryAirplane =
      '$_otherPath/send_icon.svg'; // Fallback (or dashboard)
  static const String categoryBeer = '$_goalsPath/cheers_icon.svg'; // Fallback
  static const String categoryBrowser =
      '$_otherPath/desktop_icon.svg'; // Fallback
  static const String categoryBuilding = '$_otherPath/home.svg'; // Fallback

  // Transport -> using Metro logo as placeholder
  static const String categoryBus = '$_billsPath/metro_hyd_logo.svg';

  static const String categoryCoffee =
      '$_goalsPath/cheers_icon.svg'; // Fallback
  static const String categoryController =
      '$_otherPath/dashboard_layout_icon.svg'; // Fallback
  static const String categoryDelete = '$_otherPath/delete_icon.svg';
  static const String categoryFirstAid =
      '$_otherPath/shield_icon.svg'; // Fallback
  static const String categoryFuel = '$_otherPath/fire_icon.svg'; // Fallback
  static const String categoryGasStation =
      '$_otherPath/fire_icon.svg'; // Fallback
  static const String categoryHouse = '$_otherPath/home.svg';

  // Entertainment -> using PVR logo as placeholder
  static const String categoryMovie = '$_billsPath/pvr_logo.svg';

  static const String categoryPizza =
      '$_basePath/categories/pizza_slice_icon.svg';

  // Shopping -> using Cashier Tag
  static const String categoryShoppingBag = '$_otherPath/cashier_tag_icon.svg';
  static const String categoryShoppingCart = '$_otherPath/cashier_tag_icon.svg';

  static const String categorySoftDrinks =
      '$_goalsPath/cheers_icon.svg'; // Fallback
  static const String categoryWheat = '$_otherPath/star_icon.svg'; // Fallback
  static const String categoryWrench =
      '$_otherPath/settings_icon.svg'; // Placeholder

  static const String categoryEntertainment =
      '$_billsPath/pvr_logo.svg'; // Placeholder

  // ============== UI/OTHER ICONS ==============
  // Navigation & Actions
  static const String chevronDown = '$_otherPath/chevron_down_icon.svg';
  static const String chevronUp = '$_otherPath/chevron_up_icon.svg';
  static const String chevronLeft = '$_otherPath/chevron_left_icon.svg';
  static const String chevronRight = '$_otherPath/chevron_right_icon.svg';
  static const String arrowRight = '$_otherPath/arrow_right_lg.svg';
  static const String hamburgerMenu = '$_otherPath/hamburger_menu.svg';
  static const String cross = '$_otherPath/cross_icon.svg';
  static const String dotsVertical = '$_otherPath/3_dots_vertical_icon.svg';

  // User & Profile
  static const String user = '$_otherPath/user.svg';
  static const String userCircle = '$_otherPath/user_circle.svg';
  static const String userEdit = '$_otherPath/user_edit_icon.svg';
  static const String userRemove = '$_otherPath/user_remove_icon.svg';
  static const String users2 = '$_otherPath/2_users_icon.svg';

  // Actions
  static const String edit = '$_otherPath/edit_icon.svg';
  static const String delete = '$_otherPath/delete_icon.svg';
  static const String share = '$_otherPath/share_icon.svg';
  static const String filter = '$_otherPath/filter_icon.svg';
  static const String search = '$_otherPath/search_icon.svg';
  static const String upload = '$_otherPath/upload_icon.svg';
  static const String logout = '$_otherPath/logout_icon.svg';
  static const String tick = '$_otherPath/tick_icon.svg';

  // Media & Camera
  static const String camera = '$_otherPath/camera_icon.svg';
  static const String gallery = '$_otherPath/gallery_icon.svg';

  // Notifications & Alerts
  static const String notification = '$_otherPath/notification_icon.svg';
  static const String notificationAlert =
      '$_otherPath/notification_alert_icon.svg';
  static const String bellRing = '$_otherPath/bell_ring_icon.svg';
  static const String calendarWarning = '$_otherPath/calendar_warning.svg';
  static const String circleWarning = '$_otherPath/circle_warning_icon.svg';
  static const String infoCircle = '$_otherPath/info_circle_icon.svg';

  // Finance & Money
  static const String wallet = '$_otherPath/wallet_icon.svg';
  static const String budget = '$_otherPath/budget_icon.svg';
  static const String cashStack = '$_otherPath/cash_stack_icon.svg';
  static const String cashierTag = '$_otherPath/cashier_tag_icon.svg';
  static const String coinStack = '$_otherPath/coin_stack_icon.svg';
  static const String moneyBagHeld = '$_otherPath/money_bag_held_icon.svg';
  static const String piggyBank = '$_otherPath/piggy_bank_icon.svg';
  static const String piggyBankSaving = '$_otherPath/piggy_bank.svg';
  static const String piggyCoinDrop = '$_otherPath/piggy_coin_drop_icon.svg';
  static const String receipt = '$_otherPath/reciept.svg';

  // Charts & Stats
  static const String chart = '$_otherPath/chart_icon.svg';
  static const String graphIncrease = '$_otherPath/graph_increase_icon.svg';
  static const String trendingUp = '$_otherPath/trending_up.svg';
  static const String dashboardLayout = '$_otherPath/dashboard_layout_icon.svg';

  // Settings & Security
  static const String settings = '$_otherPath/settings_icon.svg';
  static const String shield = '$_otherPath/shield_icon.svg';
  static const String shieldTick = '$_otherPath/shield_tick_icon.svg';
  static const String lock = '$_otherPath/lock_icon.svg';
  static const String key = '$_otherPath/key_icon.svg';
  static const String faceId = '$_otherPath/face_id_icon.svg';

  // Misc
  static const String home = '$_otherPath/home.svg';
  static const String star = '$_otherPath/star_icon.svg';
  static const String medal = '$_otherPath/medal_icon.svg';
  static const String fire = '$_otherPath/fire_icon.svg';
  static const String engagementRing = '$_otherPath/engagement_ring_icon.svg';
  //   static const String budgetStreakFire =
  //       '$_otherPath/budget_streak_fire_final.png';
  //   static const String fireIcon = 'assets/firee.png';
  static const String savingStreakPiggy = '$_otherPath/saving_streak_piggy.svg';
  static const String help = '$_otherPath/help_icon.svg';
  static const String blog = '$_otherPath/blog_icon.svg';
  static const String checklist = '$_otherPath/checklist_icon.svg';
  static const String calculator = '$_otherPath/calculator_icon.svg';
  static const String fileDock = '$_otherPath/file_dock_icon.svg';
  static const String mailOpen = '$_otherPath/mail_open_icon.svg';
  static const String pause = '$_otherPath/pause_icon.svg';
  static const String phone = '$_otherPath/phone_icon.svg';
  static const String phoneNotification =
      '$_otherPath/phone_notification_icon.svg';
  static const String timeReset = '$_otherPath/time_reset_icon.svg';
  static const String watch = '$_otherPath/watch_icon.svg';
  static const String workflowMilestones =
      '$_otherPath/workflow_milestones_icon.svg';
  static const String whatsapp = '$_otherPath/whatsapp.svg';
  static const String moreDetailsBox = 'assets/More_details_box.svg';

  // Devices
  static const String desktop = '$_otherPath/desktop_icon.svg';
  static const String devices = '$_otherPath/devices_icon.svg';
  static const String mobileDevice = '$_otherPath/mobile_device_icon.svg';

  // ============== LEGACY PATHS (for backward compatibility) ==============
  // These map old asset paths to new ones
  static const String legacyCheers = goalCheers;
  static const String legacyHome = categoryHouse;
  static const String legacyPizza = categoryPizza;
  static const String legacyBag = categoryShoppingBag;
  static const String legacyFilter = filter;
}
