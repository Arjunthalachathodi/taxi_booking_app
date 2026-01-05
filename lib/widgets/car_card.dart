import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../data/models/car_model.dart';
import '../utils/screen_utils.dart';

class CarCard extends StatelessWidget {
  final CarModel car;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;

  const CarCard({
    Key? key,
    required this.car,
    this.onTap,
    this.onFavoriteToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtils.spacing16,
        vertical: ScreenUtils.spacing8,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(ScreenUtils.radius12),
        child: Padding(
          padding: EdgeInsets.all(ScreenUtils.spacing12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(ScreenUtils.radius8),
                    child: car.images.isNotEmpty
                        ? Image.asset(
                            car.images.first,
                            height: ScreenUtils.height(180),
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: ScreenUtils.height(180),
                                color: AppColors.greyLight,
                                child: Icon(
                                  Icons.directions_car,
                                  size: ScreenUtils.iconXLarge,
                                  color: AppColors.grey,
                                ),
                              );
                            },
                          )
                        : Container(
                            height: ScreenUtils.height(180),
                            color: AppColors.greyLight,
                            child: Icon(
                              Icons.directions_car,
                              size: ScreenUtils.iconXLarge,
                              color: AppColors.grey,
                            ),
                          ),
                  ),
                  Positioned(
                    top: ScreenUtils.spacing8,
                    right: ScreenUtils.spacing8,
                    child: InkWell(
                      onTap: onFavoriteToggle,
                      child: Container(
                        padding: EdgeInsets.all(ScreenUtils.spacing8),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.shadow,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          car.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color:
                              car.isFavorite ? AppColors.error : AppColors.grey,
                          size: ScreenUtils.iconMedium,
                        ),
                      ),
                    ),
                  ),
                  if (!car.isAvailable)
                    Positioned(
                      top: ScreenUtils.spacing8,
                      left: ScreenUtils.spacing8,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: ScreenUtils.spacing12,
                          vertical: ScreenUtils.spacing4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.error,
                          borderRadius:
                              BorderRadius.circular(ScreenUtils.radius8),
                        ),
                        child: Text(
                          'Not Available',
                          style: AppTextStyles.captionBold.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: ScreenUtils.spacing12),
              Text(
                car.name,
                style: AppTextStyles.h5,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: ScreenUtils.spacing4),
              Text(
                car.brand,
                style: AppTextStyles.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: ScreenUtils.spacing12),
              Row(
                children: [
                  _buildSpecItem(
                    Icons.airline_seat_recline_normal,
                    '${car.specifications.seats} Seats',
                  ),
                  SizedBox(width: ScreenUtils.spacing16),
                  _buildSpecItem(
                    Icons.settings,
                    car.specifications.transmission,
                  ),
                  SizedBox(width: ScreenUtils.spacing16),
                  _buildSpecItem(
                    Icons.local_gas_station,
                    car.specifications.fuelType,
                  ),
                ],
              ),
              SizedBox(height: ScreenUtils.spacing12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: AppColors.star,
                        size: ScreenUtils.iconSmall,
                      ),
                      SizedBox(width: ScreenUtils.spacing4),
                      Text(
                        car.rating.toStringAsFixed(1),
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: ScreenUtils.spacing4),
                      Text(
                        '(${car.reviewCount})',
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '\$${car.pricePerDay.toStringAsFixed(0)}',
                          style: AppTextStyles.priceMedium,
                        ),
                        TextSpan(
                          text: '/day',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpecItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          size: ScreenUtils.iconSmall,
          color: AppColors.textSecondary,
        ),
        SizedBox(width: ScreenUtils.spacing4),
        Text(
          text,
          style: AppTextStyles.caption,
        ),
      ],
    );
  }
}
