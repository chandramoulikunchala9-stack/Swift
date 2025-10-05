import 'package:flutter/material.dart';

class ActiveRideScreen extends StatefulWidget {
  const ActiveRideScreen({Key? key}) : super(key: key);

  @override
  State<ActiveRideScreen> createState() => _ActiveRideScreenState();
}

class _ActiveRideScreenState extends State<ActiveRideScreen> {
  String _currentStatus =
      'heading_to_pickup'; // heading_to_pickup, arrived_at_pickup, trip_started, trip_completed

  // Sample active ride data
  final Map<String, dynamic> currentRide = {
    'id': 'TRIP001',
    'customer': 'John Doe',
    'customerPhone': '+91 9876543210',
    'pickup': 'Central Mall, MG Road',
    'destination': 'Kempegowda International Airport',
    'fare': '₹680',
    'distance': '22.3 km',
    'estimatedTime': '45 min',
    'customerRating': 4.8,
    'tripStartTime': DateTime.now().subtract(const Duration(minutes: 15)),
    'pickupInstructions': 'Near Starbucks, main entrance',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentStatus == 'no_active_ride'
          ? _buildNoActiveRide()
          : _buildActiveRideInterface(),
    );
  }

  Widget _buildNoActiveRide() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.directions_car_outlined,
            size: 80,
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.grey.shade600
                : Colors.grey.shade400,
          ),
          const SizedBox(height: 24),
          Text(
            'No Active Ride',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'You don\'t have any active rides.\nCheck available rides to start earning!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey.shade400
                  : Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {
              // Navigate to available rides tab
            },
            icon: const Icon(Icons.search, color: Colors.white),
            label: const Text(
              'Find Rides',
              style: TextStyle(color: Colors.white),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? Colors.blue.shade700
                  : const Color(0xFF1565C0),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveRideInterface() {
    return Column(
      children: [
        // Trip Status Header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: Theme.of(context).brightness == Brightness.dark
                  ? [Colors.green.shade800, Colors.green.shade700]
                  : [Colors.green.shade600, Colors.green.shade700],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Text(
                  _getStatusTitle(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _getStatusSubtitle(),
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 16),
                Text(
                  currentRide['id'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Customer Information Card
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.grey.shade800
                : Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade700
                    : Colors.grey.shade200,
                child: Text(
                  currentRide['customer']
                      .split(' ')
                      .map((name) => name[0])
                      .take(2)
                      .join(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black87,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentRide['customer'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          currentRide['customerRating'].toString(),
                          style: TextStyle(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                ? Colors.grey.shade300
                                : Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: () => _callCustomer(),
                    icon: const Icon(Icons.phone, color: Colors.green),
                  ),
                  IconButton(
                    onPressed: () => _messageCustomer(),
                    icon: const Icon(Icons.message, color: Colors.blue),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Route Information
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.grey.shade800
                : Colors.white,
            borderRadius: BorderRadius.circular(12),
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
              Text(
                'Trip Details',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              _buildRouteInfo(),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTripDetail(
                    'Distance',
                    currentRide['distance'],
                    Icons.straighten,
                  ),
                  _buildTripDetail(
                    'Time',
                    currentRide['estimatedTime'],
                    Icons.access_time,
                  ),
                  _buildTripDetail(
                    'Fare',
                    currentRide['fare'],
                    Icons.currency_rupee,
                  ),
                ],
              ),
            ],
          ),
        ),

        const Spacer(),

        // Action Buttons
        Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              if (_currentStatus == 'heading_to_pickup') ...[
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _arrivedAtPickup(),
                    icon: const Icon(Icons.location_on, color: Colors.white),
                    label: const Text(
                      'I\'ve Arrived at Pickup',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _navigateToPickup(),
                    icon: const Icon(Icons.navigation),
                    label: const Text('Navigate to Pickup'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor:
                          Theme.of(context).brightness == Brightness.dark
                          ? Colors.blue.shade400
                          : const Color(0xFF1565C0),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ] else if (_currentStatus == 'arrived_at_pickup') ...[
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _startTrip(),
                    icon: const Icon(Icons.play_arrow, color: Colors.white),
                    label: const Text(
                      'Start Trip',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _callCustomer(),
                    icon: const Icon(Icons.phone),
                    label: const Text('Call Customer'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ] else if (_currentStatus == 'trip_started') ...[
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _endTrip(),
                    icon: const Icon(Icons.stop, color: Colors.white),
                    label: const Text(
                      'End Trip',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _navigateToDestination(),
                    icon: const Icon(Icons.navigation),
                    label: const Text('Navigate to Destination'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor:
                          Theme.of(context).brightness == Brightness.dark
                          ? Colors.blue.shade400
                          : const Color(0xFF1565C0),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => _reportIssue(),
                child: Text(
                  'Report an Issue',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRouteInfo() {
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pickup',
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey.shade400
                          : Colors.grey.shade600,
                    ),
                  ),
                  Text(
                    currentRide['pickup'],
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black87,
                    ),
                  ),
                  if (currentRide['pickupInstructions'] != null)
                    Text(
                      currentRide['pickupInstructions'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.blue.shade400
                            : Colors.blue.shade600,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          height: 30,
          width: 2,
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey.shade600
              : Colors.grey.shade300,
        ),
        Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Destination',
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey.shade400
                          : Colors.grey.shade600,
                    ),
                  ),
                  Text(
                    currentRide['destination'],
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTripDetail(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey.shade400
              : Colors.grey.shade600,
          size: 20,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white
                : Colors.black87,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.grey.shade400
                : Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  String _getStatusTitle() {
    switch (_currentStatus) {
      case 'heading_to_pickup':
        return 'Heading to Pickup';
      case 'arrived_at_pickup':
        return 'Arrived at Pickup';
      case 'trip_started':
        return 'Trip in Progress';
      case 'trip_completed':
        return 'Trip Completed';
      default:
        return 'Active Ride';
    }
  }

  String _getStatusSubtitle() {
    switch (_currentStatus) {
      case 'heading_to_pickup':
        return 'Navigate to pickup location';
      case 'arrived_at_pickup':
        return 'Waiting for passenger';
      case 'trip_started':
        return 'Taking passenger to destination';
      case 'trip_completed':
        return 'Ride completed successfully';
      default:
        return '';
    }
  }

  void _arrivedAtPickup() {
    setState(() {
      _currentStatus = 'arrived_at_pickup';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Marked as arrived. Waiting for passenger.'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _startTrip() {
    setState(() {
      _currentStatus = 'trip_started';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Trip started! Navigate to destination.'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _endTrip() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End Trip'),
        content: const Text('Are you sure you want to end this trip?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentStatus = 'trip_completed';
              });
              _showTripSummary();
            },
            child: const Text('End Trip'),
          ),
        ],
      ),
    );
  }

  void _showTripSummary() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Trip Completed!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Trip ${currentRide['id']} completed successfully'),
            const SizedBox(height: 16),
            Text('Fare Earned: ${currentRide['fare']}'),
            const SizedBox(height: 8),
            const Text('Please rate your passenger:'),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    // Handle rating
                  },
                  icon: Icon(Icons.star, color: Colors.amber),
                );
              }),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentStatus = 'no_active_ride';
              });
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  void _navigateToPickup() {
    // Open navigation app
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening navigation to pickup location...')),
    );
  }

  void _navigateToDestination() {
    // Open navigation app
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening navigation to destination...')),
    );
  }

  void _callCustomer() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Calling ${currentRide['customer']}...')),
    );
  }

  void _messageCustomer() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sending message to ${currentRide['customer']}...'),
      ),
    );
  }

  void _reportIssue() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Report Issue'),
        content: const Text('What kind of issue would you like to report?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Issue reported successfully')),
              );
            },
            child: const Text('Report'),
          ),
        ],
      ),
    );
  }
}
