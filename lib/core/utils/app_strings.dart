class AppStrings {
  static const String english = 'English';
  static const String marathi = 'Marathi';

  static Map<String, Map<String, String>> data = {
    english: {
      // Common
      'appName': 'Shivswarajya Marketplace',
      'home': 'Home',
      'categories': 'Categories',
      'cart': 'Cart',
      'profile': 'Profile',

      // Home
      'searchHint': 'Search for products...',
      'exclusiveOffers': 'Exclusive Offers',
      'trendingFiles': 'Trending Files',
      'popularServices': 'Popular Services',
      'viewAll': 'View All',
      'deliverTo': 'Deliver to',

      // Profile
      'myOrders': 'My Orders',
      'paymentMethods': 'Payment Methods',
      'shippingAddress': 'Shipping Address',
      'notifications': 'Notifications',
      'settings': 'Settings',
      'privacySecurity': 'Privacy & Security',
      'supportCenter': 'Support Center',
      'about': 'About',
      'features': 'Features',
      'contact': 'Contact',
      'logout': 'Log Out',
      'changeName': 'Change Name',
      'changePassword': 'Change Password',
      'language': 'Language',
      'account': 'ACCOUNT',
      'preferences': 'PREFERENCES',
      'save': 'Save',
      'cancel': 'Cancel',

      // Cart
      'shoppingCart': 'Shopping Cart',
      'checkout': 'Checkout',
      'total': 'Total',
      'placeOrder': 'Place Order',
    },
    marathi: {
      // Common
      'appName': 'शिवस्वराज्य मार्केटप्लेस',
      'home': 'मुखपृष्ठ',
      'categories': 'श्रेण्या',
      'cart': 'कार्ट',
      'profile': 'प्रोफाइल',

      // Home
      'searchHint': 'उत्पादने शोधा...',
      'exclusiveOffers': 'खास ऑफर',
      'trendingFiles': 'ट्रेंडिंग फाइल्स',
      'popularServices': 'लोकप्रिय सेवा',
      'viewAll': 'सर्व पहा',
      'deliverTo': 'येथे पोहोचवा',

      // Profile
      'myOrders': 'माझ्या ऑर्डर्स',
      'paymentMethods': 'पेमेंट पद्धती',
      'shippingAddress': 'ड डिलिव्हरीचा पत्ता',
      'notifications': 'सूचना',
      'settings': 'सेटिंग्ज',
      'privacySecurity': 'गोपनीयता आणि सुरक्षा',
      'supportCenter': 'मदत केंद्र',
      'about': 'आमच्याबद्दल',
      'features': 'वैशिष्ट्ये',
      'contact': 'संपर्क',
      'logout': 'लॉग आउट',
      'changeName': 'नाव बदला',
      'changePassword': 'पासवर्ड बदला',
      'language': 'भाषा',
      'account': 'खाते',
      'preferences': 'प्राधान्ये',
      'save': 'जतन करा',
      'cancel': 'रद्द करा',

      // Cart
      'shoppingCart': 'शॉपिंग कार्ट',
      'checkout': 'चेकआउट',
      'total': 'एकूण',
      'placeOrder': 'ऑर्डर द्या',
    },
  };

  static String get(String key, String language) {
    return data[language]?[key] ?? data[english]![key] ?? key;
  }
}
