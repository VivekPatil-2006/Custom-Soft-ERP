import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../shared_widgets/client_drawer.dart';

class ClientDashboard extends StatefulWidget {
  const ClientDashboard({super.key});

  @override
  State<ClientDashboard> createState() => _ClientDashboardState();
}

class _ClientDashboardState extends State<ClientDashboard> {
  final NumberFormat _currency = NumberFormat.currency(
    locale: 'en_IN',
    symbol: 'INR ',
    decimalDigits: 0,
  );

  final String _clientName = 'Client';

  final List<_MonthlyPayment> _monthlyPayments = const [
    _MonthlyPayment(month: '2025-09', amount: 120000),
    _MonthlyPayment(month: '2025-10', amount: 155000),
    _MonthlyPayment(month: '2025-11', amount: 132000),
    _MonthlyPayment(month: '2025-12', amount: 196000),
    _MonthlyPayment(month: '2026-01', amount: 224000),
    _MonthlyPayment(month: '2026-02', amount: 248000),
  ];

  final List<_QuotationStatus> _quotationStatuses = const [
    _QuotationStatus(label: 'Draft', count: 2, color: Color(0xFFFFB020)),
    _QuotationStatus(label: 'Sent', count: 4, color: Color(0xFF3B82F6)),
    _QuotationStatus(label: 'Approved', count: 5, color: Color(0xFF10B981)),
    _QuotationStatus(label: 'Rejected', count: 1, color: Color(0xFFF43F5E)),
  ];

  final List<_UpcomingPayment> _upcomingPayments = const [
    _UpcomingPayment(invoiceNo: 'INV-3012', dueDate: '2026-04-14', amount: 95000),
    _UpcomingPayment(invoiceNo: 'INV-3018', dueDate: '2026-04-20', amount: 124000),
    _UpcomingPayment(invoiceNo: 'INV-3022', dueDate: '2026-04-28', amount: 78000),
  ];

  final List<_RecentInvoice> _recentInvoices = const [
    _RecentInvoice(invoiceNo: 'INV-3004', date: '2026-03-28', amount: 142000, status: 'Paid'),
    _RecentInvoice(invoiceNo: 'INV-3008', date: '2026-04-01', amount: 186000, status: 'Pending'),
    _RecentInvoice(invoiceNo: 'INV-3010', date: '2026-04-05', amount: 99000, status: 'Partially Paid'),
    _RecentInvoice(invoiceNo: 'INV-3011', date: '2026-04-07', amount: 121000, status: 'Paid'),
  ];

  int get _totalQuotations =>
      _quotationStatuses.fold<int>(0, (sum, item) => sum + item.count);

  int get _approvedQuotations => _quotationStatuses
      .where((e) => e.label == 'Approved')
      .fold<int>(0, (sum, e) => sum + e.count);

  int get _pendingPaymentCount =>
      _recentInvoices.where((e) => e.status != 'Paid').length;

  double get _invoiceAmountTotal =>
      _recentInvoices.fold<double>(0, (sum, item) => sum + item.amount);

  double get _paidAmountTotal => _recentInvoices
      .where((e) => e.status == 'Paid')
      .fold<double>(0, (sum, item) => sum + item.amount);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,

