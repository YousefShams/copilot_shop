// Shared strings that can be used across the app
class AppStrings {
  static const String appName = 'AI Operator Agent';

  static const String homeTitle = 'Home';
  static const String productsTitle = 'Products';
  static const String productsEyebrow = 'THE EVERYDAY EDIT';
  static const String productsHeadline = 'Make room for good finds';
  static const String productsBody =
      'Thoughtful picks for work, home, and wherever you are headed.';
  static String productsCatalogCount(int shown, int total) {
    if (total == 0) return 'No products to explore';
    if (shown >= total) {
      return total == 1 ? '1 product to explore' : '$total products to explore';
    }
    return 'Showing $shown of $total products';
  }
  static const String productDetailsTitle = 'Product details';
  static const String productPriceLabel = 'PRICE';
  static const String productDescriptionTitle = 'About this item';
  static const String productSearchHint = 'Search products';
  static const String clearProductSearch = 'Clear search';
  static const String productsNoResultsTitle = 'No matches found';
  static const String productsNoResults =
      'Try another name or a shorter search.';
  static const String productsEmptyTitle = 'Nothing to show yet';
  static const String productsLoadFailure = 'Could not load products.';
  static const String productsLoading = 'Finding your products...';
  static const String homeBody = 'Welcome to AI Operator Agent.';
  static const String homeAgentDescription = 'Execute app actions with AI.';
  static const String profileTitle = 'Profile';
  static const String profileBody = 'Your profile and account details.';
  static const String profileNameLabel = 'Name';
  static const String profileNameHint = 'Enter your name';
  static const String profileSaveName = 'Save name';
  static const String profileSavedName = 'Saved as';
  static const String profileEmailLabel = 'Email address';
  static const String profileEmailHint = 'Enter your email address';
  static const String profileSaveEmail = 'Save email';
  static const String profileSavedEmail = 'Email saved';
  static const String profileDateOfBirthLabel = 'Date of birth';
  static const String profileChooseDateOfBirth = 'Choose date of birth';
  static const String profileClearDateOfBirth = 'Clear date';
  static const String profileNoDateOfBirth = 'No date selected';

  static const String settingsTitle = 'Settings';
  static const String settingsBody = 'App preferences and configuration.';
  static const String darkModeTitle = 'Dark mode';
  static const String darkModeSubtitle =
      'Use a dark appearance across the app.';
  static const String notificationsTitle = 'Enable notifications';
  static const String notificationsSubtitle =
      'Save your notification preference for this app.';
  static const String measurementUnitTitle = 'Preferred units';
  static const String metricUnit = 'Metric';
  static const String imperialUnit = 'Imperial';

  static const String goToAgent = 'Agent';

  static const String agentMessageHint = 'Type your message...';
  static const String agentMessageHintSecondary = 'Talk to your agent';

  static const String speechTapToSpeak = 'Tap to start speaking';
  static const String speechListening = 'Listening...';
  static const String speechProcessing = 'Processing speech...';
  static const String speechUnavailable = 'Speech recognition unavailable';
  static const String speechPermissionDenied =
      'Microphone access is required for speech input. Enable it in Settings.';
  static const String speechNoConnection =
      'Speech recognition needs a network connection';
  static const String speechNoSpeechDetected = 'No speech detected';
  static const String speechErrorGeneric = 'Speech recognition failed';
}
