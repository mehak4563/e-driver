import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/components/custom_containor.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PreviousRide {
  final String pickupLocation;
  final String dropLocation;
  final String price;
  final double rating;
  final String driverName;
  final String vehicleInfo;
  final String rideDuration;
  final DateTime rideDate;
  final String status; // added field: picked, accepted, delivered

  PreviousRide({
    required this.pickupLocation,
    required this.dropLocation,
    required this.price,
    required this.rating,
    required this.driverName,
    required this.vehicleInfo,
    required this.rideDuration,
    required this.rideDate,
    required this.status,
  });
}

class PreviousRides extends StatefulWidget {
  const PreviousRides({super.key});

  @override
  State<PreviousRides> createState() => _PreviousRidesState();
}

class _PreviousRidesState extends State<PreviousRides>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<PreviousRide> get _allRides => [
        PreviousRide(
          pickupLocation: 'Gulshan-e-Iqbal, Karachi',
          dropLocation: 'Gulistan-e-Johar, Karachi',
          price: 'Rs. 1500',
          rating: 4.8,
          driverName: 'Muhammad Rashid',
          vehicleInfo: 'Yamaha YBR 125',
          rideDuration: '45 min',
          rideDate: DateTime.now().subtract(const Duration(days: 1)),
          status: 'picked',
        ),
        PreviousRide(
          pickupLocation: 'Model Town, Lahore',
          dropLocation: 'DHA, Lahore',
          price: 'Rs. 900',
          rating: 4.5,
          driverName: 'Ali Khan',
          vehicleInfo: 'Honda CG 125',
          rideDuration: '25 min',
          rideDate: DateTime.now().subtract(const Duration(days: 2)),
          status: 'accepted',
        ),
        PreviousRide(
          pickupLocation: 'Saddar, Karachi',
          dropLocation: 'North Nazimabad, Karachi',
          price: 'Rs. 1300',
          rating: 4.9,
          driverName: 'Ahmed',
          vehicleInfo: 'Suzuki Bolan',
          rideDuration: '40 min',
          rideDate: DateTime.now().subtract(const Duration(days: 3)),
          status: 'delivered',
        ),
      ];

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date).inDays;

    if (difference == 0) return 'Today';
    if (difference == 1) return 'Yesterday';
    if (difference < 7) return '$difference days ago';

    return '${date.day}/${date.month}/${date.year}';
  }

  void _showRideDetailsBottomSheet(BuildContext context, PreviousRide ride) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: AppInsets.only(top: 16, left: 16, right: 16, bottom: 32),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40.w,
                  height: 4.h,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: AppColors.textFeildtext,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage: AssetImage(AppAssets.driverProfile),
                        ),
                        4.ph,
                        Text('★ ${ride.rating}'),
                      ],
                    ),
                    Column(
                      children: [
                        const Icon(Icons.call,
                            size: 32, color: AppColors.appColor),
                        4.ph,
                        const Text('Call driver'),
                      ],
                    ),
                    Column(
                      children: [
                        const Icon(Icons.chat_bubble_outline,
                            size: 32, color: AppColors.appColor),
                        4.ph,
                        const Text('Help with order'),
                      ],
                    ),
                  ],
                ),
                24.ph,
                Row(
                  children: [
                    const Icon(Icons.radio_button_checked,
                        color: AppColors.appColor),
                    8.ph,
                    Expanded(
                      child: Text(
                        ride.pickupLocation,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
                8.ph,
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        color: Colors.black54),
                    8.pw,
                    Expanded(
                      child: Text(ride.dropLocation),
                    ),
                    8.pw,
                    Text('Ride duration: ${ride.rideDuration}',
                        style: const TextStyle(color: Colors.grey)),
                  ],
                ),
                const Divider(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(ride.price,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                16.ph,
                const Row(
                  children: [
                    Text('Driver',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                4.ph,
                Row(
                  children: [
                    Text(ride.driverName),
                  ],
                ),
                8.ph,
                Row(
                  children: [
                    Text(ride.vehicleInfo),
                  ],
                ),
                24.ph,
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRideList(String status) {
    final filtered = _allRides.where((r) => r.status == status).toList();

    if (filtered.isEmpty) {
      return const Center(child: Text("No rides available"));
    }

    return ListView.builder(
      itemCount: filtered.length,
      padding: AppInsets.all(all: 16),
      itemBuilder: (context, index) {
        final ride = filtered[index];
        return CustomContainer(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.local_taxi, color: AppColors.appColor),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ride.pickupLocation,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
                4.ph,
                Row(
                  children: [
                    const Icon(Icons.arrow_downward,
                        size: 16, color: Colors.grey),
                    4.pw,
                    Expanded(
                      child: Text(
                        ride.dropLocation,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                8.ph,
                Row(
                  children: [
                    Text(
                      ride.price,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.appColor),
                    ),
                    16.pw,
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    4.pw,
                    Text(
                      ride.rating.toString(),
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                4.ph,
                Text(_formatDate(ride.rideDate),
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            onTap: () => _showRideDetailsBottomSheet(context, ride),
          ),
        );
      },
    );
  }

  Widget _buildCountItem(String label, String value) {
    return Column(
      children: [
        Text(value,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15.sp,
              fontWeight: FontWeight.bold,
            )),
        4.ph,
        Text(label, style: TextStyle(color: Colors.white70, fontSize: 10.sp)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final picked = _allRides.where((r) => r.status == 'picked').length;
    final accepted = _allRides.where((r) => r.status == 'accepted').length;
    final delivered = _allRides.where((r) => r.status == 'delivered').length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Rides", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.appColor,
        iconTheme: const IconThemeData(color: Colors.white),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: "UpComing"),
            Tab(text: "Ongoing"),
            Tab(text: "Completed"),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: AppInsets.all(all: 16),
            padding: AppInsets.all(all: 16),
            decoration: BoxDecoration(
              color: AppColors.appColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildCountItem('UpComing', picked.toString()),
                _buildCountItem('Ongoing', accepted.toString()),
                _buildCountItem('Completed', delivered.toString()),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildRideList('picked'),
                _buildRideList('accepted'),
                _buildRideList('delivered'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