      drawer: const ClientDrawer(
        currentRoute: '/clientDashboard',
      ),

      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        foregroundColor: Colors.white,
        title: const Text(
          "Dashboard",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.15,
                    children: [
                      _kpiCard('Total Quotations', _totalQuotations.toString(), Icons.assignment_outlined),
                      _kpiCard('Approved', _approvedQuotations.toString(), Icons.verified_outlined),
                      _kpiCard('Pending Invoices', _pendingPaymentCount.toString(), Icons.pending_actions_outlined),
                      _kpiCard('Invoice Amount', _currency.format(_invoiceAmountTotal), Icons.receipt_long_outlined),
                      _kpiCard('Paid Amount', _currency.format(_paidAmountTotal), Icons.payments_outlined),
                      _kpiCard('Outstanding', _currency.format(_invoiceAmountTotal - _paidAmountTotal), Icons.account_balance_wallet_outlined),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _dashboardCard(
                    title: 'Payment Trend (Last 6 Months)',
                    child: SizedBox(height: 220, child: _buildLineChart()),
                  ),
                  const SizedBox(height: 18),
                  _dashboardCard(
                    title: 'Quotation Status',
                    child: SizedBox(height: 220, child: _buildStatusChart()),
                  ),
                  const SizedBox(height: 18),
                  _dashboardCard(
                    title: 'Upcoming Payments',
                    child: Column(
                      children: _upcomingPayments
                          .map((item) => _upcomingPaymentTile(item))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 18),
                  _dashboardCard(
                    title: 'Recent Invoices',
                    child: Column(
                      children: _recentInvoices
                          .map((item) => _recentInvoiceTile(item))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.darkBlue, AppColors.primaryBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(22),
          bottomRight: Radius.circular(22),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome, $_clientName',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Snapshot of quotations, payments, and invoices.',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _kpiCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(0.06),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(icon, size: 20, color: AppColors.primaryBlue),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _dashboardCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildLineChart() {
    final points = <FlSpot>[];
    for (int i = 0; i < _monthlyPayments.length; i++) {
      points.add(FlSpot(i.toDouble(), _monthlyPayments[i].amount));
    }

    final maxY = _monthlyPayments
        .map((e) => e.amount)
        .reduce((a, b) => a > b ? a : b);

    return LineChart(
      LineChartData(
        minY: 0,
        maxY: maxY * 1.2,
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (value, meta) {
                final idx = value.toInt();
                if (idx < 0 || idx >= _monthlyPayments.length) {
                  return const SizedBox.shrink();
                }
                final parsed = DateFormat('yyyy-MM').parse(_monthlyPayments[idx].month);
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    DateFormat('MMM').format(parsed),
                    style: const TextStyle(fontSize: 11),
                  ),
                );
              },
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: points,
            isCurved: true,
            barWidth: 3,
            color: AppColors.primaryBlue,
            dotData: FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.primaryBlue.withOpacity(0.12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChart() {
    final total = _quotationStatuses.fold<int>(0, (sum, item) => sum + item.count);

    return Column(
      children: [
        SizedBox(
          height: 150,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 38,
              sections: _quotationStatuses
                  .map(
                    (item) => PieChartSectionData(
                      value: item.count.toDouble(),
                      color: item.color,
                      radius: 50,
                      title: '${((item.count / total) * 100).round()}%',
                      titleStyle: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: _quotationStatuses
              .map(
                (item) => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: item.color,
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text('${item.label} (${item.count})', style: const TextStyle(fontSize: 12)),
                  ],
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _upcomingPaymentTile(_UpcomingPayment item) {
    final dueDate = DateFormat('yyyy-MM-dd').parse(item.dueDate);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(
        radius: 16,
        backgroundColor: Color(0xFFFFF3E0),
        child: Icon(Icons.event_note_outlined, color: Color(0xFFF57C00), size: 18),
      ),
      title: Text(item.invoiceNo),
      subtitle: Text('Due: ${DateFormat('dd MMM yyyy').format(dueDate)}'),
      trailing: Text(
        _currency.format(item.amount),
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _recentInvoiceTile(_RecentInvoice item) {
    final date = DateFormat('yyyy-MM-dd').parse(item.date);
    final statusColor = switch (item.status) {
      'Paid' => const Color(0xFF10B981),
      'Partially Paid' => const Color(0xFFFFB020),
      _ => const Color(0xFFF43F5E),
    };

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(
        radius: 16,
        backgroundColor: Color(0xFFEAF2FF),
        child: Icon(Icons.receipt_long_outlined, color: AppColors.primaryBlue, size: 18),
      ),
      title: Text(item.invoiceNo),
      subtitle: Text(DateFormat('dd MMM yyyy').format(date)),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            _currency.format(item.amount),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 3),
          Text(
            item.status,
            style: TextStyle(
              color: statusColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthlyPayment {
  final String month;
  final double amount;

  const _MonthlyPayment({required this.month, required this.amount});
}

class _QuotationStatus {
  final String label;
  final int count;
  final Color color;

  const _QuotationStatus({
    required this.label,
    required this.count,
    required this.color,
  });
}

class _UpcomingPayment {
  final String invoiceNo;
  final String dueDate;
  final double amount;

  const _UpcomingPayment({
    required this.invoiceNo,
    required this.dueDate,
    required this.amount,
  });
}

class _RecentInvoice {
  final String invoiceNo;
  final String date;
  final double amount;
  final String status;

  const _RecentInvoice({
    required this.invoiceNo,
    required this.date,
    required this.amount,
    required this.status,
  });
}
