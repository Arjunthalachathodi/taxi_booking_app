import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../data/models/car_model.dart';
import '../utils/screen_utils.dart';
import '../widgets/custom_button.dart';
import '../providers/booking_provider.dart';
import '../providers/auth_provider.dart';
import '../config/routes.dart';

class BookingScreen extends StatefulWidget {
  final CarModel car;

  const BookingScreen({Key? key, required this.car}) : super(key: key);

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _pickupLocationController = TextEditingController();
  final _returnLocationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final bookingProvider =
          Provider.of<BookingProvider>(context, listen: false);
      bookingProvider.setSelectedCar(widget.car);

      _pickupLocationController.text = 'Downtown Office';
      _returnLocationController.text = 'Downtown Office';
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _pickupLocationController.dispose();
    _returnLocationController.dispose();
    super.dispose();
  }

  Future<void> _selectPickupDate(BookingProvider provider) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.pickupDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: AppColors.white,
              surface: AppColors.white,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      provider.setPickupDate(picked);
    }
  }

  Future<void> _selectReturnDate(BookingProvider provider) async {
    final DateTime initialDate = provider.returnDate ??
        (provider.pickupDate?.add(const Duration(days: 1)) ??
            DateTime.now().add(const Duration(days: 1)));

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: provider.pickupDate ?? DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: AppColors.white,
              surface: AppColors.white,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      provider.setReturnDate(picked);
    }
  }

  Future<void> _submitBooking() async {
    if (_formKey.currentState!.validate()) {
      final bookingProvider =
          Provider.of<BookingProvider>(context, listen: false);
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      if (bookingProvider.pickupDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Please select pickup date'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
      if (bookingProvider.returnDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Please select return date'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      bookingProvider.setCustomerName(_nameController.text);
      bookingProvider.setPickupLocation(_pickupLocationController.text);
      bookingProvider.setReturnLocation(_returnLocationController.text);

      final success = await bookingProvider.createBooking(
        authProvider.currentUser?.id ?? 'guest',
      );

      if (success && mounted) {
        Navigator.of(context)
            .pushReplacementNamed(AppRoutes.bookingConfirmation);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtils.init(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Book Your Car'),
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: Consumer<BookingProvider>(
        builder: (context, bookingProvider, child) {
          return Form(
            key: _formKey,
            child: ListView(
              padding: EdgeInsets.all(ScreenUtils.spacing20),
              children: [
                _buildCarSummaryCard(),
                SizedBox(height: ScreenUtils.spacing24),
                _buildSectionTitle('Rental Period'),
                SizedBox(height: ScreenUtils.spacing12),
                _buildDateCard(
                  label: 'Pickup Date',
                  date: bookingProvider.pickupDate,
                  icon: Icons.calendar_today,
                  onTap: () => _selectPickupDate(bookingProvider),
                ),
                SizedBox(height: ScreenUtils.spacing12),
                _buildDateCard(
                  label: 'Return Date',
                  date: bookingProvider.returnDate,
                  icon: Icons.event,
                  onTap: () => _selectReturnDate(bookingProvider),
                ),
                SizedBox(height: ScreenUtils.spacing24),
                _buildSectionTitle('Your Details'),
                SizedBox(height: ScreenUtils.spacing12),
                _buildTextField(
                  controller: _nameController,
                  label: 'Full Name',
                  hint: 'Enter your name',
                  icon: Icons.person_outline,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                SizedBox(height: ScreenUtils.spacing16),
                _buildTextField(
                  controller: _phoneController,
                  label: 'Phone Number',
                  hint: 'Enter your phone',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your phone number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: ScreenUtils.spacing24),
                _buildSectionTitle('Pickup & Return'),
                SizedBox(height: ScreenUtils.spacing12),
                _buildTextField(
                  controller: _pickupLocationController,
                  label: 'Pickup Location',
                  hint: 'Enter pickup location',
                  icon: Icons.location_on_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter pickup location';
                    }
                    return null;
                  },
                ),
                SizedBox(height: ScreenUtils.spacing16),
                _buildTextField(
                  controller: _returnLocationController,
                  label: 'Return Location',
                  hint: 'Enter return location',
                  icon: Icons.location_on,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter return location';
                    }
                    return null;
                  },
                ),
                SizedBox(height: ScreenUtils.spacing24),
                if (bookingProvider.pickupDate != null &&
                    bookingProvider.returnDate != null)
                  _buildPriceSummary(bookingProvider),
                SizedBox(height: ScreenUtils.spacing80),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildCarSummaryCard() {
    return Container(
      padding: EdgeInsets.all(ScreenUtils.spacing16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(ScreenUtils.radius16),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(ScreenUtils.radius12),
            child: widget.car.images.isNotEmpty
                ? Image.asset(
                    widget.car.images.first,
                    width: ScreenUtils.width(100),
                    height: ScreenUtils.height(80),
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: ScreenUtils.width(100),
                    height: ScreenUtils.height(80),
                    color: AppColors.greyLight,
                    child: Icon(Icons.directions_car, color: AppColors.grey),
                  ),
          ),
          SizedBox(width: ScreenUtils.spacing16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.car.name,
                  style: AppTextStyles.h5.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ScreenUtils.spacing4),
                Text(
                  widget.car.brand,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: ScreenUtils.spacing8),
                Row(
                  children: [
                    Icon(Icons.star, color: AppColors.star, size: 16),
                    SizedBox(width: ScreenUtils.spacing4),
                    Text(
                      widget.car.rating.toStringAsFixed(1),
                      style: AppTextStyles.bodySmall.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: ScreenUtils.spacing16),
                    Text(
                      '\$${widget.car.pricePerDay.toStringAsFixed(0)}/day',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.h5.copyWith(
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildDateCard({
    required String label,
    required DateTime? date,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(ScreenUtils.radius12),
      child: Container(
        padding: EdgeInsets.all(ScreenUtils.spacing16),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFF1A1A1A)
              : AppColors.white,
          borderRadius: BorderRadius.circular(ScreenUtils.radius12),
          border: Border.all(
            color: date != null ? AppColors.primary : AppColors.border,
            width: date != null ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(ScreenUtils.spacing12),
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withOpacity(0.2),
                borderRadius: BorderRadius.circular(ScreenUtils.radius8),
              ),
              child: Icon(icon, color: AppColors.primary, size: 24),
            ),
            SizedBox(width: ScreenUtils.spacing16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTextStyles.caption.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withOpacity(0.7),
                    ),
                  ),
                  SizedBox(height: ScreenUtils.spacing4),
                  Text(
                    date != null
                        ? DateFormat('MMM dd, yyyy').format(date)
                        : 'Select date',
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                      color: date != null
                          ? Theme.of(context).colorScheme.onSurface
                          : AppColors.textHint,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.grey,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        SizedBox(height: ScreenUtils.spacing8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          style: AppTextStyles.bodyMedium.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textHint,
            ),
            prefixIcon: Icon(icon, color: AppColors.grey),
            filled: true,
            fillColor: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF1A1A1A)
                : AppColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtils.radius12),
              borderSide: BorderSide(
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.grey.withOpacity(0.3)
                    : AppColors.border,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtils.radius12),
              borderSide: BorderSide(
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.grey.withOpacity(0.3)
                    : AppColors.border,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtils.radius12),
              borderSide: BorderSide(color: AppColors.primary, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtils.radius12),
              borderSide: BorderSide(color: AppColors.error),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: ScreenUtils.spacing16,
              vertical: ScreenUtils.spacing16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPriceSummary(BookingProvider provider) {
    final days = provider.totalDays;
    final pricePerDay = widget.car.pricePerDay;
    final total = days * pricePerDay;

    return Container(
      padding: EdgeInsets.all(ScreenUtils.spacing20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.primaryLight.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(ScreenUtils.radius16),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Price per day',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              Text(
                '\$${pricePerDay.toStringAsFixed(2)}',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenUtils.spacing8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Number of days',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              Text(
                '$days days',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          Divider(height: ScreenUtils.spacing24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Amount',
                style: AppTextStyles.h5.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              Text(
                '\$${total.toStringAsFixed(2)}',
                style: AppTextStyles.h4.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.all(ScreenUtils.spacing20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.grey.withOpacity(0.1)
                : AppColors.shadow,
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: CustomButton(
          text: 'Confirm Booking',
          onPressed: _submitBooking,
          type: ButtonType.primary,
          size: ButtonSize.large,
        ),
      ),
    );
  }
}
