import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/home_data_model.dart';
import '../providers/home_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;
  final FocusNode _searchFocusNode = FocusNode();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Fetch data after the widget is built to avoid errors
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<HomeProvider>(context, listen: false).fetchHomeData();
    });
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Dismiss keyboard when tapping outside input fields
      body: GestureDetector(
        onTap: _searchFocusNode.unfocus,
        child: Consumer<HomeProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF5D3FD3)),
              );
            }

            if (provider.errorMessage != null) {
              return Center(child: Text(provider.errorMessage!));
            }

            if (provider.homeData == null) {
              return const Center(child: Text("No data available"));
            }

            final data = provider.homeData!;

            return SafeArea(
              child: RefreshIndicator(
                onRefresh: () => provider.fetchHomeData(),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(data.header),
                      const SizedBox(height: 20),
                      _buildSearchBar(data.header?.searchPlaceholder),
                      const SizedBox(height: 24),
                      _buildSectionHeader(
                        "Continue Watching",
                        data.continueWatching?.viewAllLink,
                      ),
                      const SizedBox(height: 16),
                      _buildContinueWatchingList(data.continueWatching),
                      const SizedBox(height: 35),
                      _buildSectionHeader(
                        "Choose a Yoga Category",
                        data.yogaCategories?.viewAllLink,
                      ),
                      const SizedBox(height: 16),
                      _buildCategoryGrid(data.yogaCategories),
                      const SizedBox(height: 24),
                      _buildSectionHeader(
                        "Popular Videos",
                        data.popularVideos?.seeAllLink,
                      ),
                      const SizedBox(height: 16),
                      _buildPopularVideoList(data.popularVideos),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // --- Helper Widgets ---

  Widget _buildHeader(Header? header) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              // Extract "Good Morning" from "Good Morning, User"
              header?.greeting!.split(",").first.trim() ?? "Good Morning",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
            const SizedBox(height: 3),
            Text(
              // Extract "User" from "Good Morning, User"
              header?.greeting!.split(",").last.trim() ?? "User",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        CircleAvatar(
          backgroundColor: Colors.grey.shade200,
          radius: 23,
          child: Badge(
            isLabelVisible: header!.notificationCount! > 0,
            smallSize: 8,
            backgroundColor: Colors.red.shade600,
            child: const Icon(
              Icons.notifications_none_outlined,
              size: 26,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar(String? placeholder) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            focusNode: _searchFocusNode,
            controller: _searchController,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(35),
                borderSide: BorderSide(color: Colors.grey.shade200),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(35),
                borderSide: BorderSide(color: Colors.grey.shade200),
              ),
              filled: true,
              fillColor: Colors.grey.shade100,
              hintText: placeholder ?? "Search here...",
              prefixIcon: Icon(Icons.search, color: Colors.grey.shade700),
              contentPadding: const EdgeInsets.symmetric(vertical: 13),
            ),
            keyboardType: TextInputType.text,
          ),
        ),
        const SizedBox(width: 17),
        Container(
          height: 52,
          width: 52,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: const Icon(Icons.tune, color: Colors.black),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String? link) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        if (link != null)
          Text(
            "View all",
            style: TextStyle(color: Colors.grey.shade800, fontSize: 14),
          ),
      ],
    );
  }

  Widget _buildContinueWatchingList(ContinueWatching? data) {
    if (data == null) return const SizedBox();

    List<WatchItem> items = [];
    if (data.current != null) items.add(data.current!);
    if (data.next != null) items.add(data.next!);

    return SizedBox(
      height: 300,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final item = items[index];
          return Container(
            width: 320,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.black26, width: 2),
              image: DecorationImage(
                image: NetworkImage(item.imageUrl ?? ""),
                fit: BoxFit.cover,
              ),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title ?? "",
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: (item.tags ?? []).map((tag) {
                    return Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 6,
                      ),
                      // Added semi-transparent background for readability
                      decoration: BoxDecoration(
                        color: Colors.black.withAlpha(150),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        tag,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryGrid(YogaCategories? data) {
    if (data?.list == null || data!.list!.isEmpty) return const SizedBox();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: data.list!.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 15,
        mainAxisSpacing: 17,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        final category = data.list![index];
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.grey,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                category.name ?? "",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text(
                "${category.workouts} Workouts",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
              if (category.iconUrl != null)
                Image.network(
                  category.iconUrl!,
                  height: 55,
                  width: 55,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.sports_gymnastics,
                    color: Color(0xFF5D3FD3),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPopularVideoList(PopularVideos? data) {
    if (data?.list == null) return const SizedBox();

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: data!.list!.length,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final video = data.list![index];
        return Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: NetworkImage(video.thumbnailUrl ?? ""),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title ?? "",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildStatIcon(
                        Icons.local_fire_department_outlined,
                        "${video.stats?.kcal} kcal",
                      ),
                      const SizedBox(width: 12),
                      _buildStatIcon(
                        Icons.access_time,
                        "${video.stats?.durationMin} min",
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    video.details ?? "",
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatIcon(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.blueAccent),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      currentIndex: _navIndex,
      onTap: (value) => setState(() => _navIndex = value),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF5D3FD3),
      unselectedItemColor: Colors.grey,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      iconSize: 30,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(
          icon: Icon(Icons.show_chart_outlined),
          label: 'Heart',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_fire_department_outlined),
          label: 'Fire',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
    );
  }
}
