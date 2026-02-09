import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../constants/app_constants.dart';
import '../../models/loan_model.dart';
import '../../services/auth_service.dart';
import '../../services/loan_service.dart';
import '../auth/login_screen.dart';
import 'loan_payment_screen.dart';
import 'milestones_screen.dart';

class CustomerDashboardScreen extends StatefulWidget {
  const CustomerDashboardScreen({super.key});

  @override
  State<CustomerDashboardScreen> createState() => _CustomerDashboardScreenState();
}

class _CustomerDashboardScreenState extends State<CustomerDashboardScreen> {
  final _authService = AuthService();
  final _loanService = LoanService();
  
  List<LoanModel> _loans = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadLoans();
  }

  Future<void> _loadLoans() async {
    setState(() => _isLoading = true);
    
    final user = _authService.currentUser;
    if (user == null) return;

    final result = await _loanService.getCustomerLoans(user.customerId ?? user.id);
    
    if (result['success']) {
      setState(() {
        _loans = result['loans'];
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message']),
            backgroundColor: AppConstants.errorColor,
          ),
        );
      }
    }
  }

  Future<void> _handleLogout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text(AppConstants.msgConfirmLogout),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.errorColor,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _authService.logout();
      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;
    final activeLoan = _loans.isNotEmpty && _loans.first.isActive ? _loans.first : null;

    return Scaffold(
      backgroundColor: AppConstants.backgroundColorLight,
      appBar: AppBar(
        title: const Text('My Dashboard'),
        elevation: 0,
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: AppConstants.textWhite,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _handleLogout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadLoans,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : CustomScrollView(
                slivers: [
                  // Header Section
                  SliverToBoxAdapter(
                    child: Container(
                      padding: const EdgeInsets.all(AppConstants.paddingLarge),
                      decoration: BoxDecoration(
                        gradient: AppConstants.primaryGradient,
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(AppConstants.radiusLarge),
                          bottomRight: Radius.circular(AppConstants.radiusLarge),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  Icons.person,
                                  size: 35,
                                  color: AppConstants.primaryColor,
                                ),
                              ),
                              const SizedBox(width: AppConstants.paddingMedium),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Welcome, ${user?.name ?? 'User'}',
                                      style: const TextStyle(
                                        fontSize: AppConstants.fontSizeTitle,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    if (user?.customerId != null)
                                      Text(
                                        'ID: ${user!.customerId}',
                                        style: const TextStyle(
                                          fontSize: AppConstants.fontSizeMedium,
                                          color: Colors.white70,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppConstants.paddingMedium),
                          Text(
                            DateFormat('EEEE, dd MMM yyyy').format(DateTime.now()),
                            style: const TextStyle(
                              fontSize: AppConstants.fontSizeMedium,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Active Loan Card
                  if (activeLoan != null)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(AppConstants.paddingMedium),
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: AppConstants.successGradient,
                              borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                            ),
                            padding: const EdgeInsets.all(AppConstants.paddingLarge),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Row(
                                  children: [
                                    Icon(Icons.account_balance_wallet,
                                        color: Colors.white, size: 30),
                                    SizedBox(width: AppConstants.paddingSmall),
                                    Text(
                                      'Active Loan',
                                      style: TextStyle(
                                        fontSize: AppConstants.fontSizeTitle,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppConstants.paddingLarge),
                                
                                // Amount Details
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    _buildAmountInfo('Total Amount',
                                        '₹${activeLoan.totalAmount.toStringAsFixed(0)}'),
                                    _buildAmountInfo('Remaining',
                                        '₹${activeLoan.remainingAmount.toStringAsFixed(0)}'),
                                  ],
                                ),
                                const SizedBox(height: AppConstants.paddingMedium),
                                
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    _buildAmountInfo('Daily Payment',
                                        '₹${activeLoan.dailyAmount.toStringAsFixed(0)}'),
                                    _buildAmountInfo('Days Left',
                                        '${activeLoan.daysRemaining}'),
                                  ],
                                ),
                                const SizedBox(height: AppConstants.paddingLarge),
                                
                                // Progress Bar
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                                  child: LinearProgressIndicator(
                                    value: activeLoan.progressPercentage / 100,
                                    backgroundColor: Colors.white.withOpacity(0.3),
                                    valueColor: const AlwaysStoppedAnimation<Color>(
                                        Colors.white),
                                    minHeight: 10,
                                  ),
                                ),
                                const SizedBox(height: AppConstants.paddingSmall),
                                Text(
                                  '${activeLoan.progressPercentage.toStringAsFixed(1)}% completed',
                                  style: const TextStyle(
                                    fontSize: AppConstants.fontSizeMedium,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                  // Quick Actions
                  if (activeLoan != null)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.paddingMedium,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: _buildActionCard(
                                'Make Payment',
                                Icons.payment,
                                AppConstants.primaryColor,
                                () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          LoanPaymentScreen(loan: activeLoan),
                                    ),
                                  ).then((value) {
                                    if (value == true) _loadLoans();
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: AppConstants.paddingMedium),
                            Expanded(
                              child: _buildActionCard(
                                'Milestones',
                                Icons.flag,
                                AppConstants.accentColor,
                                () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          MilestonesScreen(loan: activeLoan),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  // All Loans Section
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.paddingMedium),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'My Loans',
                            style: TextStyle(
                              fontSize: AppConstants.fontSizeTitle,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${_loans.length} loans',
                            style: TextStyle(
                              fontSize: AppConstants.fontSizeMedium,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Loans List
                  _loans.isEmpty
                      ? SliverToBoxAdapter(
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(AppConstants.paddingXLarge),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.inbox_outlined,
                                    size: 80,
                                    color: Colors.grey.shade400,
                                  ),
                                  const SizedBox(height: AppConstants.paddingMedium),
                                  Text(
                                    'No loans yet',
                                    style: TextStyle(
                                      fontSize: AppConstants.fontSizeLarge,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      : SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final loan = _loans[index];
                              return _buildLoanCard(loan);
                            },
                            childCount: _loans.length,
                          ),
                        ),
                ],
              ),
      ),
    );
  }

  Widget _buildAmountInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: AppConstants.fontSizeSmall,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: AppConstants.fontSizeLarge,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard(String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              Text(
                title,
                style: const TextStyle(
                  fontSize: AppConstants.fontSizeMedium,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoanCard(LoanModel loan) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium,
        vertical: AppConstants.paddingSmall,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Loan #${loan.id.substring(0, 8)}',
                  style: const TextStyle(
                    fontSize: AppConstants.fontSizeLarge,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingMedium,
                    vertical: AppConstants.paddingSmall,
                  ),
                  decoration: BoxDecoration(
                    color: AppConstants.getStatusColor(loan.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                  ),
                  child: Text(
                    AppConstants.getStatusLabel(loan.status),
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeSmall,
                      fontWeight: FontWeight.bold,
                      color: AppConstants.getStatusColor(loan.status),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            Row(
              children: [
                Expanded(
                  child: _buildLoanInfo('Amount', '₹${loan.totalAmount.toStringAsFixed(0)}'),
                ),
                Expanded(
                  child: _buildLoanInfo('Paid', '₹${loan.paidAmount.toStringAsFixed(0)}'),
                ),
                Expanded(
                  child: _buildLoanInfo('Days', '${loan.daysPaid}/${loan.totalDays}'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoanInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: AppConstants.fontSizeSmall,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: AppConstants.fontSizeMedium,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

