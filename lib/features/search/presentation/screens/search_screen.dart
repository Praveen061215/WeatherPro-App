import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/core/constants/app_colors.dart';
import 'package:weather_app/core/constants/app_strings.dart';
import 'package:weather_app/core/utils/time_based_theme.dart';
import 'package:weather_app/core/widgets/glassmorphic_container.dart';
import 'package:weather_app/features/favorites/data/models/favorite_city_model.dart';
import 'package:weather_app/features/favorites/presentation/providers/favorites_provider.dart';
import 'package:weather_app/features/search/presentation/providers/search_provider.dart';
import 'package:weather_app/features/weather/presentation/providers/weather_provider.dart';
import 'package:weather_app/features/weather/presentation/widgets/weather_details_dialog.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isLoadingWeather = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _handleCityTap(String cityName) async {
    if (_isLoadingWeather) return;

    setState(() {
      _isLoadingWeather = true;
    });

    try {
      // Fetch weather
      await context.read<WeatherProvider>().getWeatherByCity(cityName);

      if (!mounted) return;

      // Get weather data
      final weatherState = context.read<WeatherProvider>().state;

      setState(() {
        _isLoadingWeather = false;
      });

      if (weatherState.weather != null) {
        // Show weather details dialog
        await showDialog(
          context: context,
          barrierDismissible: true,
          barrierColor: Colors.black54,
          builder: (dialogContext) => WeatherDetailsDialog(
            weather: weatherState.weather!,
          ),
        );
      } else if (weatherState.errorMessage != null) {
        // Show error
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(weatherState.errorMessage!),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingWeather = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main content
          Container(
            decoration: BoxDecoration(
              gradient: TimeBasedTheme.getTimeBasedGradient(),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Search bar
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFF7B68EE), // Purple background
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 16),
                          Icon(
                            Icons.search,
                            color: TimeBasedTheme.isDaytime() ? const Color(0xFF1A237E) : Colors.white,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              cursorColor: TimeBasedTheme.isDaytime() ? const Color(0xFF1A237E) : Colors.white,
                              style: TextStyle(
                                color: TimeBasedTheme.isDaytime() ? const Color(0xFF1A237E) : Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                              decoration: InputDecoration(
                                hintText: AppStrings.searchHint,
                                hintStyle: TextStyle(
                                  color: TimeBasedTheme.isDaytime() 
                                      ? const Color(0xFF3949AB).withValues(alpha: 0.7)
                                      : Colors.white.withValues(alpha: 0.7),
                                ),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                                filled: false,
                              ),
                              onChanged: (value) {
                                setState(() {});
                                if (value.length >= 3) {
                                  context.read<SearchProvider>().searchCities(value);
                                } else {
                                  context.read<SearchProvider>().clearResults();
                                }
                              },
                            ),
                          ),
                          if (_searchController.text.isNotEmpty)
                            IconButton(
                              icon: Icon(
                                Icons.clear,
                                color: TimeBasedTheme.isDaytime() ? const Color(0xFF1A237E) : Colors.white,
                                size: 20,
                              ),
                              onPressed: () {
                                _searchController.clear();
                                context.read<SearchProvider>().clearResults();
                                setState(() {});
                              },
                            )
                          else
                            const SizedBox(width: 12),
                        ],
                      ),
                    ),
                  ),
                  // Search results
                  Expanded(
                    child: Consumer<SearchProvider>(
                      builder: (context, searchProvider, child) {
                        if (searchProvider.isLoading) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: TimeBasedTheme.getAccentColor(),
                            ),
                          );
                        }

                        if (searchProvider.errorMessage != null) {
                          return Center(
                            child: GlassmorphicContainer(
                              margin: const EdgeInsets.all(24),
                              padding: const EdgeInsets.all(24),
                              child: Text(
                                searchProvider.errorMessage!,
                                style: TextStyle(
                                  color: TimeBasedTheme.getPrimaryTextColor(),
                                  fontSize: 16,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          );
                        }

                        if (searchProvider.searchResults.isEmpty &&
                            _searchController.text.length >= 3) {
                          return Center(
                            child: GlassmorphicContainer(
                              margin: const EdgeInsets.all(24),
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.search_off,
                                    size: 64,
                                    color: TimeBasedTheme.getSecondaryTextColor(),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    AppStrings.noResults,
                                    style: TextStyle(
                                      color: TimeBasedTheme.getPrimaryTextColor(),
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        if (searchProvider.searchResults.isEmpty) {
                          return _buildEmptyState(searchProvider);
                        }

                        return _buildSearchResults(searchProvider);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Loading overlay
          if (_isLoadingWeather)
            Container(
              color: Colors.black54,
              child: Center(
                child: CircularProgressIndicator(
                  color: TimeBasedTheme.getAccentColor(),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(SearchProvider searchProvider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          GlassmorphicContainer(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: TimeBasedTheme.getAccentColor().withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.search_rounded,
                    size: 40,
                    color: TimeBasedTheme.isDaytime() 
                        ? const Color.fromARGB(255, 43, 5, 118) // Bright purple for day
                        : const Color.fromARGB(255, 218, 210, 228),  // Light purple for night
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Search for Cities',
                  style: TextStyle(
                    color: TimeBasedTheme.getPrimaryTextColor(),
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Enter at least 3 characters to search',
                  style: TextStyle(
                    color: TimeBasedTheme.getSecondaryTextColor(),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Recent Searches Section
          if (searchProvider.recentSearches.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Searches',
                  style: TextStyle(
                    color: TimeBasedTheme.getPrimaryTextColor(),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      barrierColor: Colors.black54,
                      builder: (dialogContext) => AlertDialog(
                        backgroundColor: AppColors.dark,
                        title: const Text(
                          'Clear History',
                          style: TextStyle(color: Colors.white),
                        ),
                        content: const Text(
                          'Are you sure you want to clear all recent searches?',
                          style: TextStyle(color: Colors.white70),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              searchProvider.clearRecentSearches();
                              Navigator.pop(dialogContext);
                            },
                            child: const Text(
                              'Clear',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text('Clear'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...searchProvider.recentSearches.take(10).map((city) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: GlassmorphicContainer(
                  borderRadius: 16,
                  padding: EdgeInsets.zero,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () async {
                        await _handleCityTap(city);
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: TimeBasedTheme.getAccentColor().withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.history_rounded,
                                color: TimeBasedTheme.isDaytime() 
                                    ? const Color.fromARGB(255, 43, 5, 118)  // Bright purple for day
                                    : const Color.fromRGBO(196, 190, 208, 1),  // Light purple for night
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                city,
                                style: TextStyle(
                                  color: TimeBasedTheme.getPrimaryTextColor(),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, size: 18),
                              color: TimeBasedTheme.isDaytime() 
                                  ? const Color.fromARGB(255, 216, 203, 244)  // Bright purple for day
                                  : const Color(0xFFB39DDB),  // Light purple for night
                              onPressed: () {
                                searchProvider.removeFromRecentSearches(city);
                              },
                            ),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: TimeBasedTheme.isDaytime() 
                                  ? const Color.fromARGB(255, 46, 6, 126)  // Bright purple for day
                                  : const Color(0xFFB39DDB),  // Light purple for night
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ] else ...[
            GlassmorphicContainer(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: TimeBasedTheme.isDaytime() 
                        ? const Color.fromARGB(255, 50, 13, 125)  // Bright purple for day
                        : const Color(0xFFB39DDB),  // Light purple for night
                    size: 32,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'Your recent searches will appear here',
                      style: TextStyle(
                        color: TimeBasedTheme.getSecondaryTextColor(),
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSearchResults(SearchProvider searchProvider) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: searchProvider.searchResults.length,
      itemBuilder: (context, index) {
        final city = searchProvider.searchResults[index];
        final cityName = city['name'] ?? '';
        final country = city['country'] ?? '';
        final state = city['state'] ?? '';
        final lat = city['lat'] ?? 0.0;
        final lon = city['lon'] ?? 0.0;

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GlassmorphicContainer(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Location Icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: TimeBasedTheme.getAccentColor().withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.location_on,
                    color: TimeBasedTheme.isDaytime() 
                        ? const Color(0xFF5E35B1)  // Bright purple for day
                        : const Color(0xFFB39DDB),  // Light purple for night
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                // City Info
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      // Add to recent searches
                      await searchProvider.addToRecentSearches(cityName);
                      // Handle city tap
                      await _handleCityTap(cityName);
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cityName,
                          style: TextStyle(
                            color: TimeBasedTheme.getPrimaryTextColor(),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          state.isNotEmpty ? '$state, $country' : country,
                          style: TextStyle(
                            color: TimeBasedTheme.getSecondaryTextColor(),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Favorite Button
                Consumer<FavoritesProvider>(
                  builder: (context, favProvider, child) {
                    return FutureBuilder<bool>(
                      future: favProvider.isFavorite(cityName),
                      builder: (context, snapshot) {
                        final isFavorite = snapshot.data ?? false;
                        return IconButton(
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite 
                                ? Colors.red 
                                : (TimeBasedTheme.isDaytime() 
                                    ? const Color(0xFF5E35B1)  // Bright purple for day
                                    : const Color(0xFFB39DDB)),  // Light purple for night
                            size: 28,
                          ),
                          onPressed: () async {
                            final cityModel = FavoriteCityModel(
                              cityName: cityName,
                              country: country,
                              lat: lat,
                              lon: lon,
                              addedAt: DateTime.now(),
                            );
                            await favProvider.toggleFavorite(cityModel);
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    isFavorite
                                        ? 'Removed from favorites'
                                        : 'Added to favorites',
                                  ),
                                  duration: const Duration(seconds: 2),
                                  backgroundColor: TimeBasedTheme.getAccentColor(),
                                ),
                              );
                            }
                          },
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
