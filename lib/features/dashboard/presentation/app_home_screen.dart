import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_saas_accountant/core/school_core/school_core.dart';
import 'dashboard_screen.dart';

class AppHomeScreen extends StatefulWidget {
  final Color brandColor;

  const AppHomeScreen({super.key, required this.brandColor});

  @override
  State<AppHomeScreen> createState() => _AppHomeScreenState();
}

class _AppHomeScreenState extends State<AppHomeScreen> {
  static const List<CrudModuleConfig> _modules = [
    CrudModuleConfig(
      title: 'Fee Collection',
      endpoint: ApiEndpoints.feeCollections,
      icon: Icons.payments_rounded,
      primaryField: 'studentName',
      secondaryFields: ['amount', 'dueDate', 'status'],
      createEndpoint: '/api/FeeCollection/Collect',
      formFields: [
        CrudFieldSpec(key: 'studentId', label: 'Student ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'amountPaid', label: 'Amount Paid', type: CrudFieldType.number),
        CrudFieldSpec(key: 'paymentMode', label: 'Payment Mode', type: CrudFieldType.dropdown, options: ['Cash', 'UPI', 'Card', 'BankTransfer', 'Cheque']),
        CrudFieldSpec(key: 'remarks', label: 'Remarks', type: CrudFieldType.multiline, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Expenses',
      endpoint: ApiEndpoints.expenses,
      icon: Icons.money_off_rounded,
      primaryField: 'title',
      secondaryFields: ['category', 'amount', 'expenseDate'],
      idField: 'id',
      createEndpoint: '/api/Expense/CreateExpense',
      updateEndpoint: '/api/Expense/UpdateExpense',
      deleteEndpoint: '/api/Expense/DeleteExpense',
      formFields: [
        CrudFieldSpec(key: 'title', label: 'Expense Title'),
        CrudFieldSpec(key: 'amount', label: 'Amount', type: CrudFieldType.number),
        CrudFieldSpec(key: 'expenseDate', label: 'Date', type: CrudFieldType.date),
        CrudFieldSpec(key: 'description', label: 'Notes', type: CrudFieldType.multiline, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Salary',
      endpoint: ApiEndpoints.payroll,
      icon: Icons.badge_rounded,
      primaryField: 'employeeName',
      secondaryFields: ['month', 'netSalary', 'status'],
    ),
    CrudModuleConfig(
      title: 'Invoices',
      endpoint: ApiEndpoints.feeReceipts,
      icon: Icons.receipt_long_rounded,
      primaryField: 'receiptNumber',
      secondaryFields: ['studentName', 'amount'],
    ),
    CrudModuleConfig(
      title: 'Financial Reports',
      endpoint: ApiEndpoints.income,
      icon: Icons.pie_chart_rounded,
      primaryField: 'title',
      secondaryFields: ['amount', 'incomeDate'],
      idField: 'id',
      createEndpoint: '/api/Income/CreateIncome',
      updateEndpoint: '/api/Income/UpdateIncome',
      deleteEndpoint: '/api/Income/DeleteIncome',
      formFields: [
        CrudFieldSpec(key: 'title', label: 'Income Title'),
        CrudFieldSpec(key: 'amount', label: 'Amount', type: CrudFieldType.number),
        CrudFieldSpec(key: 'incomeDate', label: 'Date', type: CrudFieldType.date),
        CrudFieldSpec(key: 'description', label: 'Notes', type: CrudFieldType.multiline, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Reconciliation',
      endpoint: ApiEndpoints.feeRecovery,
      icon: Icons.sync_alt_rounded,
      primaryField: 'studentName',
      secondaryFields: ['dueAmount', 'status'],
    ),
  ];

  void _openModule(int index) {
    final mod = _modules[index];
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(mod.title)),
          body: ApiListView.fromConfig(mod, color: widget.brandColor),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brandColor = widget.brandColor;
    return RoleShell(
      title: 'SchoolSaaS Accountant',
      brandColor: brandColor,
      onLogout: () => context.go('/login'),
      tabs: [
        RoleShellTab(
          label: 'Home',
          icon: Icons.dashboard_rounded,
          page: AppDashboardScreen(brandColor: brandColor, onOpenModule: _openModule),
        ),
        ..._modules.take(3).map(
              (m) => RoleShellTab(
                label: m.title,
                icon: m.icon,
                page: ApiListView.fromConfig(m, color: brandColor),
              ),
            ),
      ],
    );
  }
}
