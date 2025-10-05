import 'package:flutter/material.dart';
import 'driver_ride_details_screen.dart';

class AvailableRidesTab extends StatefulWidget {
  const AvailableRidesTab({Key? key}) : super(key: key);

  @override
  State<AvailableRidesTab> createState() => _AvailableRidesTabState();
}

class _AvailableRidesTabState extends State<AvailableRidesTab> {
  String _sortBy = 'distance'; // distance, fare, time
  String _filterLocation = 'all';

  final List<Map<String, dynamic>> availableRides = [
    {
      'id': 'RIDE001',
      'pickup': 'Central Mall',
      'destination': 'Tech Park Bangalore',
      'distance': '8.5 km',
      'estimatedTime': '25 min',
      'fare': '₹320',
      'surgeMultiplier': 1.0,
      'customerRating': 4.8,
      'requestTime': '2 min ago',
      'priority': 'high',
      'vehicleType': 'sedan',
    },
    {
      'id': 'RIDE002',
      'pickup': 'Railway Station',
      'destination': 'Airport Terminal 1',
      'distance': '22.3 km',
      'estimatedTime': '45 min',
      'fare': '₹680',
      'surgeMultiplier': 1.5,
      'customerRating': 4.6,
      'requestTime': '5 min ago',
      'priority': 'medium',
      'vehicleType': 'suv',
    },
    {
      'id': 'RIDE003',
      'pickup': 'MG Road',
      'destination': 'Electronic City',
      'distance': '15.7 km',
      'estimatedTime': '35 min',
      'fare': '₹450',
      'surgeMultiplier': 1.2,
      'customerRating': 4.9,
      'requestTime': '1 min ago',
      'priority': 'high',
      'vehicleType': 'hatchback',
    },
    {
      'id': 'RIDE004',
      'pickup': 'Koramangala',
      'destination': 'Whitefield',
      'distance': '18.2 km',
      'estimatedTime': '40 min',
      'fare': '₹520',
      'surgeMultiplier': 1.0,
      'customerRating': 4.7,
      'requestTime': '3 min ago',
      'priority': 'medium',
      'vehicleType': 'sedan',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Filter and Sort Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey.shade800
                  : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.list_alt,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.blue.shade400
                          : const Color(0xFF1565C0),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Available Rides',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Colors.black87,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${availableRides.length} rides',
                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildFilterDropdown()),
                    const SizedBox(width: 12),
                    Expanded(child: _buildSortDropdown()),
                  ],
                ),
              ],
            ),
          ),

          // Rides List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: availableRides.length,
              itemBuilder: (context, index) {
                final ride = availableRides[index];
                return _buildRideCard(ride);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey.shade600
              : Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButton<String>(
        value: _filterLocation,
        isExpanded: true,
        underline: const SizedBox(),
        icon: Icon(
          Icons.filter_list,
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey.shade400
              : Colors.grey.shade600,
        ),
        items: const [
          DropdownMenuItem(value: 'all', child: Text('All Areas')),
          DropdownMenuItem(value: 'nearby', child: Text('Nearby (5km)')),
          DropdownMenuItem(value: 'city', child: Text('City Center')),
          DropdownMenuItem(value: 'airport', child: Text('Airport')),
        ],
        onChanged: (value) {
          setState(() {
            _filterLocation = value!;
          });
        },
      ),
    );
  }

  Widget _buildSortDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey.shade600
              : Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButton<String>(
        value: _sortBy,
        isExpanded: true,
        underline: const SizedBox(),
        icon: Icon(
          Icons.sort,
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey.shade400
              : Colors.grey.shade600,
        ),
        items: const [
          DropdownMenuItem(value: 'distance', child: Text('Distance')),
          DropdownMenuItem(value: 'fare', child: Text('Fare')),
          DropdownMenuItem(value: 'time', child: Text('Request Time')),
        ],
        onChanged: (value) {
          setState(() {
            _sortBy = value!;
          });
        },
      ),
    );
  }

  Widget _buildRideCard(Map<String, dynamic> ride) {
    final isPriority = ride['priority'] == 'high';
    final hasSurge = ride['surgeMultiplier'] > 1.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey.shade800
            : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isPriority ? Border.all(color: Colors.orange, width: 2) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Text(
                ride['id'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black87,
                ),
              ),
              const SizedBox(width: 8),
              if (isPriority)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'PRIORITY',
                    style: TextStyle(
                      color: Colors.orange,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              const Spacer(),
              Text(
                ride['requestTime'],
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey.shade400
                      : Colors.grey.shade600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Route Information
          _buildRoute(ride['pickup'], ride['destination']),

          const SizedBox(height: 16),

          // Trip Details Row
          Row(
            children: [
              Expanded(
                child: _buildDetailItem(
                  icon: Icons.straighten,
                  label: ride['distance'],
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  icon: Icons.access_time,
                  label: ride['estimatedTime'],
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  icon: Icons.star,
                  label: ride['customerRating'].toString(),
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  icon: Icons.directions_car,
                  label: ride['vehicleType'],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Fare and Actions Row
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        ride['fare'],
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.green.shade400
                              : Colors.green.shade600,
                        ),
                      ),
                      if (hasSurge) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${ride['surgeMultiplier']}x SURGE',
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  Text(
                    'Base fare + surge',
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey.shade400
                          : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DriverRideDetailsScreen(rideData: ride),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor:
                          Theme.of(context).brightness == Brightness.dark
                          ? Colors.blue.shade400
                          : const Color(0xFF1565C0),
                      side: BorderSide(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.blue.shade400
                            : const Color(0xFF1565C0),
                      ),
                    ),
                    child: const Text('Details'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () => _showAcceptDialog(ride),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          Theme.of(context).brightness == Brightness.dark
                          ? Colors.blue.shade700
                          : const Color(0xFF1565C0),
                    ),
                    child: const Text(
                      'Accept',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRoute(String pickup, String destination) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                pickup,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black87,
                ),
              ),
            ),
          ],
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
          height: 20,
          width: 2,
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.grey.shade600
                : Colors.grey.shade300,
          ),
        ),
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                destination,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailItem({required IconData icon, required String label}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 16,
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey.shade400
              : Colors.grey.shade600,
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey.shade300
                  : Colors.grey.shade700,
            ),
          ),
        ),
      ],
    );
  }

  void _showAcceptDialog(Map<String, dynamic> ride) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Accept Ride Request'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ride ID: ${ride['id']}'),
            const SizedBox(height: 8),
            Text('From: ${ride['pickup']}'),
            Text('To: ${ride['destination']}'),
            const SizedBox(height: 8),
            Text('Distance: ${ride['distance']}'),
            Text('Estimated Time: ${ride['estimatedTime']}'),
            Text('Fare: ${ride['fare']}'),
            const SizedBox(height: 8),
            const Text(
              'By accepting this ride, you agree to pick up the passenger within 10 minutes.',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Ride ${ride['id']} accepted! Navigate to pickup location.',
                  ),
                  backgroundColor: Colors.green,
                  action: SnackBarAction(
                    label: 'Navigate',
                    textColor: Colors.white,
                    onPressed: () {
                      // Open navigation app
                    },
                  ),
                ),
              );
            },
            child: const Text('Accept Ride'),
          ),
        ],
      ),
    );
  }
}
