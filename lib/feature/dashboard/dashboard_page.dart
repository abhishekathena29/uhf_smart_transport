import 'package:flutter/material.dart';

class UHFSensor {
  final String id;
  final String name;
  final String status;
  final DateTime lastUpdate;

  UHFSensor({
    required this.id,
    required this.name,
    required this.status,
    required this.lastUpdate,
  });
}

class UHFSensorDashboard extends StatelessWidget {
  UHFSensorDashboard({super.key});
  final List<UHFSensor> sensors = [
    UHFSensor(
      id: 'UHF001',
      name: 'Warehouse Sensor A',
      status: 'Active',
      lastUpdate: DateTime.now().subtract(Duration(minutes: 2)),
    ),
    UHFSensor(
      id: 'UHF002',
      name: 'Loading Dock Sensor',
      status: 'Active',
      lastUpdate: DateTime.now().subtract(Duration(minutes: 5)),
    ),
    UHFSensor(
      id: 'UHF003',
      name: 'Storage Area Monitor',
      status: 'Warning',
      lastUpdate: DateTime.now().subtract(Duration(minutes: 15)),
    ),
    UHFSensor(
      id: 'UHF004',
      name: 'Exit Gate Reader',
      status: 'Active',
      lastUpdate: DateTime.now().subtract(Duration(minutes: 1)),
    ),
    UHFSensor(
      id: 'UHF005',
      name: 'Inventory Scanner',
      status: 'Offline',
      lastUpdate: DateTime.now().subtract(Duration(hours: 2)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          'UHF Sensor Dashboard',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: Color(0xFF1E293B),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSummaryCards(),
            SizedBox(height: 24),
            Text(
              'Sensor Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E293B),
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: sensors.length,
                itemBuilder: (context, index) {
                  return _buildSensorCard(sensors[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards() {
    int activeSensors = sensors.where((s) => s.status == 'Active').length;
    int warningSensors = sensors.where((s) => s.status == 'Warning').length;
    int offlineSensors = sensors.where((s) => s.status == 'Offline').length;

    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            'Active',
            activeSensors.toString(),
            Color(0xFF10B981),
            Icons.check_circle_outline,
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _buildSummaryCard(
            'Warning',
            warningSensors.toString(),
            Color(0xFFF59E0B),
            Icons.warning_amber_outlined,
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _buildSummaryCard(
            'Offline',
            offlineSensors.toString(),
            Color(0xFFEF4444),
            Icons.error_outline,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSensorCard(UHFSensor sensor) {
    Color statusColor = sensor.status == 'Active'
        ? Color(0xFF10B981)
        : sensor.status == 'Warning'
        ? Color(0xFFF59E0B)
        : Color(0xFFEF4444);

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sensor.name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    sensor.id,
                    style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  sensor.status,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            'Last Update:  ${_formatTime(sensor.lastUpdate)}',
            style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    Duration diff = DateTime.now().difference(dateTime);
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else {
      return '${diff.inDays}d ago';
    }
  }
}
