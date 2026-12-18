import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_saas_accountant/core/school_core/school_core.dart';

class AppDashboardScreen extends ConsumerWidget {
  final Color brandColor;
  final void Function(int moduleIndex) onOpenModule;

  const AppDashboardScreen({
    super.key,
    required this.brandColor,
    required this.onOpenModule,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(authProvider).session;
    final name = session?.fullName ?? 'User';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [brandColor, brandColor.withValues(alpha: 0.78)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, $name',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Fee collection, expenses, payroll, invoices & reconciliation',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.32,
          children: [
          KpiCard(label: 'Fee Collection', value: 'Ledger', icon: Icons.payments_rounded, color: brandColor, subtitle: 'Today'),
          KpiCard(label: 'Expenses', value: 'Tracker', icon: Icons.money_off_rounded, color: brandColor, subtitle: 'Vouchers'),
          KpiCard(label: 'Salary', value: 'Payroll', icon: Icons.badge_rounded, color: brandColor, subtitle: 'Monthly'),
          KpiCard(label: 'Invoices', value: 'Receipts', icon: Icons.receipt_long_rounded, color: brandColor, subtitle: 'Reconcile'),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Modules',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ModuleTile(title: 'Fee Collection', subtitle: 'Collect & track fees', icon: Icons.payments_rounded, color: brandColor, onTap: () => onOpenModule(0)),
        ModuleTile(title: 'Expenses', subtitle: 'Expense entries', icon: Icons.money_off_rounded, color: brandColor, onTap: () => onOpenModule(1)),
        ModuleTile(title: 'Salary', subtitle: 'Payroll & salaries', icon: Icons.badge_rounded, color: brandColor, onTap: () => onOpenModule(2)),
        ModuleTile(title: 'Invoices', subtitle: 'Fee receipts & invoices', icon: Icons.receipt_long_rounded, color: brandColor, onTap: () => onOpenModule(3)),
        ModuleTile(title: 'Financial Reports', subtitle: 'Income & ledger summary', icon: Icons.pie_chart_rounded, color: brandColor, onTap: () => onOpenModule(4)),
        ModuleTile(title: 'Reconciliation', subtitle: 'Fee recovery & dues', icon: Icons.sync_alt_rounded, color: brandColor, onTap: () => onOpenModule(5)),
        ModuleTile(title: 'Chart of Accounts', subtitle: 'GL accounts & hierarchy', icon: Icons.account_tree_rounded, color: brandColor, onTap: () => onOpenModule(6)),
        ModuleTile(title: 'Journal Entries', subtitle: 'Debit & credit vouchers', icon: Icons.menu_book_rounded, color: brandColor, onTap: () => onOpenModule(7)),
        ModuleTile(title: 'Budget Plans', subtitle: 'Department & annual budgets', icon: Icons.savings_rounded, color: brandColor, onTap: () => onOpenModule(8)),
        ModuleTile(title: 'Cheque Books', subtitle: 'Bank cheque registers', icon: Icons.book_online_rounded, color: brandColor, onTap: () => onOpenModule(9)),
        ModuleTile(title: 'Cost Centers', subtitle: 'Cost allocation units', icon: Icons.hub_rounded, color: brandColor, onTap: () => onOpenModule(10)),
        ModuleTile(title: 'Financial Years', subtitle: 'Fiscal year periods', icon: Icons.calendar_month_rounded, color: brandColor, onTap: () => onOpenModule(11)),
        ModuleTile(title: 'Tax Configs', subtitle: 'GST & tax slabs', icon: Icons.percent_rounded, color: brandColor, onTap: () => onOpenModule(12)),
        ModuleTile(title: 'Fixed Assets', subtitle: 'Asset register & value', icon: Icons.domain_rounded, color: brandColor, onTap: () => onOpenModule(13)),
        ModuleTile(title: 'Fee Concessions', subtitle: 'Discounts & waivers', icon: Icons.discount_rounded, color: brandColor, onTap: () => onOpenModule(14)),
        ModuleTile(title: 'Receipt Series', subtitle: 'Receipt book numbering', icon: Icons.confirmation_number_rounded, color: brandColor, onTap: () => onOpenModule(15)),
      ],
    );
  }
}
