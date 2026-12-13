# SchoolSaaS Accountant

Fee collection, expenses, payroll, invoices & reconciliation

- **Package**: `school_saas_accountant`
- **Allowed Roles**: `accountant, schoolAdmin, owner, schoolOwner`
- **Shared Core**: `../packages/school_core`
- **Backend API**: `SchoolWeb_Api` (configured via `.env` → `API_BASE_URL`)

## Included Modules
- **Fee Collection** — Collect & track fees (`ApiEndpoints.feeCollections`)
- **Expenses** — Expense entries (`ApiEndpoints.expenses`)
- **Salary** — Payroll & salaries (`ApiEndpoints.payroll`)
- **Invoices** — Fee receipts & invoices (`ApiEndpoints.feeReceipts`)
- **Financial Reports** — Income & ledger summary (`ApiEndpoints.income`)
- **Reconciliation** — Fee recovery & dues (`ApiEndpoints.feeRecovery`)

## Run Commands
```bash
flutter create --platforms=android,ios .
flutter pub get
flutter run
```
