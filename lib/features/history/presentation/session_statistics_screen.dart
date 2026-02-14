import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../tracker/data/models/session.dart';

class SessionStatisticsScreen extends StatelessWidget {
  final Session session;

  const SessionStatisticsScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    final totalProblems = session.grades.fold(0, (sum, g) => sum + g.count);
    // Calculate V-Points (sum of grade value * count) - assuming label is number
    int vPoints = 0;
    for (var g in session.grades) {
      final val = int.tryParse(g.label) ?? 0;
      vPoints += val * g.count;
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(session.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Cards
            Row(
              children: [
                Expanded(
                  child: _SummaryCard(
                    title: 'Total Sends',
                    value: '$totalProblems',
                    icon: Icons.check_circle_outline,
                    color: Colors.cyan,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _SummaryCard(
                    title: 'V-Points',
                    value: '$vPoints',
                    icon: Icons.star_border,
                    color: Colors.pink,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _SummaryCard(
                    title: 'Duration',
                    value: '${session.durationMinutes}m',
                    icon: Icons.timer_outlined,
                    color: Colors.amber,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Grade Distribution Chart
            Text('Grade Distribution', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            SizedBox(
              height: 250,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: (session.grades.map((e) => e.count).reduce((a, b) => a > b ? a : b) + 2).toDouble(),
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (group) => Colors.blueGrey,
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (double value, TitleMeta meta) {
                          if (value.toInt() >= 0 && value.toInt() < session.grades.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                'V${session.grades[value.toInt()].label}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            );
                          }
                          return const SizedBox();
                        },
                      ),
                    ),
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  barGroups: session.grades.asMap().entries.map((entry) {
                    return BarChartGroupData(
                      x: entry.key,
                      barRods: [
                        BarChartRodData(
                          toY: entry.value.count.toDouble(),
                          color: Theme.of(context).colorScheme.primary,
                          width: 20,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                          backDrawRodData: BackgroundBarChartRodData(
                             show: true,
                             toY: (session.grades.map((e) => e.count).reduce((a, b) => a > b ? a : b) + 2).toDouble(),
                             color: Colors.white.withValues(alpha: 0.05),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Timeline Chart (if events exist)
            if (session.events.isNotEmpty) ...[
               Text('Sends Over Time', style: Theme.of(context).textTheme.titleLarge),
               const SizedBox(height: 16),
               SizedBox(
                 height: 200,
                 child: _buildTimelineChart(context),
               ),
            ] else ...[
               const SizedBox(height: 20),
               const Center(child: Text('No detailed timeline data for this session.', style: TextStyle(color: Colors.white54))),
            ],
            
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineChart(BuildContext context) {
    // Sort events
    final events = List<SessionEvent>.from(session.events)..sort((a, b) => a.timestamp.compareTo(b.timestamp));
    if (events.isEmpty) return const SizedBox();

    final startTime = session.startTime;
    // X axis: minutes from start
    // Y axis: cumulative sends OR just points
    // Let's do Cumulative Sends for now
    
    List<FlSpot> spots = [];
    int cumulative = 0;
    
    // Add start point
    spots.add(const FlSpot(0, 0));
    
    for (var event in events) {
      final diff = event.timestamp.difference(startTime).inMinutes.toDouble();
      cumulative++;
      spots.add(FlSpot(diff, cumulative.toDouble()));
    }
    
    // Add end point (current time or completed time)
    final endTime = session.completedTime ?? DateTime.now();
    final totalDuration = endTime.difference(startTime).inMinutes.toDouble();
    if (totalDuration > spots.last.x) {
      spots.add(FlSpot(totalDuration, cumulative.toDouble()));
    }

    return LineChart(
      LineChartData(
        minX: 0,
        maxX: totalDuration + 5, // padding
        minY: 0,
        maxY: cumulative.toDouble() + 1,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.white.withValues(alpha: 0.1),
            strokeWidth: 1,
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 30, // every 30 mins
              getTitlesWidget: (value, meta) {
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text('${value.toInt()}m', style: const TextStyle(fontSize: 10)),
                );
              },
            ),
          ),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: Theme.of(context).colorScheme.secondary,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.2),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          )),
          const SizedBox(height: 4),
          Text(title, style: Theme.of(context).textTheme.bodySmall?.copyWith(
             color: Colors.white70
          )),
        ],
      ),
    );
  }
}
