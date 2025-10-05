import 'package:flutter/material.dart';

class RideDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> rideData;

  const RideDetailsScreen({Key? key, required this.rideData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (rideData['status']) {
      case 'Ongoing':
        statusColor = Colors.green;
        break;
      case 'Pending':
        statusColor = Colors.orange;
        break;
      case 'Completed':
        statusColor = Colors.blue;
        break;
      default:
        statusColor = Colors.grey;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          rideData['id'],
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey.shade800
            : const Color(0xFF1565C0),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {
              // Share ride details
            },
            icon: const Icon(Icons.share),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: statusColor.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getStatusIcon(rideData['status']),
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Status',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.grey.shade400
                              : Colors.grey.shade600,
                        ),
                      ),
                      Text(
                        rideData['status'],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Customer Information
            _buildSection(
              context,
              title: 'Customer Information',
              children: [
                _buildInfoRow(
                  context,
                  icon: Icons.person,
                  label: 'Name',
                  value: rideData['customer'],
                ),
                const SizedBox(height: 8),
                _buildInfoRow(
                  context,
                  icon: Icons.phone,
                  label: 'Phone',
                  value: '+91 9876543210', // You can add phone to rideData
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Route Information
            _buildSection(
              context,
              title: 'Route Information',
              children: [
                _buildRouteInfo(context),
                const SizedBox(height: 12),
                _buildInfoRow(
                  context,
                  icon: Icons.straighten,
                  label: 'Distance',
                  value: rideData['distance'] ?? '8.5 km',
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Driver Information
            _buildSection(
              context,
              title: 'Driver Information',
              children: [
                _buildInfoRow(
                  context,
                  icon: Icons.person,
                  label: 'Driver',
                  value: rideData['driver'] ?? 'Not Assigned',
                ),
                if (rideData['driver'] != 'Not Assigned') ...[
                  const SizedBox(height: 8),
                  _buildInfoRow(
                    context,
                    icon: Icons.directions_car,
                    label: 'Vehicle',
                    value:
                        'Toyota Innova - KA 01 AB 1234', // You can add this to rideData
                  ),
                  const SizedBox(height: 8),
                  _buildInfoRow(
                    context,
                    icon: Icons.star,
                    label: 'Rating',
                    value: '4.8 ★',
                  ),
                ],
              ],
            ),

            const SizedBox(height: 20),

            // Payment Information
            _buildSection(
              context,
              title: 'Payment Information',
              children: [
                _buildInfoRow(
                  context,
                  icon: Icons.currency_rupee,
                  label: 'Fare',
                  value: rideData['fare'],
                ),
                const SizedBox(height: 8),
                _buildInfoRow(
                  context,
                  icon: Icons.payment,
                  label: 'Payment Method',
                  value: 'Cash', // You can add this to rideData
                ),
                const SizedBox(height: 8),
                _buildInfoRow(
                  context,
                  icon: Icons.receipt,
                  label: 'Platform Fee',
                  value:
                      '₹${(int.parse(rideData['fare'].replaceAll('₹', '').replaceAll(',', '')) * 0.1).toInt()}',
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Timeline
            _buildSection(
              context,
              title: 'Timeline',
              children: [
                _buildTimelineItem(
                  context,
                  time: rideData['time'],
                  event: 'Ride Requested',
                  isCompleted: true,
                ),
                _buildTimelineItem(
                  context,
                  time: rideData['status'] != 'Pending'
                      ? '${rideData['time']} +2 mins'
                      : null,
                  event: 'Driver Assigned',
                  isCompleted: rideData['status'] != 'Pending',
                ),
                _buildTimelineItem(
                  context,
                  time: rideData['status'] == 'Completed'
                      ? '${rideData['time']} +5 mins'
                      : null,
                  event: 'Ride Started',
                  isCompleted: rideData['status'] == 'Completed',
                ),
                _buildTimelineItem(
                  context,
                  time: rideData['status'] == 'Completed'
                      ? '${rideData['time']} +25 mins'
                      : null,
                  event: 'Ride Completed',
                  isCompleted: rideData['status'] == 'Completed',
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Action Buttons
            if (rideData['status'] != 'Completed') ...[
              Row(
                children: [
                  if (rideData['status'] == 'Pending') ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          _cancelRide(context);
                        },
                        icon: const Icon(Icons.cancel),
                        label: const Text('Cancel Ride'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _contactDriver(context);
                      },
                      icon: const Icon(Icons.phone, color: Colors.white),
                      label: const Text(
                        'Contact Driver',
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            Theme.of(context).brightness == Brightness.dark
                            ? Colors.blue.shade700
                            : const Color(0xFF1565C0),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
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
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey.shade400
              : Colors.grey.shade600,
        ),
        const SizedBox(width: 12),
        Text(
          '$label:',
          style: TextStyle(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.grey.shade400
                : Colors.grey.shade600,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRouteInfo(BuildContext context) {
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
                    rideData['pickup'],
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
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          height: 20,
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
                    rideData['destination'],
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

  Widget _buildTimelineItem(
    BuildContext context, {
    String? time,
    required String event,
    required bool isCompleted,
  }) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: isCompleted
                ? (Theme.of(context).brightness == Brightness.dark
                      ? Colors.blue.shade700
                      : const Color(0xFF1565C0))
                : (Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey.shade600
                      : Colors.grey.shade300),
            shape: BoxShape.circle,
          ),
          child: isCompleted
              ? const Icon(Icons.check, color: Colors.white, size: 12)
              : null,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                event,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: isCompleted
                      ? (Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Colors.black87)
                      : (Theme.of(context).brightness == Brightness.dark
                            ? Colors.grey.shade400
                            : Colors.grey.shade600),
                ),
              ),
              if (time != null)
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.grey.shade400
                        : Colors.grey.shade600,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'Ongoing':
        return Icons.directions_car;
      case 'Pending':
        return Icons.access_time;
      case 'Completed':
        return Icons.check_circle;
      default:
        return Icons.help;
    }
  }

  void _cancelRide(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Ride'),
        content: const Text('Are you sure you want to cancel this ride?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Ride cancelled successfully'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );
  }

  void _contactDriver(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Contact Driver',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.phone, color: Colors.green),
              title: const Text('Call Driver'),
              onTap: () {
                Navigator.pop(context);
                // Implement call functionality
              },
            ),
            ListTile(
              leading: const Icon(Icons.message, color: Colors.blue),
              title: const Text('Send Message'),
              onTap: () {
                Navigator.pop(context);
                // Implement messaging functionality
              },
            ),
          ],
        ),
      ),
    );
  }
}
