import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/core/constants/app_colors.dart';
import 'package:weather_app/core/constants/app_strings.dart';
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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2E3192), Color(0xFF1BFFFF)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                child: Hero(
                  tag: 'search_bar',
                  child: Material(
                    color: Colors.transparent,
                    child: GlassmorphicContainer(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        controller: _searchController,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: InputDecoration(
                          hintText: AppStrings.searchHint,
                          hintStyle: TextStyle(
                            color: Colors.white.withValues(alpha: 0.6),
                          ),
                          border: InputBorder.none,
                          icon: const Icon(Icons.search, color: Colors.white),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear, color: Colors.white),
                                  onPressed: () {
                                    _searchController.clear();
                                    context.read<SearchProvider>().clearResults();
                                    setState(() {});
                                  },
                                )
                              : null,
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
                  ),
                ),
              ),
              Expanded(
                child: Consumer<SearchProvider>(
                  builder: (context, searchProvider, child) {
                    if (searchProvider.isLoading) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }

                    if (searchProvider.errorMessage != null) {
                      return Center(
                        child: GlassmorphicContainer(
                          margin: const EdgeInsets.all(24),
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            searchProvider.errorMessage!,
                            style: const TextStyle(
                              color: Colors.white,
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
                              const Icon(
                                Icons.search_off,
                                size: 64,
                                color: Colors.white,
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                AppStrings.noResults,
                                style: TextStyle(
                                  color: Colors.white,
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
                      return SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Colors.white,
                                    Colors.blue.shade50,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(24),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withValues(alpha: 0.2),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          AppColors.primary.withValues(alpha: 0.2),
                                          AppColors.primaryLight.withValues(alpha: 0.3),
                                        ],
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.search_rounded,
                                      size: 40,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Search for Cities',
                                    style: TextStyle(
                                      color: AppColors.dark,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Enter at least 3 characters to search',
                                    style: TextStyle(
                                      color: AppColors.dark.withValues(alpha: 0.6),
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
                                      color: AppColors.dark,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextButton.icon(
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        barrierColor: Colors.black.withValues(alpha: 0.5),
                                        builder: (context) => AlertDialog(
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
                                              onPressed: () => Navigator.pop(context),
                                              child: const Text('Cancel'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                searchProvider.clearRecentSearches();
                                                Navigator.pop(context);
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
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.05),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () async {
                                        // Show loading dialog
                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          barrierColor: Colors.black.withValues(alpha: 0.5),
                                          builder: (context) => const Center(
                                            child: CircularProgressIndicator(
                                              color: Colors.white,
                                            ),
                                          ),
                                        );
                                        
                                        // Fetch weather
                                        await context.read<WeatherProvider>().getWeatherByCity(city);
                                        
                                        // Close loading dialog
                                        if (context.mounted) {
                                          Navigator.pop(context);
                                          
                                          // Get weather data
                                          final weatherState = context.read<WeatherProvider>().state;
                                          
                                          if (weatherState.weather != null) {
                                            // Show weather details dialog
                                            await showDialog(
                                              context: context,
                                              barrierDismissible: true,
                                              barrierColor: Colors.black.withValues(alpha: 0.5),
                                              builder: (context) => WeatherDetailsDialog(
                                                weather: weatherState.weather!,
                                              ),
                                            );
                                          } else if (weatherState.errorMessage != null) {
                                            // Show error
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text(weatherState.errorMessage!),
                                                backgroundColor: Colors.red,
                                              ),
                                            );
                                          }
                                        }
                                      },
                                      borderRadius: BorderRadius.circular(16),
                                      child: Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: AppColors.primary.withValues(alpha: 0.1),
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: Icon(
                                                Icons.history_rounded,
                                                color: AppColors.primary,
                                                size: 24,
                                              ),
                                            ),
                                            const SizedBox(width: 16),
                                            Expanded(
                                              child: Text(
                                                city,
                                                style: TextStyle(
                                                  color: AppColors.dark,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.close, size: 18),
                                              color: Colors.grey,
                                              onPressed: () {
                                                searchProvider.removeFromRecentSearches(city);
                                              },
                                            ),
                                            Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: AppColors.primary,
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
                              // Show helpful message when no recent searches
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: AppColors.primary.withValues(alpha: 0.2),
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.info_outline,
                                      color: AppColors.primary,
                                      size: 32,
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Text(
                                        'Your recent searches will appear here',
                                        style: TextStyle(
                                          color: AppColors.dark.withValues(alpha: 0.7),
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
                                    color: Colors.white.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.location_on,
                                    color: Colors.white,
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
                                      
                                      // Show loading dialog
                                      if (!context.mounted) return;
                                      showDialog(
                                        context: context,
                                        barrierDismissible: false,
                                        barrierColor: Colors.black.withValues(alpha: 0.5),
                                        builder: (context) => const Center(
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                          ),
                                        ),
                                      );
                                      
                                      // Fetch weather
                                      await context
                                          .read<WeatherProvider>()
                                          .getWeatherByCity(cityName);
                                      
                                      // Close loading dialog
                                      if (!context.mounted) return;
                                      if (context.mounted) {
                                        Navigator.pop(context);
                                        
                                        // Get weather data
                                        final weatherState = context.read<WeatherProvider>().state;
                                        
                                        if (weatherState.weather != null) {
                                          // Show weather details dialog
                                          await showDialog(
                                            context: context,
                                            barrierDismissible: true,
                                            barrierColor: Colors.black.withValues(alpha: 0.5),
                                            builder: (context) => WeatherDetailsDialog(
                                              weather: weatherState.weather!,
                                            ),
                                          );
                                        } else if (weatherState.errorMessage != null) {
                                          // Show error
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(weatherState.errorMessage!),
                                              backgroundColor: Colors.red,
                                            ),
                                          );
                                        }
                                      }
                                    },
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          cityName,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          state.isNotEmpty
                                              ? '$state, $country'
                                              : country,
                                          style: TextStyle(
                                            color: Colors.white.withValues(alpha: 0.8),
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
                                            color: isFavorite ? Colors.red : Colors.white,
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
                                                  backgroundColor: AppColors.primary,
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
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
