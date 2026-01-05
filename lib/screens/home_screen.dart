import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../utils/screen_utils.dart';
import '../widgets/car_card.dart';
import '../providers/car_provider.dart';
import '../providers/auth_provider.dart';
import '../config/routes.dart';
import '../data/models/car_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CarProvider>().loadCars();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtils.init(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: CustomScrollView(
          slivers: [
            _buildModernAppBar(),
            SliverToBoxAdapter(
              child: _buildBannerCarousel(),
            ),
            SliverToBoxAdapter(
              child: _buildSearchSection(),
            ),
            SliverToBoxAdapter(
              child: _buildCategorySection(),
            ),
            SliverToBoxAdapter(
              child: _buildFeaturedSection(),
            ),
            _buildCarList(),
          ],
        ),
      ),
    );
  }

  Widget _buildModernAppBar() {
    return SliverAppBar(
      expandedHeight: 80,
      floating: true,
      pinned: true,
      elevation: 0,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      automaticallyImplyLeading: false,
      title: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          return Row(
            children: [
              CircleAvatar(
                radius: ScreenUtils.width(20),
                backgroundColor: AppColors.primary.withOpacity(0.1),
                child: Icon(
                  Icons.person_outline,
                  color: AppColors.primary,
                  size: ScreenUtils.width(22),
                ),
              ),
              SizedBox(width: ScreenUtils.spacing12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Welcome back,',
                      style: AppTextStyles.caption.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.6),
                      ),
                    ),
                    Text(
                      authProvider.currentUser?.name ?? 'Guest',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      actions: [
        Container(
          margin: EdgeInsets.only(right: ScreenUtils.spacing8),
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF1A1A1A)
                : AppColors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.black.withOpacity(0.2)
                    : AppColors.shadowLight,
                blurRadius: 8,
              ),
            ],
          ),
          child: IconButton(
            icon: Icon(
              Icons.notifications_none_rounded,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onPressed: () {},
          ),
        ),
        SizedBox(width: ScreenUtils.spacing8),
      ],
    );
  }

  Widget _buildBannerCarousel() {
    final banners = [
      {
        'title': 'Premium SUV\nCollection',
        'subtitle': 'Flat 20% Off on Monthly Rentals',
        'color1': const Color(0xFF2C3E50),
        'color2': const Color(0xFF000000),
        'icon': Icons.directions_car_rounded,
      },
      {
        'title': 'New Electric\nArrivals',
        'subtitle': 'Zero Emissions, Pure Thrill',
        'color1': const Color(0xFF00B09B),
        'color2': const Color(0xFF96C93D),
        'icon': Icons.electric_car_rounded,
      },
      {
        'title': 'Luxury Sedan\nExperience',
        'subtitle': 'Arrive in Style and Comfort',
        'color1': const Color(0xFF8E2DE2),
        'color2': const Color(0xFF4A00E0),
        'icon': Icons.stars_rounded,
      },
    ];

    return Container(
      height: ScreenUtils.height(180),
      margin: EdgeInsets.symmetric(vertical: ScreenUtils.spacing8),
      child: PageView.builder(
        itemCount: banners.length,
        controller: PageController(viewportFraction: 0.9),
        itemBuilder: (context, index) {
          final banner = banners[index];
          return Container(
            margin: EdgeInsets.symmetric(horizontal: ScreenUtils.spacing8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(ScreenUtils.radius24),
              gradient: LinearGradient(
                colors: [banner['color1'] as Color, banner['color2'] as Color],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: (banner['color1'] as Color).withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -20,
                  bottom: -20,
                  child: Icon(
                    banner['icon'] as IconData,
                    size: ScreenUtils.width(150),
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(ScreenUtils.spacing24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        banner['title'] as String,
                        style: AppTextStyles.h3.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: ScreenUtils.spacing8),
                      Text(
                        banner['subtitle'] as String,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.white.withOpacity(0.8),
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: ScreenUtils.spacing12),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: ScreenUtils.spacing16,
                          vertical: ScreenUtils.spacing6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(ScreenUtils.radius20),
                        ),
                        child: Text(
                          'Book Now',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: banner['color1'] as Color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchSection() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtils.spacing16,
        vertical: ScreenUtils.spacing12,
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xFF1A1A1A)
                    : AppColors.white,
                borderRadius: BorderRadius.circular(ScreenUtils.radius16),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.black.withOpacity(0.2)
                        : AppColors.primary.withOpacity(0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                style:
                    TextStyle(color: Theme.of(context).colorScheme.onSurface),
                decoration: InputDecoration(
                  hintText: 'Search your dream car...',
                  hintStyle: AppTextStyles.bodyMedium.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.5),
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: AppColors.primary,
                    size: ScreenUtils.width(22),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: ScreenUtils.spacing16,
                    vertical: ScreenUtils.spacing16,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: ScreenUtils.spacing12),
          Container(
            padding: EdgeInsets.all(ScreenUtils.spacing12),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(ScreenUtils.radius16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              Icons.tune_rounded,
              color: AppColors.white,
              size: ScreenUtils.width(24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySection() {
    return Consumer<CarProvider>(
      builder: (context, carProvider, child) {
        final categories = [
          {'name': 'All', 'icon': Icons.grid_view_rounded},
          {'name': 'Sedan', 'icon': Icons.directions_car_rounded},
          {'name': 'SUV', 'icon': Icons.airport_shuttle_rounded},
          {'name': 'Electric', 'icon': Icons.electric_car_rounded},
          {'name': 'Luxury', 'icon': Icons.stars_rounded},
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtils.spacing16,
                  vertical: ScreenUtils.spacing8),
              child: Text(
                'Top Categories',
                style: AppTextStyles.h4.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
            Container(
              height: ScreenUtils.height(90),
              margin: EdgeInsets.only(bottom: ScreenUtils.spacing16),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding:
                    EdgeInsets.symmetric(horizontal: ScreenUtils.spacing16),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final name = category['name'] as String;
                  final icon = category['icon'] as IconData;
                  final isSelected = carProvider.selectedCategory == name;

                  return GestureDetector(
                    onTap: () {
                      carProvider.setCategory(name);
                    },
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin:
                                  EdgeInsets.only(right: ScreenUtils.spacing16),
                              width: ScreenUtils.width(54),
                              height: ScreenUtils.width(54),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: isSelected
                                    ? const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFF00C9FF),
                                          Color(0xFF92FE9D),
                                        ],
                                      )
                                    : LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Colors.white.withOpacity(
                                              Theme.of(context).brightness ==
                                                      Brightness.dark
                                                  ? 0.12
                                                  : 0.9),
                                          Colors.white.withOpacity(
                                              Theme.of(context).brightness ==
                                                      Brightness.dark
                                                  ? 0.08
                                                  : 0.7),
                                        ],
                                      ),
                                boxShadow: [
                                  if (isSelected)
                                    BoxShadow(
                                      color: const Color(0xFF00C9FF)
                                          .withOpacity(0.4),
                                      blurRadius: 15,
                                      offset: const Offset(0, 4),
                                    )
                                  else
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 10,
                                      offset: const Offset(0, 5),
                                    ),
                                ],
                              ),
                              child: ClipOval(
                                child: BackdropFilter(
                                  filter:
                                      ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white.withOpacity(
                                            isSelected ? 0.5 : 0.3),
                                        width: 1.5,
                                      ),
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Colors.white.withOpacity(
                                              isSelected ? 0.6 : 0.2),
                                          Colors.white.withOpacity(0.0),
                                        ],
                                        stops: const [0.0, 0.5],
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(
                                      icon,
                                      color: isSelected
                                          ? Colors.white
                                          : AppColors.primary,
                                      size: ScreenUtils.width(26),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (isSelected)
                              Positioned(
                                top: 4,
                                right: ScreenUtils.spacing16 + 4,
                                child: Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: ScreenUtils.spacing8),
                        Padding(
                          padding:
                              EdgeInsets.only(right: ScreenUtils.spacing16),
                          child: Text(
                            name,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: isSelected
                                  ? AppColors.primary
                                  : Theme.of(context).colorScheme.onSurface,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildFeaturedSection() {
    return Container(
      margin: EdgeInsets.only(bottom: ScreenUtils.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenUtils.spacing16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Explore Collections',
                  style: AppTextStyles.h4.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View All',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: ScreenUtils.spacing12),
          Consumer<CarProvider>(
            builder: (context, carProvider, child) {
              if (carProvider.isLoading) {
                return const SizedBox.shrink();
              }

              final featuredCars = carProvider.cars.take(3).toList();

              return SizedBox(
                height: ScreenUtils.height(200),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding:
                      EdgeInsets.symmetric(horizontal: ScreenUtils.spacing16),
                  itemCount: featuredCars.length,
                  itemBuilder: (context, index) {
                    final car = featuredCars[index];
                    return _buildFeaturedCard(car);
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedCard(CarModel car) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.carDetails,
          arguments: car,
        );
      },
      child: Container(
        width: ScreenUtils.width(280),
        margin: EdgeInsets.only(right: ScreenUtils.spacing16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primary.withOpacity(0.8),
              AppColors.primaryDark,
            ],
          ),
          borderRadius: BorderRadius.circular(ScreenUtils.radius20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
          children: [
            if (car.images.isNotEmpty)
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(ScreenUtils.radius20),
                  child: Image.asset(
                    car.images.first,
                    fit: BoxFit.cover,
                    color: Colors.black.withOpacity(0.3),
                    colorBlendMode: BlendMode.darken,
                  ),
                ),
              ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.all(ScreenUtils.spacing16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.8),
                    ],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(ScreenUtils.radius20),
                    bottomRight: Radius.circular(ScreenUtils.radius20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      car.name,
                      style: AppTextStyles.h5.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: ScreenUtils.spacing4),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: AppColors.star,
                          size: ScreenUtils.width(16),
                        ),
                        SizedBox(width: ScreenUtils.spacing4),
                        Text(
                          car.rating.toStringAsFixed(1),
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: ScreenUtils.spacing16),
                        Text(
                          '\$${car.pricePerDay.toStringAsFixed(0)}/day',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarList() {
    return Consumer<CarProvider>(
      builder: (context, carProvider, child) {
        if (carProvider.isLoading) {
          return const SliverFillRemaining(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final cars = carProvider.filteredCars;

        if (cars.isEmpty) {
          return SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.directions_car_outlined,
                    size: ScreenUtils.width(80),
                    color: AppColors.grey,
                  ),
                  SizedBox(height: ScreenUtils.spacing16),
                  Text(
                    'No cars available',
                    style: AppTextStyles.h4.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return SliverPadding(
          padding: EdgeInsets.only(
            top: ScreenUtils.spacing16,
            bottom: ScreenUtils.spacing16,
          ),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final car = cars[index];
                return _AnimatedCarCard(
                  index: index,
                  child: CarCard(
                    car: car,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.carDetails,
                        arguments: car,
                      );
                    },
                    onFavoriteToggle: () {
                      carProvider.toggleFavorite(car.id);
                    },
                  ),
                );
              },
              childCount: cars.length,
            ),
          ),
        );
      },
    );
  }
}

class _AnimatedCarCard extends StatefulWidget {
  final int index;
  final Widget child;

  const _AnimatedCarCard({
    required this.index,
    required this.child,
  });

  @override
  State<_AnimatedCarCard> createState() => _AnimatedCarCardState();
}

class _AnimatedCarCardState extends State<_AnimatedCarCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: widget.child,
      ),
    );
  }
}
