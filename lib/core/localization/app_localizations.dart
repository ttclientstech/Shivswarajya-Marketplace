class AppLocalizations {
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Bottom Navigation
      'home': 'Home',
      'categories': 'Categories',
      'cart': 'Cart',
      'profile': 'Profile',

      // Home Page
      'search_products': 'Search products...',
      'featured_products': 'Featured Products',

      // Categories Page
      'all_categories': 'All Categories',

      // Cart Page
      'my_cart': 'My Cart',
      'your_cart_is_empty': 'Your cart is empty',
      'start_shopping': 'Start Shopping',
      'total': 'Total',
      'checkout_next': 'Checkout Next',

      // Product Details
      'details': 'Details',
      'add_to_cart': 'Add to Cart',
      'description': 'Description',
      'sold_by': 'Sold by',
      'stock_available': 'Stock Available',
      'rating': 'Rating',
      'no_description_available': 'No description available for this product.',

      // Profile Page
      'my_profile': 'My Profile',
      'my_orders': 'My Orders',
      'my_addresses': 'My Addresses',
      'settings': 'Settings',
      'logout': 'Logout',

      // Settings Page
      'account': 'ACCOUNT',
      'preferences': 'PREFERENCES',
      'change_name': 'Change Name',
      'notifications': 'Notifications',
      'language': 'Language',

      // Orders Page
      'orders': 'Orders',
      'no_orders_yet': 'No orders yet',
      'start_shopping_to_see_orders': 'Start shopping to see your orders here',
      'order_number': 'Order',
      'items': 'items',
      'view_details': 'View Details',

      // Address Page
      'addresses': 'Addresses',
      'select_address': 'Select Address',
      'add_new_address': 'Add New Address',
      'no_addresses_found': 'No addresses found.',

      // Common
      'cancel': 'Cancel',
      'save': 'Save',
      'update': 'Update',
      'delete': 'Delete',
      'edit': 'Edit',
      'yes': 'Yes',
      'no': 'No',
      'ok': 'OK',
      'error': 'Error',
      'success': 'Success',
    },
    'mr': {
      // Bottom Navigation
      'home': 'मुख्यपृष्ठ',
      'categories': 'श्रेण्या',
      'cart': 'कार्ट',
      'profile': 'प्रोफाइल',

      // Home Page
      'search_products': 'उत्पादने शोधा...',
      'featured_products': 'वैशिष्ट्यीकृत उत्पादने',

      // Categories Page
      'all_categories': 'सर्व श्रेण्या',

      // Cart Page
      'my_cart': 'माझी कार्ट',
      'your_cart_is_empty': 'तुमची कार्ट रिकामी आहे',
      'start_shopping': 'खरेदी सुरू करा',
      'total': 'एकूण',
      'checkout_next': 'पुढे जा',

      // Product Details
      'details': 'तपशील',
      'add_to_cart': 'कार्टमध्ये जोडा',
      'description': 'वर्णन',
      'sold_by': 'विक्रेता',
      'stock_available': 'उपलब्ध स्टॉक',
      'rating': 'रेटिंग',
      'no_description_available': 'या उत्पादनासाठी वर्णन उपलब्ध नाही.',

      // Profile Page
      'my_profile': 'माझे प्रोफाइल',
      'my_orders': 'माझे ऑर्डर',
      'my_addresses': 'माझे पत्ते',
      'settings': 'सेटिंग्ज',
      'logout': 'लॉगआउट',

      // Settings Page
      'account': 'खाते',
      'preferences': 'प्राधान्ये',
      'change_name': 'नाव बदला',
      'notifications': 'सूचना',
      'language': 'भाषा',

      // Orders Page
      'orders': 'ऑर्डर',
      'no_orders_yet': 'अद्याप ऑर्डर नाहीत',
      'start_shopping_to_see_orders':
          'तुमचे ऑर्डर येथे पाहण्यासाठी खरेदी सुरू करा',
      'order_number': 'ऑर्डर',
      'items': 'वस्तू',
      'view_details': 'तपशील पहा',

      // Address Page
      'addresses': 'पत्ते',
      'select_address': 'पत्ता निवडा',
      'add_new_address': 'नवीन पत्ता जोडा',
      'no_addresses_found': 'पत्ते सापडले नाहीत.',

      // Common
      'cancel': 'रद्द करा',
      'save': 'जतन करा',
      'update': 'अद्यतनित करा',
      'delete': 'हटवा',
      'edit': 'संपादित करा',
      'yes': 'होय',
      'no': 'नाही',
      'ok': 'ठीक आहे',
      'error': 'त्रुटी',
      'success': 'यशस्वी',
    },
  };

  final String languageCode;

  AppLocalizations(this.languageCode);

  static AppLocalizations of(String? language) {
    final code = language == 'Marathi' ? 'mr' : 'en';
    return AppLocalizations(code);
  }

  String translate(String key) {
    return _localizedValues[languageCode]?[key] ?? key;
  }

  // Convenience getters
  String get home => translate('home');
  String get categories => translate('categories');
  String get cart => translate('cart');
  String get profile => translate('profile');
  String get searchProducts => translate('search_products');
  String get featuredProducts => translate('featured_products');
  String get allCategories => translate('all_categories');
  String get myCart => translate('my_cart');
  String get yourCartIsEmpty => translate('your_cart_is_empty');
  String get startShopping => translate('start_shopping');
  String get total => translate('total');
  String get checkoutNext => translate('checkout_next');
  String get details => translate('details');
  String get addToCart => translate('add_to_cart');
  String get description => translate('description');
  String get soldBy => translate('sold_by');
  String get stockAvailable => translate('stock_available');
  String get rating => translate('rating');
  String get noDescriptionAvailable => translate('no_description_available');
  String get myProfile => translate('my_profile');
  String get myOrders => translate('my_orders');
  String get myAddresses => translate('my_addresses');
  String get settings => translate('settings');
  String get logout => translate('logout');
  String get account => translate('account');
  String get preferences => translate('preferences');
  String get changeName => translate('change_name');
  String get notifications => translate('notifications');
  String get language => translate('language');
  String get orders => translate('orders');
  String get noOrdersYet => translate('no_orders_yet');
  String get startShoppingToSeeOrders =>
      translate('start_shopping_to_see_orders');
  String get orderNumber => translate('order_number');
  String get items => translate('items');
  String get viewDetails => translate('view_details');
  String get addresses => translate('addresses');
  String get selectAddress => translate('select_address');
  String get addNewAddress => translate('add_new_address');
  String get noAddressesFound => translate('no_addresses_found');
}
