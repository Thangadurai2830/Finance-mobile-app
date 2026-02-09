import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../constants/app_constants.dart';
import '../../models/loan_model.dart';
import '../../services/auth_service.dart';
import '../../services/loan_service.dart';
import '../auth/login_screen.dart';
import 'add_customer_screen.dart';
import 'loan_details_screen.dart';
import 'payment_settings_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final _authService = AuthService();
  final _loanService = LoanService();
  
  List<LoanModel> _loans = [];
  bool _isLoading = true;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadLoans();
  }

  Future<void> _loadLoans() async {
    setState(() => _isLoading = true);
    
    final result = await _loanService.getAllLoans();
    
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

  List<LoanModel> get _filteredLoans {
    if (_searchQuery.isEmpty) return _loans;
    
    return _loans.where((loan) {
      return loan.customerName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          loan.customerId.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          loan.customerMobile.contains(_searchQuery);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;
    final activeLoans = _loans.where((l) => l.isActive).length;
    final completedLoans = _loans.where((l) => l.isCompleted).length;
    final totalAmount = _loans.fold<double>(0, (sum, l) => sum + l.totalAmount);
    final collectedAmount = _loans.fold<double>(0, (sum, l) => sum + l.paidAmount);

    return Scaffold(
      backgroundColor: AppConstants.backgroundColorLight,
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        elevation: 0,
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: AppConstants.textWhite,
        actions: [
          IconButton(
            icon: const Icon(Icons.payment),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PaymentSettingsScreen()),
              );
            },
            tooltip: 'Payment Settings',
          ),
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
                  // Welcome Section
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
                          Text(
                            'Welcome, ${user?.name ?? 'Admin'}',
                            style: const TextStyle(
                              fontSize: AppConstants.fontSizeHeading,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: AppConstants.paddingSmall),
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

                  // Stats Cards
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.paddingMedium),
                      child: GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        mainAxisSpacing: AppConstants.paddingMedium,
                        crossAxisSpacing: AppConstants.paddingMedium,
                        childAspectRatio: 1.5,
                        children: [
                          _buildStatCard(
                            'Total Loans',
                            '${_loans.length}',
                            Icons.receipt_long,
                            AppConstants.primaryColor,
                          ),
                          _buildStatCard(
                            'Active',
                            '$activeLoans',
                            Icons.pending_actions,
                            AppConstants.infoColor,
                          ),
                          _buildStatCard(
                            'Completed',
                            '$completedLoans',
                            Icons.check_circle,
                            AppConstants.successColor,
                          ),
                          _buildStatCard(
                            'Collection',
                            '${((collectedAmount / totalAmount) * 100).toStringAsFixed(1)}%',
                            Icons.trending_up,
                            AppConstants.accentColor,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Search Bar
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.paddingMedium,
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search customers...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                        ),
                        onChanged: (value) {
                          setState(() => _searchQuery = value);
                        },
                      ),
                    ),
                  ),

                  // Loans List Header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.paddingMedium),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'All Loans',
                            style: TextStyle(
                              fontSize: AppConstants.fontSizeTitle,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${_filteredLoans.length} loans',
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
                  _filteredLoans.isEmpty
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
                                    _searchQuery.isEmpty
                                        ? 'No loans yet'
                                        : 'No results found',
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
                              final loan = _filteredLoans[index];
                              return _buildLoanCard(loan);
                            },
                            childCount: _filteredLoans.length,
                          ),
                        ),
                ],
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddCustomerScreen()),
          );
          if (result == true) {
            _loadLoans();
          }
        },
        icon: const Icon(Icons.person_add),
        label: const Text('Add Customer'),
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: AppConstants.fontSizeMedium,
                    color: Colors.grey,
                  ),
                ),
                Icon(icon, color: color, size: 24),
              ],
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: AppConstants.fontSizeHeading,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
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
      child: InkWell(
        onTap: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => LoanDetailsScreen(loanId: loan.id),
            ),
          );
          if (result == true) {
            _loadLoans();
          }
        },
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          loan.customerName,
                          style: const TextStyle(
                            fontSize: AppConstants.fontSizeLarge,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'ID: ${loan.customerId}',
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeSmall,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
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
              const SizedBox(height: AppConstants.paddingMedium),
              LinearProgressIndicator(
                value: loan.progressPercentage / 100,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppConstants.getStatusColor(loan.status),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${loan.progressPercentage.toStringAsFixed(1)}% completed',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeSmall,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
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

