import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../constants/app_constants.dart';
import '../../models/loan_model.dart';

class MilestonesScreen extends StatefulWidget {
  final LoanModel loan;

  const MilestonesScreen({super.key, required this.loan});

  @override
  State<MilestonesScreen> createState() => _MilestonesScreenState();
}

class _MilestonesScreenState extends State<MilestonesScreen> {
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final startDate = widget.loan.startDate;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Milestones'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Header Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            decoration: BoxDecoration(
              gradient: AppConstants.primaryGradient,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(AppConstants.radiusLarge),
                bottomRight: Radius.circular(AppConstants.radiusLarge),
              ),
            ),
            child: Column(
              children: [
                Text(
                  '${widget.loan.daysPaid} / ${widget.loan.totalDays}',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'Days Completed',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeLarge,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                  child: LinearProgressIndicator(
                    value: widget.loan.progressPercentage / 100,
                    backgroundColor: Colors.white.withOpacity(0.3),
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    minHeight: 8,
                  ),
                ),
              ],
            ),
          ),

          // Milestones List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              itemCount: widget.loan.totalDays,
              itemBuilder: (context, index) {
                final dayNumber = index + 1;
                final dayDate = startDate.add(Duration(days: index));
                final isPaid = dayNumber <= widget.loan.daysPaid;
                final isToday = _isSameDay(dayDate, now);
                final isUnlocked = dayDate.isBefore(now) ||
                    _isSameDay(dayDate, now);
                final isLocked = !isUnlocked;

                return _buildMilestoneCard(
                  dayNumber: dayNumber,
                  date: dayDate,
                  isPaid: isPaid,
                  isToday: isToday,
                  isUnlocked: isUnlocked,
                  isLocked: isLocked,
                  amount: widget.loan.dailyAmount,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  Widget _buildMilestoneCard({
    required int dayNumber,
    required DateTime date,
    required bool isPaid,
    required bool isToday,
    required bool isUnlocked,
    required bool isLocked,
    required double amount,
  }) {
    Color cardColor;
    IconData icon;
    String status;

    if (isPaid) {
      cardColor = AppConstants.successColor;
      icon = Icons.check_circle;
      status = 'Paid';
    } else if (isToday) {
      cardColor = AppConstants.warningColor;
      icon = Icons.access_time;
      status = 'Due Today';
    } else if (isUnlocked) {
      cardColor = AppConstants.errorColor;
      icon = Icons.warning;
      status = 'Overdue';
    } else {
      cardColor = Colors.grey;
      icon = Icons.lock;
      status = 'Locked';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        side: isToday
            ? BorderSide(color: cardColor, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        onTap: isToday && !isPaid
            ? () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Go to payment screen to make payment'),
                    backgroundColor: AppConstants.infoColor,
                  ),
                );
              }
            : null,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Row(
            children: [
              // Day Number Circle
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: cardColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                  border: Border.all(
                    color: cardColor,
                    width: 2,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Day',
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeSmall,
                        color: cardColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '$dayNumber',
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeLarge,
                        fontWeight: FontWeight.bold,
                        color: cardColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppConstants.paddingMedium),

              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateFormat('EEE, dd MMM yyyy').format(date),
                      style: const TextStyle(
                        fontSize: AppConstants.fontSizeMedium,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '₹${amount.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: AppConstants.fontSizeLarge,
                        fontWeight: FontWeight.bold,
                        color: AppConstants.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          icon,
                          size: 16,
                          color: cardColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          status,
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeSmall,
                            color: cardColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Status Icon
              Container(
                padding: const EdgeInsets.all(AppConstants.paddingSmall),
                decoration: BoxDecoration(
                  color: cardColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                ),
                child: Icon(
                  icon,
                  color: cardColor,
                  size: 30,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

