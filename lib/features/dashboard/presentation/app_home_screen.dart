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
    CrudModuleConfig(
      title: 'Chart of Accounts',
      endpoint: '/api/Accounting/GetChartOfAccounts',
      icon: Icons.account_tree_rounded,
      primaryField: 'accountName',
      secondaryFields: ['accountCode', 'accountType', 'balance'],
      createEndpoint: '/api/Accounting/CreateAccount',
      formFields: [
        CrudFieldSpec(key: 'accountCode', label: 'Account Code'),
        CrudFieldSpec(key: 'accountName', label: 'Account Name'),
        CrudFieldSpec(key: 'accountType', label: 'Type', type: CrudFieldType.dropdown, options: ['Asset', 'Liability', 'Equity', 'Income', 'Expense']),
      ],
    ),
    CrudModuleConfig(
      title: 'Journal Entries',
      endpoint: '/api/Accounting/GetJournalEntries',
      icon: Icons.menu_book_rounded,
      primaryField: 'entryNumber',
      secondaryFields: ['description', 'entryDate', 'status'],
    ),
    CrudModuleConfig(
      title: 'Budget Plans',
      endpoint: '/api/Accounting/GetBudgetPlans',
      icon: Icons.savings_rounded,
      primaryField: 'financialYear',
      secondaryFields: ['allocatedAmount', 'spentAmount', 'status'],
      createEndpoint: '/api/Accounting/CreateBudgetPlan',
      formFields: [
        CrudFieldSpec(key: 'financialYear', label: 'Financial Year (e.g. 2026-27)'),
        CrudFieldSpec(key: 'accountId', label: 'Account ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'allocatedAmount', label: 'Allocated Amount', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Cheque Books',
      endpoint: '/api/Accounting/GetChequeBooks',
      icon: Icons.book_online_rounded,
      primaryField: 'bookName',
      secondaryFields: ['startNumber', 'endNumber', 'isExhausted'],
      createEndpoint: '/api/Accounting/CreateChequeBook',
      formFields: [
        CrudFieldSpec(key: 'accountId', label: 'Bank Account ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'bookName', label: 'Book Name'),
        CrudFieldSpec(key: 'startNumber', label: 'Start Cheque No.', type: CrudFieldType.number),
        CrudFieldSpec(key: 'endNumber', label: 'End Cheque No.', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Cost Centers',
      endpoint: '/api/Accounting/GetCostCenters',
      icon: Icons.hub_rounded,
      primaryField: 'name',
      secondaryFields: ['code', 'isActive'],
      createEndpoint: '/api/Accounting/CreateCostCenter',
      formFields: [
        CrudFieldSpec(key: 'code', label: 'Code'),
        CrudFieldSpec(key: 'name', label: 'Cost Center Name'),
      ],
    ),
    CrudModuleConfig(
      title: 'Financial Years',
      endpoint: '/api/Accounting/GetFinancialYears',
      icon: Icons.calendar_month_rounded,
      primaryField: 'name',
      secondaryFields: ['startDate', 'endDate', 'isClosed'],
      createEndpoint: '/api/Accounting/CreateFinancialYear',
      formFields: [
        CrudFieldSpec(key: 'name', label: 'Year Name (e.g. FY 2026-27)'),
        CrudFieldSpec(key: 'startDate', label: 'Start Date (YYYY-MM-DD)', type: CrudFieldType.date),
        CrudFieldSpec(key: 'endDate', label: 'End Date (YYYY-MM-DD)', type: CrudFieldType.date),
      ],
    ),
    CrudModuleConfig(
      title: 'Tax Configs',
      endpoint: '/api/Accounting/GetTaxConfigs',
      icon: Icons.percent_rounded,
      primaryField: 'taxName',
      secondaryFields: ['ratePercentage', 'isActive'],
      createEndpoint: '/api/Accounting/CreateTaxConfig',
      formFields: [
        CrudFieldSpec(key: 'taxName', label: 'Tax Name (e.g. GST 18%)'),
        CrudFieldSpec(key: 'ratePercentage', label: 'Rate (%)', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Fixed Assets',
      endpoint: '/api/FixedAsset/GetAssets',
      icon: Icons.domain_rounded,
      primaryField: 'assetName',
      secondaryFields: ['category', 'purchaseValue', 'status'],
      createEndpoint: '/api/FixedAsset/RegisterAsset',
      formFields: [
        CrudFieldSpec(key: 'assetName', label: 'Asset Name'),
        CrudFieldSpec(key: 'category', label: 'Category'),
        CrudFieldSpec(key: 'purchaseValue', label: 'Purchase Value', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Fee Concessions',
      endpoint: '/api/FeeConcession/GetConcessions',
      icon: Icons.discount_rounded,
      primaryField: 'studentName',
      secondaryFields: ['concessionType', 'discountAmount', 'status'],
    ),
    CrudModuleConfig(
      title: 'Receipt Series',
      endpoint: '/api/FeeConcession/GetReceiptSeries',
      icon: Icons.confirmation_number_rounded,
      primaryField: 'prefix',
      secondaryFields: ['startNumber', 'currentNumber', 'isDefault'],
      createEndpoint: '/api/FeeConcession/CreateReceiptSeries',
      formFields: [
        CrudFieldSpec(key: 'prefix', label: 'Series Prefix (e.g. RCPT-)'),
        CrudFieldSpec(key: 'startNumber', label: 'Start Number', type: CrudFieldType.number),
      ],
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
