import 'package:flutter/material.dart';

class DriverDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> driverData;

  const DriverDetailsScreen({Key? key, required this.driverData})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (driverData['status']) {
      case 'Active':
        statusColor = Colors.green;
        break;
      case 'Busy':
        statusColor = Colors.orange;
        break;
      case 'Offline':
        statusColor = Colors.red;
        break;
      default:
        statusColor = Colors.grey;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          driverData['name'],
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey.shade800
            : const Color(0xFF1565C0),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {
              _showContactOptions(context);
            },
            icon: const Icon(Icons.phone),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Driver Profile Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: Theme.of(context).brightness == Brightness.dark
                      ? [Colors.grey.shade800, Colors.grey.shade700]
                      : [const Color(0xFF1565C0), const Color(0xFF0D47A1)],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: Text(
                      driverData['name']
                          .split(' ')
                          .map((name) => name[0])
                          .take(2)
                          .join(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.grey.shade700
                            : const Color(0xFF1565C0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    driverData['name'],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      driverData['status'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        driverData['rating'].toString(),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '(${driverData['totalRides']} rides)',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Personal Information
            _buildSection(
              context,
              title: 'Personal Information',
              children: [
                _buildInfoRow(
                  context,
                  icon: Icons.badge,
                  label: 'Driver ID',
                  value: driverData['id'],
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  context,
                  icon: Icons.phone,
                  label: 'Phone',
                  value: driverData['phone'],
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  context,
                  icon: Icons.email,
                  label: 'Email',
                  value: 'driver@example.com', // Add to driverData if needed
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  context,
                  icon: Icons.location_on,
                  label: 'Address',
                  value:
                      '123 Driver Street, City', // Add to driverData if needed
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Vehicle Information
            _buildSection(
              context,
              title: 'Vehicle Information',
              children: [
                _buildInfoRow(
                  context,
                  icon: Icons.directions_car,
                  label: 'Vehicle',
                  value: driverData['vehicle'],
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  context,
                  icon: Icons.confirmation_number,
                  label: 'License Plate',
                  value: 'KA 01 AB 1234', // Add to driverData if needed
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  context,
                  icon: Icons.card_membership,
                  label: 'License Number',
                  value: driverData['license'],
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  context,
                  icon: Icons.color_lens,
                  label: 'Vehicle Color',
                  value: 'White', // Add to driverData if needed
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Performance Stats
            _buildSection(
              context,
              title: 'Performance Statistics',
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        context,
                        title: 'Total Rides',
                        value: driverData['totalRides'].toString(),
                        icon: Icons.directions_car,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildStatCard(
                        context,
                        title: 'Rating',
                        value: driverData['rating'].toString(),
                        icon: Icons.star,
                        color: Colors.amber,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        context,
                        title: 'Earnings',
                        value: driverData['earnings'],
                        icon: Icons.currency_rupee,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildStatCard(
                        context,
                        title: 'This Month',
                        value: '45', // Add to driverData if needed
                        icon: Icons.calendar_month,
                        color: Colors.purple,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Recent Activity
            _buildSection(
              context,
              title: 'Recent Activity',
              children: [
                _buildActivityItem(
                  context,
                  time: '2 hours ago',
                  activity: 'Completed ride to Airport Terminal',
                  icon: Icons.check_circle,
                  iconColor: Colors.green,
                ),
                const SizedBox(height: 8),
                _buildActivityItem(
                  context,
                  time: '4 hours ago',
                  activity: 'Started ride from Downtown Mall',
                  icon: Icons.play_circle,
                  iconColor: Colors.blue,
                ),
                const SizedBox(height: 8),
                _buildActivityItem(
                  context,
                  time: '6 hours ago',
                  activity: 'Came online',
                  icon: Icons.online_prediction,
                  iconColor: Colors.green,
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _showDriverActions(context);
                    },
                    icon: const Icon(Icons.settings),
                    label: const Text('Manage'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor:
                          Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey.shade300
                          : Colors.grey.shade700,
                      side: BorderSide(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.grey.shade600
                            : Colors.grey.shade300,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _showContactOptions(context);
                    },
                    icon: const Icon(Icons.phone, color: Colors.white),
                    label: const Text(
                      'Contact',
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

  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black87,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey.shade400
                  : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(
    BuildContext context, {
    required String time,
    required String activity,
    required IconData icon,
    required Color iconColor,
  }) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                activity,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black87,
                ),
              ),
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

  void _showContactOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Contact ${driverData['name']}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.phone, color: Colors.green),
              title: const Text('Call Driver'),
              subtitle: Text(driverData['phone']),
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

  void _showDriverActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Manage ${driverData['name']}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.edit, color: Colors.blue),
              title: const Text('Edit Profile'),
              onTap: () {
                Navigator.pop(context);
                // Navigate to edit driver profile
              },
            ),
            ListTile(
              leading: const Icon(Icons.history, color: Colors.orange),
              title: const Text('View Ride History'),
              onTap: () {
                Navigator.pop(context);
                // Navigate to driver ride history
              },
            ),
            ListTile(
              leading: const Icon(Icons.assignment, color: Colors.purple),
              title: const Text('Assign Ride'),
              onTap: () {
                Navigator.pop(context);
                // Navigate to assign ride
              },
            ),
            if (driverData['status'] == 'Active')
              ListTile(
                leading: const Icon(Icons.pause_circle, color: Colors.red),
                title: const Text('Suspend Driver'),
                onTap: () {
                  Navigator.pop(context);
                  _showSuspendConfirmation(context);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _showSuspendConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Suspend ${driverData['name']}'),
        content: const Text(
          'Are you sure you want to suspend this driver? They will not be able to accept new rides.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${driverData['name']} has been suspended'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            child: const Text('Suspend'),
          ),
        ],
      ),
    );
  }
}
