import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../utils/screen_utils.dart';
import '../widgets/custom_button.dart';
import '../providers/booking_provider.dart';
import '../config/routes.dart';

class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ScreenUtils.init(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Consumer<BookingProvider>(
        builder: (context, bookingProvider, child) {
          final booking = bookingProvider.currentBooking;

          if (booking == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: ScreenUtils.width(80),
                    color: AppColors.error,
                  ),
                  SizedBox(height: ScreenUtils.spacing16),
                  Text(
                    'No booking found',
                    style: AppTextStyles.h3,
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.only(
                    top: ScreenUtils.statusBarHeight + ScreenUtils.spacing24,
                    bottom: ScreenUtils.spacing32,
                  ),
                  decoration: const BoxDecoration(
                    gradient: AppColors.successGradient,
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(ScreenUtils.spacing16),
                        decoration: BoxDecoration(
                          color: AppColors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          size: ScreenUtils.width(40),
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(height: ScreenUtils.spacing16),
                      Text(
                        'Booking Confirmed!',
                        style: AppTextStyles.h3.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: ScreenUtils.spacing4),
                      Text(
                        'Reference ID: ${booking.id}',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.white.withOpacity(0.9),
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -20),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: ScreenUtils.spacing16),
                    child: CustomPaint(
                      painter: TicketPainter(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xFF1A1A1A)
                            : AppColors.white,
                        shadowColor: Colors.black.withOpacity(0.1),
                      ),
                      child: Container(
                        padding: EdgeInsets.all(ScreenUtils.spacing24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                      ScreenUtils.radius12),
                                  child: Container(
                                    width: ScreenUtils.width(70),
                                    height: ScreenUtils.width(50),
                                    color: AppColors.primary.withOpacity(0.1),
                                    child: booking.carImage.isNotEmpty
                                        ? Image.asset(booking.carImage,
                                            fit: BoxFit.cover)
                                        : Icon(Icons.directions_car,
                                            color: AppColors.primary),
                                  ),
                                ),
                                SizedBox(width: ScreenUtils.spacing16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        booking.carName,
                                        style: AppTextStyles.h5.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                        ),
                                      ),
                                      Text(
                                        'Confirmed Booking',
                                        style: AppTextStyles.caption.copyWith(
                                          color: AppColors.success,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            _buildDashedDivider(context),
                            Row(
                              children: [
                                _buildGridItem(
                                    context,
                                    'Date',
                                    DateFormat('MMM dd, yyyy')
                                        .format(booking.pickupDate),
                                    Icons.today),
                                _buildGridItem(
                                    context,
                                    'Days',
                                    '${booking.totalDays} Days',
                                    Icons.access_time),
                              ],
                            ),
                            SizedBox(height: ScreenUtils.spacing20),
                            Row(
                              children: [
                                _buildGridItem(
                                    context,
                                    'Pickup',
                                    booking.pickupLocation,
                                    Icons.location_on_outlined),
                                _buildGridItem(context, 'Return',
                                    booking.returnLocation, Icons.location_on),
                              ],
                            ),
                            _buildDashedDivider(context),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildLabelValue(context, 'Status', 'Paid',
                                    color: AppColors.success),
                                _buildLabelValue(
                                    context, 'Payment', 'Credit Card'),
                              ],
                            ),
                            _buildDashedDivider(context),
                            Column(
                              children: [
                                _buildPriceRow(context, 'Base Price',
                                    '\$${(booking.pricePerDay * booking.totalDays).toStringAsFixed(2)}'),
                                _buildPriceRow(context, 'Insurance', '\$0.00'),
                                SizedBox(height: ScreenUtils.spacing12),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'TOTAL PAID',
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface,
                                      ),
                                    ),
                                    Text(
                                      '\$${booking.totalPrice.toStringAsFixed(2)}',
                                      style: AppTextStyles.h4.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(ScreenUtils.spacing16),
                  child: Column(
                    children: [
                      CustomButton(
                        text: 'Back to Home',
                        onPressed: () {
                          bookingProvider.clearBookingForm();
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            AppRoutes.home,
                            (route) => false,
                          );
                        },
                        type: ButtonType.primary,
                        size: ButtonSize.large,
                      ),
                      SizedBox(height: ScreenUtils.spacing12),
                      TextButton.icon(
                        onPressed: () {},
                        icon:
                            const Icon(Icons.file_download_outlined, size: 20),
                        label: Text(
                          'Download E-Receipt',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: ScreenUtils.spacing32),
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

  Widget _buildGridItem(
      BuildContext context, String label, String value, IconData icon) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: AppColors.primary),
              SizedBox(width: ScreenUtils.spacing4),
              Text(
                label,
                style: AppTextStyles.caption.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenUtils.spacing4),
          Text(
            value,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildLabelValue(BuildContext context, String label, String value,
      {Color? color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
          ),
        ),
        SizedBox(height: ScreenUtils.spacing4),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.bold,
            color: color ?? Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRow(BuildContext context, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: ScreenUtils.spacing8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashedDivider(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtils.spacing20),
      child: Row(
        children: List.generate(
          20,
          (index) => Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 2),
              height: 1,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
            ),
          ),
        ),
      ),
    );
  }
}

class TicketPainter extends CustomPainter {
  final Color color;
  final Color shadowColor;

  TicketPainter({required this.color, required this.shadowColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final shadowPaint = Paint()
      ..color = shadowColor
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final path = Path();
    const radius = 16.0;
    const cutoutRadius = 12.0;

    path.moveTo(radius, 0);
    path.lineTo(size.width - radius, 0);
    path.arcToPoint(Offset(size.width, radius),
        radius: const Radius.circular(radius));

    path.lineTo(size.width, size.height * 0.3 - cutoutRadius);
    path.arcToPoint(Offset(size.width, size.height * 0.3 + cutoutRadius),
        radius: const Radius.circular(cutoutRadius), clockwise: false);

    path.lineTo(size.width, size.height * 0.6 - cutoutRadius);
    path.arcToPoint(Offset(size.width, size.height * 0.6 + cutoutRadius),
        radius: const Radius.circular(cutoutRadius), clockwise: false);

    path.lineTo(size.width, size.height - radius);
    path.arcToPoint(Offset(size.width - radius, size.height),
        radius: const Radius.circular(radius));
    path.lineTo(radius, size.height);
    path.arcToPoint(Offset(0, size.height - radius),
        radius: const Radius.circular(radius));

    path.lineTo(0, size.height * 0.6 + cutoutRadius);
    path.arcToPoint(Offset(0, size.height * 0.6 - cutoutRadius),
        radius: const Radius.circular(cutoutRadius), clockwise: false);

    path.lineTo(0, size.height * 0.3 + cutoutRadius);
    path.arcToPoint(Offset(0, size.height * 0.3 - cutoutRadius),
        radius: const Radius.circular(cutoutRadius), clockwise: false);

    path.lineTo(0, radius);
    path.arcToPoint(Offset(radius, 0), radius: const Radius.circular(radius));

    canvas.drawPath(path, shadowPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
