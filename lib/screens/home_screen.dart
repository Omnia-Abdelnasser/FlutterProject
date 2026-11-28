
import 'package:flutter/material.dart';

import '../data/destinations_data.dart';
import '../models/destination_model.dart';
import '../core/constants/app_colors.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onExploreTap;

  const HomeScreen({
    super.key,
    required this.onExploreTap,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  String _searchQuery = '';

  final Set<int> _savedIds = {};

  // Filter destinations based on search
  List<Destination> get filteredDestinations {
    final query = _searchQuery.trim().toLowerCase();

    if (query.isEmpty) {
      return destinations;
    }

    return destinations.where((destination) {
      return destination.name.toLowerCase().contains(query) ||
          destination.country.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Open destination details
  void openDetails(Destination destination) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            DetailsScreen(destination: destination),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final places = filteredDestinations;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello!',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.secondaryText,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Discover\nthe world',
                        style: TextStyle(
                          fontSize: 27,
                          height: 1.15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),

                  const CircleAvatar(
                    radius: 24,
                    backgroundImage:
                        AssetImage('assets/images/profile.png'),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // Search Field
              TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search destination...',
                  hintStyle: const TextStyle(
                    color: AppColors.secondaryText,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.primary,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 26),

              // Popular Places Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Popular Places',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppColors.blackText,
                    ),
                  ),

                  InkWell(
                    onTap: widget.onExploreTap,
                    borderRadius: BorderRadius.circular(8),
                    child: const Padding(
                      padding: EdgeInsets.all(5),
                      child: Row(
                        children: [
                          Text(
                            'See all',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            Icons.arrow_forward,
                            size: 16,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Destinations Cards
              SizedBox(
                height: 280,
                child: places.isEmpty
                    ? const Center(
                        child: Text('No destinations found.'),
                      )
                    : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: places.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 14),
                        itemBuilder: (context, index) {
                          final destination = places[index];

                          final isSaved =
                              _savedIds.contains(destination.id);

                          return SizedBox(
                            width: 190,
                            child: Material(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: () =>
                                    openDetails(destination),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [

                                    // Image
                                    Expanded(
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          Image.asset(
                                            destination.image,
                                            fit: BoxFit.cover,
                                            errorBuilder: (
                                              context,
                                              error,
                                              stackTrace,
                                            ) {
                                              return Container(
                                                color: Colors.grey.shade200,
                                                alignment: Alignment.center,
                                                child: const Icon(
                                                  Icons
                                                      .image_not_supported,
                                                  size: 36,
                                                ),
                                              );
                                            },
                                          ),

                                          // Bookmark
                                          Positioned(
                                            top: 10,
                                            right: 10,
                                            child: GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  if (isSaved) {
                                                    _savedIds.remove(
                                                      destination.id,
                                                    );
                                                  } else {
                                                    _savedIds.add(
                                                      destination.id,
                                                    );
                                                  }
                                                });
                                              },
                                              child: CircleAvatar(
                                                radius: 18,
                                                backgroundColor:
                                                    Colors.white,
                                                child: Icon(
                                                  isSaved
                                                      ? Icons.bookmark
                                                      : Icons
                                                          .bookmark_border,
                                                  size: 20,
                                                  color:
                                                      AppColors.primary,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Destination Information
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        12,
                                        10,
                                        12,
                                        12,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            destination.name,
                                            maxLines: 1,
                                            overflow:
                                                TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight:
                                                  FontWeight.bold,
                                              color:
                                                  AppColors.blackText,
                                            ),
                                          ),

                                          const SizedBox(height: 4),

                                          Text(
                                            destination.country,
                                            maxLines: 1,
                                            overflow:
                                                TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: AppColors
                                                  .secondaryText,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF0E8),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.lightbulb_outline_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'A little travel tip',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Leave room in your itinerary for the unexpected.',
                              style: TextStyle(
                                fontSize: 12,
                                height: 1.4,
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
