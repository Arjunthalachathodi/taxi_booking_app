import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../data/models/car_model.dart';
import '../utils/screen_utils.dart';
import '../widgets/custom_button.dart';
import '../config/routes.dart';
import '../providers/car_provider.dart';

class CarDetailsScreen extends StatefulWidget {
  final CarModel car;

  const CarDetailsScreen({Key? key, required this.car}) : super(key: key);

  @override
  State<CarDetailsScreen> createState() => _CarDetailsScreenState();
}

class _CarDetailsScreenState extends State<CarDetailsScreen>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtils.init(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          _buildImmersiveHeader(),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCarInfo(),
                    _buildSpecifications(),
                    _buildFeatures(),
                    _buildPolicies(),
                    _buildPriceSection(),
                    SizedBox(height: ScreenUtils.spacing80),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildImmersiveHeader() {
    return SliverAppBar(
      expandedHeight: ScreenUtils.height(400),
      pinned: true,
      stretch: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      leading: Padding(
        padding: EdgeInsets.all(ScreenUtils.spacing8),
        child: _buildGlassIconButton(
          icon: Icons.arrow_back,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.all(ScreenUtils.spacing8),
          child: Consumer<CarProvider>(
            builder: (context, carProvider, child) {
              final isFavorite = widget.car.isFavorite;
              return _buildGlassIconButton(
                icon: isFavorite ? Icons.favorite : Icons.favorite_border,
                iconColor: isFavorite ? AppColors.error : null,
                onPressed: () => carProvider.toggleFavorite(widget.car.id),
              );
            },
          ),
        ),
        SizedBox(width: ScreenUtils.spacing8),
      ],
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [
          StretchMode.zoomBackground,
          StretchMode.blurBackground,
        ],
        background: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: 'car_${widget.car.id}',
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemCount:
                    widget.car.images.isNotEmpty ? widget.car.images.length : 1,
                itemBuilder: (context, index) {
                  return widget.car.images.isNotEmpty
                      ? Image.asset(
                          widget.car.images[index],
                          fit: BoxFit.cover,
                        )
                      : Container(
                          color: AppColors.greyLight,
                          child: Icon(Icons.directions_car,
                              size: 100, color: AppColors.grey),
                        );
                },
              ),
            ),
            _buildHeaderGradient(),
            _buildImageIndicator(),
          ],
        ),
      ),
    );
  }

  Widget _buildGlassIconButton({
    required IconData icon,
    required VoidCallback onPressed,
    Color? iconColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            width: ScreenUtils.width(44),
            height: ScreenUtils.width(44),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(
                  Theme.of(context).brightness == Brightness.dark ? 0.1 : 0.8),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: IconButton(
              icon: Icon(icon,
                  color: iconColor ?? Theme.of(context).colorScheme.onSurface,
                  size: ScreenUtils.width(22)),
              onPressed: onPressed,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderGradient() {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withOpacity(0.4),
              Colors.transparent,
              Colors.transparent,
              Theme.of(context).scaffoldBackgroundColor.withOpacity(0.8),
              Theme.of(context).scaffoldBackgroundColor,
            ],
            stops: const [0.0, 0.2, 0.7, 0.9, 1.0],
          ),
        ),
      ),
    );
  }

  Widget _buildImageIndicator() {
    if (widget.car.images.length <= 1) return const SizedBox.shrink();
    return Positioned(
      bottom: ScreenUtils.spacing48,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          widget.car.images.length,
          (index) => AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: EdgeInsets.symmetric(horizontal: ScreenUtils.spacing4),
            width: _currentPage == index ? 24 : 8,
            height: 4,
            decoration: BoxDecoration(
              color: _currentPage == index
                  ? AppColors.primary
                  : Colors.white.withOpacity(0.4),
              borderRadius: BorderRadius.circular(2),
              boxShadow: [
                if (_currentPage == index)
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.4),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCarInfo() {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: ScreenUtils.spacing20, vertical: ScreenUtils.spacing24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.car.name,
                      style: AppTextStyles.h1.copyWith(
                        fontWeight: FontWeight.w900,
                        color: Theme.of(context).colorScheme.onSurface,
                        letterSpacing: -0.5,
                      ),
                    ),
                    SizedBox(height: ScreenUtils.spacing4),
                    Text(
                      widget.car.brand.toUpperCase(),
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtils.spacing12,
                  vertical: ScreenUtils.spacing8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(ScreenUtils.radius12),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.star_rounded,
                      color: const Color(0xFFFFB800),
                      size: ScreenUtils.width(18),
                    ),
                    SizedBox(width: ScreenUtils.spacing4),
                    Text(
                      widget.car.rating.toStringAsFixed(1),
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenUtils.spacing20),
          Text(
            widget.car.description,
            style: AppTextStyles.bodyMedium.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecifications() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: ScreenUtils.spacing16),
      child: _buildGlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Specifications',
              style: AppTextStyles.h4.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            SizedBox(height: ScreenUtils.spacing20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: ScreenUtils.spacing16,
              crossAxisSpacing: ScreenUtils.spacing16,
              childAspectRatio: 0.85,
              children: [
                _buildSpecGridItem(Icons.event_seat, 'Seats',
                    '${widget.car.specifications.seats}'),
                _buildSpecGridItem(Icons.settings, 'Type',
                    widget.car.specifications.transmission),
                _buildSpecGridItem(Icons.local_gas_station, 'Fuel',
                    widget.car.specifications.fuelType),
                _buildSpecGridItem(
                    Icons.speed, 'Mileage', widget.car.specifications.mileage),
                _buildSpecGridItem(Icons.calendar_today, 'Year',
                    widget.car.specifications.year.toString()),
                _buildSpecGridItem(
                    Icons.palette, 'Color', widget.car.specifications.color),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecGridItem(IconData icon, String label, String value) {
    return Container(
      padding: EdgeInsets.all(ScreenUtils.spacing8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(
            Theme.of(context).brightness == Brightness.dark ? 0.05 : 0.5),
        borderRadius: BorderRadius.circular(ScreenUtils.radius12),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.primary, size: ScreenUtils.width(20)),
          SizedBox(height: ScreenUtils.spacing8),
          Text(
            label,
            style: AppTextStyles.caption.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: ScreenUtils.spacing4),
          FittedBox(
            child: Text(
              value,
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassCard({required Widget child, EdgeInsetsGeometry? padding}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenUtils.radius24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: padding ?? EdgeInsets.all(ScreenUtils.spacing20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(ScreenUtils.radius24),
            border: Border.all(
              color: Colors.white.withOpacity(isDark ? 0.12 : 0.4),
              width: 1.5,
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(isDark ? 0.08 : 0.7),
                Colors.white.withOpacity(isDark ? 0.03 : 0.3),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                top: -ScreenUtils.width(50),
                left: -ScreenUtils.width(50),
                child: Container(
                  width: ScreenUtils.width(100),
                  height: ScreenUtils.width(100),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(isDark ? 0.05 : 0.2),
                  ),
                ),
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatures() {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: ScreenUtils.spacing16, vertical: ScreenUtils.spacing20),
      child: _buildGlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Features',
              style: AppTextStyles.h4.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            SizedBox(height: ScreenUtils.spacing16),
            Wrap(
              spacing: ScreenUtils.spacing12,
              runSpacing: ScreenUtils.spacing12,
              children: widget.car.features.map((feature) {
                return Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtils.spacing12,
                    vertical: ScreenUtils.spacing6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(ScreenUtils.radius12),
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        color: AppColors.primary,
                        size: ScreenUtils.width(14),
                      ),
                      SizedBox(width: ScreenUtils.spacing8),
                      Text(
                        feature,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPolicies() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: ScreenUtils.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: ScreenUtils.spacing4),
            child: Text(
              'Rental Policies',
              style: AppTextStyles.h4.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          SizedBox(height: ScreenUtils.spacing16),
          _buildPolicyCard(
            icon: Icons.map_outlined,
            title: 'Travel Policy',
            items: [
              'Unlimited mileage within city limits',
              'Additional charges for interstate travel',
            ],
          ),
          SizedBox(height: ScreenUtils.spacing12),
          _buildPolicyCard(
            icon: Icons.cancel_outlined,
            title: 'Cancellation & Terms',
            items: [
              'Free cancellation up to 24h before',
              'Valid driver license required',
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPolicyCard({
    required IconData icon,
    required String title,
    required List<String> items,
  }) {
    return _buildGlassCard(
      padding: EdgeInsets.all(ScreenUtils.spacing16),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(ScreenUtils.spacing10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primary, size: 22),
          ),
          SizedBox(width: ScreenUtils.spacing16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: ScreenUtils.spacing4),
                ...items.map((item) => Text(
                      '• $item',
                      style: AppTextStyles.caption.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.5),
                      ),
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceSection() {
    return Container(
      margin: EdgeInsets.all(ScreenUtils.spacing16),
      child: _buildGlassCard(
        padding: EdgeInsets.all(ScreenUtils.spacing20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rental Price',
                  style: AppTextStyles.caption.copyWith(
                    color:
                        Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: ScreenUtils.spacing4),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '\$${widget.car.pricePerDay.toStringAsFixed(0)}',
                        style: AppTextStyles.h1.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      TextSpan(
                        text: ' /day',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withOpacity(0.5),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtils.spacing12,
                vertical: ScreenUtils.spacing6,
              ),
              decoration: BoxDecoration(
                color: widget.car.isAvailable
                    ? AppColors.success.withOpacity(0.1)
                    : AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(ScreenUtils.radius8),
                border: Border.all(
                  color: widget.car.isAvailable
                      ? AppColors.success.withOpacity(0.3)
                      : AppColors.error.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Text(
                widget.car.isAvailable ? 'Available' : 'Booked',
                style: AppTextStyles.caption.copyWith(
                  color: widget.car.isAvailable
                      ? AppColors.success
                      : AppColors.error,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(ScreenUtils.spacing24, ScreenUtils.spacing16,
          ScreenUtils.spacing24, ScreenUtils.spacing32),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(0.05),
            width: 1,
          ),
        ),
      ),
      child: CustomButton(
        text: 'Confirm Booking',
        onPressed: widget.car.isAvailable
            ? () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.booking,
                  arguments: widget.car,
                );
              }
            : null,
        type: ButtonType.primary,
        size: ButtonSize.large,
      ),
    );
  }
}
