/// Simple navigation service to switch between tabs
class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();

  /// Callback to change tab index
  Function(int)? onTabChange;

  /// Navigate to specific tab
  void navigateToTab(int index) {
    onTabChange?.call(index);
  }

  /// Navigate to Home tab
  void navigateToHome() => navigateToTab(0);

  /// Navigate to Search tab
  void navigateToSearch() => navigateToTab(1);

  /// Navigate to Favorites tab
  void navigateToFavorites() => navigateToTab(2);

  /// Navigate to Settings tab
  void navigateToSettings() => navigateToTab(3);
}
