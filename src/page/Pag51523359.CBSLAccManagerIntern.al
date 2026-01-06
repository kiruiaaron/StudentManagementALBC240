

page 51523359 "CBSL Acc Manager Intern"
{
    PageType = RoleCenter;
    ApplicationArea = all;
    UsageCategory = Administration;

    layout
    {
        area(rolecenter)
        {
            group(" ")
            {
                Editable = false;
                Visible = false;
                part("Finance Performance"; "Finance Performance")
                {
                    Visible = false;
                }
                part("Account Manager Activities"; "Account Manager Activities")
                {
                }
                part("My Customers"; "My Customers")
                {
                }
                part("Trial Balances"; "Trial Balance")
                {
                    Caption = 'Trial Balances';
                    AccessByPermission = TableData 17 = R;
                    ApplicationArea = Basic, Suite;
                }
                part("Power BI Report Spinner Part"; "Power BI Report Spinner Part")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
            group("  ")
            {
                Visible = false;
                systempart(MyNotes; MyNotes)
                {
                }
                part("Trailing Sales Orders Chart"; "Trailing Sales Orders Chart")
                {
                    Visible = false;
                }
                part("My Job Queue"; "My Job Queue")
                {
                    Visible = false;
                }
                part("Cash Flow Forecast Chart"; "Cash Flow Forecast Chart")
                {
                }
                part("My Vendors"; "My Vendors")
                {
                }
                part("Favorite Accounts"; "My Accounts")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Favorite Accounts';
                }
                part("Report Inbox Part"; "Report Inbox Part")
                {
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("&G/L Trial Balance")
            {
                Caption = '&G/L Trial Balance';
                Image = "Report";
                RunObject = Report "Trial Balance";
            }
            action("&Bank Detail Trial Balance")
            {
                Caption = '&Bank Detail Trial Balance';
                Image = "Report";
                RunObject = Report "Bank Acc. - Detail Trial Bal.";
            }
            action("&Account Schedule")
            {
                Caption = '&Account Schedule';
                Image = "Report";
                RunObject = Report "Account Schedule";
            }
            action("Bu&dget")
            {
                Caption = 'Bu&dget';
                Image = "Report";
                RunObject = Report Budget;
            }
            action("Trial Bala&nce/Budget")
            {
                Caption = 'Trial Bala&nce/Budget';
                Image = "Report";
                RunObject = Report "Trial Balance/Budget";
            }
            action("Trial Balance by &Period")
            {
                Caption = 'Trial Balance by &Period';
                Image = "Report";
                RunObject = Report "Trial Balance by Period";
            }
            action("&Fiscal Year Balance")
            {
                Caption = '&Fiscal Year Balance';
                Image = "Report";
                RunObject = Report "Fiscal Year Balance";
            }
            action("Aged Accounts Receivable")
            {
                Caption = 'Aged Accounts Receivable';
                Image = "Report";
                RunObject = Report "Aged Accounts Receivable";
            }
            action("Aged Accounts Receivable_New")
            {
                Caption = 'Aged Accounts Receivable_New';
                Image = "Report";
                RunObject = Report "Aged Accounts Receivable-New";
            }
            action("&Closing Trial Balance")
            {
                Caption = '&Closing Trial Balance';
                Image = "Report";
                RunObject = Report "Closing Trial Balance";
            }
            action("Balance Comp. - Prev. Year")
            {
                Caption = 'Balance Comp. - Prev. Year';
                Image = "Report";
                Promoted = true;
                RunObject = Report "Balance Comp. - Prev. Year";
            }
            // separator()
            // {
            // }
            action("Cash Flow Date List")
            {
                Caption = 'Cash Flow Date List';
                Image = "Report";
                RunObject = Report "Cash Flow Date List";
            }
            // separator()
            // {
            // }
            action("Aged Accounts Pa&yable")
            {
                Caption = 'Aged Accounts Pa&yable';
                Image = "Report";
                RunObject = Report "Aged Accounts Payable";
            }
            action("Reconcile Cus&t. and Vend. Accs")
            {
                Caption = 'Reconcile Cus&t. and Vend. Accs';
                Image = "Report";
                RunObject = Report "Reconcile Cust. and Vend. Accs";
            }
            // separator()
            // {
            // }
            action("&VAT Registration No. Check")
            {
                Caption = '&VAT Registration No. Check';
                Image = "Report";
                RunObject = Report "VAT Registration No. Check";
            }
            action("VAT E&xceptions")
            {
                Caption = 'VAT E&xceptions';
                Image = "Report";
                RunObject = Report "VAT Exceptions";
            }
            action("VAT &Statement")
            {
                Caption = 'VAT &Statement';
                Image = "Report";
                RunObject = Report "VAT Statement";
            }
            action("VAT - VIES Declaration Tax Aut&h")
            {
                Caption = 'VAT - VIES Declaration Tax Aut&h';
                Image = "Report";
                RunObject = Report "VAT- VIES Declaration Tax Auth";
            }
            action("VAT - VIES Declaration Dis&k")
            {
                Caption = 'VAT - VIES Declaration Dis&k';
                Image = "Report";
                RunObject = Report "VAT- VIES Declaration Disk";
            }
            action("EC Sales &List")
            {
                Caption = 'EC Sales &List';
                Image = "Report";
                RunObject = Report "EC Sales List";
            }
            // separator()
            // {
            // }
            action("&Intrastat - Checklist")
            {
                Caption = '&Intrastat - Checklist';
                Image = "Report";
                RunObject = Report "Intrastat - Checklist";
            }
            action("Intrastat - For&m")
            {
                Caption = 'Intrastat - For&m';
                Image = "Report";
                RunObject = Report "Intrastat - Form";
            }
            // separator()
            // {
            // }
            action("Cost Accounting P/L Statement")
            {
                Caption = 'Cost Accounting P/L Statement';
                Image = "Report";
                RunObject = Report "Cost Acctg. Statement";
            }
            action("CA P/L Statement per Period")
            {
                Caption = 'CA P/L Statement per Period';
                Image = "Report";
                RunObject = Report "Cost Acctg. Stmt. per Period";
            }
            action("CA P/L Statement with Budget")
            {
                Caption = 'CA P/L Statement with Budget';
                Image = "Report";
                RunObject = Report "Cost Acctg. Statement/Budget";
            }
            action("Cost Accounting Analysis")
            {
                Caption = 'Cost Accounting Analysis';
                Image = "Report";
                RunObject = Report "Cost Acctg. Analysis";
            }
            group(Academics)
            {
                Caption = 'Academics';
                Image = Departments;
                group("Academics Reports")
                {
                    Caption = 'Academics Reports';
                    Image = Departments;
                    action("<Report Cashier Executive Summary>")
                    {
                        Caption = 'Cashier Executive Summary';
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report "Cashier Executive Summary";
                    }
                    action("Class allowance report")
                    {
                        Promoted = true;
                        PromotedIsBig = true;
                        RunObject = Report "Class Allowance Report";
                    }
                    action("Nominal Roll")
                    {
                        Image = DataEntry;
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report "Enrollement Details";
                    }
                    action("By Programme")
                    {
                        Image = Report2;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Summary Enrollment - Programme";
                    }
                    action("By Stage")
                    {
                        Image = Report2;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Summary Enrollment - Programme";
                    }
                    action("Class List Paid & allowed")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Class List- Paid & Paid";
                    }
                    action("Class List  Not Paid & Allowed")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Class List  Not Paid & Allowed";
                    }
                    action("Class List- Paid & Paid SPP")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Class List- Paid & Paid-SPP";
                    }
                    action("Class List- Paid & Allowed")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Class List- Paid & Paid-SPP";
                    }
                    action("Class List- Paid & Paid-NEW")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Class List- Paid & Paid S";
                    }
                    action("Student List")
                    {
                        Image = ResourceJournal;
                        Promoted = true;
                        PromotedCategory = "Report";
                       //todo RunObject = Report 67000;
                    }
                    action("Other Charges Report")
                    {
                        Image = ChangeBatch;
                        Promoted = true;
                        PromotedCategory = "Report";
                     //todo   RunObject = Report 66120;
                    }
                    action("Students Registered")
                    {
                        Image = Register;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Students Registered";
                    }
                    action("Student Exemptions")
                    {
                        Image = Excise;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Students Exemptions";
                    }
                    action("Student Details")
                    {
                        Caption = 'Student Details';
                        Image = CustomerLedger;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Students Details2";
                    }
                    action("Student Contacts")
                    {
                        Caption = 'Student Contacts';
                        Image = ContactReference;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Students Contacts";
                    }
                    action("Course Registration Form")
                    {
                        Caption = 'Course Registration Form';
                        Image = ResourceCosts;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Course Registration Form";
                    }
                    action("Nominal Roll Exams")
                    {
                        Image = DataEntry;
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report "Enrollement Details";
                    }
                    action(" Helb Data Report")
                    {
                        Caption = ' Helb Data Report';
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Helb Data Report";
                    }
                    action("Course Registration Report")
                    {
                        Image = Registered;
                        Promoted = true;
                        PromotedIsBig = true;
                        RunObject = Report "Course Registration Report Aud";
                    }
                }
                action("Course Reg_Paid")
                {
                    Image = PaymentPeriod;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Report "Course Reg_Balances";
                }
                action("Graduation Award List")
                {
                    Caption = 'Graduation Award List';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Report "Graduation Award List";
                }
            }
            group(Finance)
            {
                Caption = 'Finance';
                Image = ExecuteBatch;
                group("Finance Reports")
                {
                    Caption = 'Finance Reports';
                    Image = ExecuteBatch;
                }
                action("<Cashier Executive Summary>")
                {
                    Caption = 'Cashier Executive Summary';
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    RunObject = Report "Cashier Executive Summary";
                }
            }
        }
        area(embedding)
        {
            action(GeneralJournals)
            {
                Caption = 'General Journals';
                Image = Journal;
                RunObject = Page "General Journal Batches";
                RunPageView = WHERE("Template Type" = CONST(General), Recurring = CONST(false));
                Visible = false;
            }
            action(PurchaseJournals)
            {
                Caption = 'Purchase Journals';
                RunObject = Page "General Journal Batches";
                RunPageView = WHERE("Template Type" = CONST(Purchases), Recurring = CONST(false));
                Visible = false;
            }
            action(SalesJournals)
            {
                Caption = 'Sales Journals';
                RunObject = Page "General Journal Batches";
                RunPageView = WHERE("Template Type" = CONST(Sales), Recurring = CONST(false));
                Visible = false;
            }
            action(PaymentJournals)
            {
                Caption = 'Payment Journals';
                Image = Journals;
                RunObject = Page "General Journal Batches";
                RunPageView = WHERE("Template Type" = CONST(Payments), Recurring = CONST(false));
                Visible = false;
            }
            action(CashReceiptJournals)
            {
                Caption = 'Cash Receipt Journals';
                Image = Journals;
                RunObject = Page "General Journal Batches";
                RunPageView = WHERE("Template Type" = CONST("Cash Receipts"), Recurring = CONST(false));
                Visible = false;
            }
            action(ICGeneralJournals)
            {
                Caption = 'IC General Journals';
                RunObject = Page "General Journal Batches";
                RunPageView = WHERE("Template Type" = CONST(Intercompany), Recurring = CONST(false));
                Visible = false;
            }
            action("Intrastat Journals")
            {
                Caption = 'Intrastat Journals';
                Image = "Report";
                RunObject = Page "Intrastat Jnl. Batches";
                Visible = false;
            }
        }
        area(processing)
        {
            group("General Setups")
            {
                Caption = 'Setups';
                group(SetupsG)
                {
                    Caption = 'General Setups';
                    Image = Administration;
                    action(Programs)
                    {
                        Caption = 'Programs';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = Process;
                        PromotedIsBig = true;
                        RunObject = Page "Programmes List";
                    }
                    action(Semesters)
                    {
                        Image = FixedAssetLedger;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page "Semesters List";
                    }
                }
            }
        }
        area(sections)
        {
            group("Student Finance")
            {
                Caption = 'Student Finance';
                Image = CostAccounting;
                Visible = true;
                action("Student Information")
                {
                    Caption = 'Student Information';
                    RunObject = Page "Student List";
                }
                action(Registration)
                {
                    Caption = 'Student Billing';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Registration List";
                }
                action("Posted Application Receipt-List")
                {
                    Caption = 'Posted Application Receipt-List';
                    RunObject = Page "Posted Application ReceiptList";
                }
                action("Admitted students")
                {
                    RunObject = Page "Admitted Students";
                }
                action("Class Allowance Periods")
                {
                    Caption = 'Class Allowance Period';
                    Image = Allocations;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Class Allowance Period";
                }
                action("Student Finance Clearance")
                {
                    Caption = 'Student Finance Clearance';
                    Image = OpportunitiesList;
                    Promoted = true;
                    RunObject = Page "Student Exam_Fin List";
                }
                action("HELB Data List")
                {
                    Caption = 'HELB Data List';
                    Image = Registered;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "HELB Data List";
                }
                action("KUCCPS Data List")
                {
                    Caption = 'KUCCPS Data List';
                    Image = Registered;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "KUCCPS Data List";
                }
            }
            group("General Ledger")
            {
                Caption = 'General Ledger';
                Image = Ledger;
                Visible = false;
                action("Chart of Accounts")
                {
                    Caption = 'Chart of Accounts';
                    RunObject = Page "Chart of Accounts";
                }
                action(Budgets)
                {
                    Caption = 'Budgets';
                    RunObject = Page "G/L Budget Names";
                }
                action("Trial Balance")
                {
                    RunObject = Report "Trial Balance";
                }
            }
            group(Receivables)
            {
                Caption = 'Receivables';
                Image = Receivables;
                Visible = false;
                action(Customers)
                {
                    Caption = 'Customers';
                    RunObject = Page "Customer List";
                }
                action("Sales Invoices")
                {
                    Caption = 'Sales Invoices';
                    RunObject = Page "Sales Invoice List";
                }
                action("Sales Credit Memos")
                {
                    Caption = 'Sales Credit Memos';
                    RunObject = Page "Sales Credit Memos";
                }
                action("Direct Debit Collections")
                {
                    Caption = 'Direct Debit Collections';
                    RunObject = Page "Direct Debit Collections";
                }
            }
            group(Payables)
            {
                Caption = 'Payables';
                Image = Payables;
                Visible = false;
                action(Vendors)
                {
                    Caption = 'Vendors';
                     RunObject = Page "Vendor List";
                }
                action("Purchase Invoices")
                {
                    Caption = 'Purchase Invoices';
                    RunObject = Page "Purchase Invoices";
                }
                action("Purchase Credit Memos")
                {
                    Caption = 'Purchase Credit Memos';
                    RunObject = Page "Purchase Credit Memos";
                }
                action("Purchase Orders")
                {
                    Caption = 'Purchase Orders';
                    RunObject = Page "Purchase Order List";
                }
            }
            group("Cash Management")
            {
                Caption = 'Cash Management';
                Image = Bank;
                Visible = true;
                action("Back Office Receipts")
                {
                    Caption = 'Back Office Receipts';
                    RunObject = Page "Back Office Receipt List";
                }
                action("Posted Back Office Receipts")
                {
                    Caption = 'Posted Back Office Receipts';
                    RunObject = Page "Back Office Receipts-Posted";
                }
                action("Bank Accounts")
                {
                    Caption = 'Bank Accounts';
                    RunObject = Page "Bank Account List";
                }
                action("Bank Account Reconciliation")
                {
                    Caption = 'Bank Account Reconciliation';
                    RunObject = Page "Bank Acc. Reconciliation List";
                }
                action(Interbank)
                {
                    Caption = 'Interbank';
                    RunObject = Page "InterBank Transfers List - Unp";
                }
                action("Payment Voucher")
                {
                    Caption = 'Payment Vouchers';
                    RunObject = Page "Payment Vouchers";
                }
                action("Petty Cash")
                {
                    Caption = 'Petty Cash';
                    RunObject = Page "Other Payments";
                }
                action(Imprests)
                {
                    Caption = 'Imprest';
                    RunObject = Page "Imprests List-Open";
                }
                action(Surrenders)
                {
                    Caption = 'Surrender';
                    RunObject = Page "Imprest Accounting";
                }
            }
            group("Operations Management")
            {
                Caption = 'Operations Management';
                Image = ProductDesign;
                Visible = false;
                action("InterBank Transfers List")
                {
                    Caption = 'InterBank Transfers List';
                    RunObject = Page "InterBank Transfers List - Unp";
                }
                action("Back Office Receipt List")
                {
                    Caption = 'Back Office Receipt List';
                    RunObject = Page "Back Office Receipt List";
                }
                action("Payment Vouchers")
                {
                    Caption = 'Payment Vouchers';
                    RunObject = Page "Payment Vouchers";
                }
                action("Other Payments")
                {
                    Caption = 'Other Payments';
                    RunObject = Page "Other Payments";
                }
                action(Imprest)
                {
                    Caption = 'Imprest';
                    RunObject = Page "Imprests List-Open";
                }
                action(Surrender)
                {
                    Caption = 'Surrender';
                    RunObject = Page "Imprest Accounting";
                }
                action("Internal Requisition List")
                {
                    Caption = 'Internal Requisition List';
                    RunObject = Page "Approved Purchase requisitions";
                }
                action("Store Requistion List")
                {
                    Caption = 'Store Requistion List';
                    RunObject = Page "Store Requistion List";
                }
            }
            group("Fixed Assets")
            {
                Caption = 'Fixed Assets';
                Image = FixedAssets;
                Visible = false;
                action("Fixed Asset")
                {
                    Caption = 'Fixed Assets';
                    RunObject = Page "Fixed Asset List";
                }
                action(Insurance)
                {
                    Caption = 'Insurance';
                    RunObject = Page "Insurance List";
                }
                action("Fixed Assets G/L Journals")
                {
                    Caption = 'Fixed Assets G/L Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Assets), Recurring = CONST(false));
                }
                action("Fixed Assets Journals")
                {
                    Caption = 'Fixed Assets Journals';
                    RunObject = Page "FA Journal Batches";
                    RunPageView = WHERE(Recurring = CONST(false));
                }
                action("Fixed Assets Reclass. Journals")
                {
                    Caption = 'Fixed Assets Reclass. Journals';
                    RunObject = Page "FA Reclass. Journal Batches";
                }
                action("Insurance Journals")
                {
                    Caption = 'Insurance Journals';
                    RunObject = Page "Insurance Journal Batches";
                }
                action("<Action3>")
                {
                    Caption = 'Recurring General Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(General), Recurring = CONST(true));
                }
                action("Recurring Fixed Asset Journals")
                {
                    Caption = 'Recurring Fixed Asset Journals';
                    RunObject = Page "FA Journal Batches";
                    RunPageView = WHERE(Recurring = CONST(true));
                }
            }
            group("Cash Flow")
            {
                Caption = 'Cash Flow';
                Image = CashFlow;
                Visible = false;
                action("Cash Flow Forecasts")
                {
                    Caption = 'Cash Flow Forecasts';
                    RunObject = Page "Cash Flow Forecast List";
                }
                action("Chart of Cash Flow Accounts")
                {
                    Caption = 'Chart of Cash Flow Accounts';
                    RunObject = Page "Chart of Cash Flow Accounts";
                }
                action("Cash Flow Manual Revenues")
                {
                    Caption = 'Cash Flow Manual Revenues';
                    RunObject = Page "Cash Flow Manual Revenues";
                }
                action("Cash Flow Manual Expenses")
                {
                    Caption = 'Cash Flow Manual Expenses';
                    RunObject = Page "Cash Flow Manual Expenses";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                Visible = false;
                action("Posted Sales Invoices")
                {
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Sales Credit Memos")
                {
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Credit Memos";
                }
                action("Posted Purchase Invoices")
                {
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Purchase Credit Memos")
                {
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                }
                action("Issued Reminders")
                {
                    Caption = 'Issued Reminders';
                    Image = OrderReminder;
                    RunObject = Page "Issued Reminder List";
                }
                action("Issued Fin. Charge Memos")
                {
                    Caption = 'Issued Fin. Charge Memos';
                    Image = PostedMemo;
                    RunObject = Page "Issued Fin. Charge Memo List";
                }
                action("G/L Registers")
                {
                    Caption = 'G/L Registers';
                    Image = GLRegisters;
                    RunObject = Page "G/L Registers";
                }
                action("Cost Accounting Registers")
                {
                    Caption = 'Cost Accounting Registers';
                    RunObject = Page "Cost Registers";
                }
                action("Cost Accounting Budget Registers")
                {
                    Caption = 'Cost Accounting Budget Registers';
                    RunObject = Page "Cost Budget Registers";
                }
                action("Posted InterBank Transfers")
                {
                    Caption = 'Posted InterBank Transfers';
                    RunObject = Page "InterBank Transfers List - Pos";
                }
                action("Posted Payment Vouchers")
                {
                    Caption = 'Posted Payment Vouchers';
                    RunObject = Page "CshMgt Payment List - Posted";
                }
                action("Posted Petty Cash")
                {
                    Caption = 'Posted Petty Cash';
                    RunObject = Page "CshMgt Cash List - Posted";
                }
                action("Posted Imprests")
                {
                    Caption = 'Posted Imprests';
                    RunObject = Page "Posted imprest list";
                }
                action("Archived HELB Data")
                {
                    Caption = 'Archived HELB Data';
                    RunObject = Page "HELB Data List-Archived";
                }
                action("Archived KUCCPS Data")
                {
                    Caption = 'Archived KUCCPS Data';
                    RunObject = Page "KUCCPS Data List";
                }
            }
            group("Employee Self Service")
            {
                Caption = 'Employee Self Service';
                Image = Journals;
                Visible = true;
                action("Stores Requisitions")
                {
                    Caption = 'Stores Requisitions';
                    RunObject = Page "Store Requisitions List";
                }
                action("Purchase Requisition")
                {
                    Caption = 'Purchase Requisition';
                    RunObject = Page "Purchase requisition list";
                }
                action("Imprest Surrender")
                {
                    Caption = 'Imprest Surrender';
                    RunObject = Page "Imprest Accounting";
                }
                action("Imprest Requisitions")
                {
                    Caption = 'Imprest Requisitions';
                    RunObject = Page "Imprests List-Open";
                }
                action("Leave Applications")
                {
                    Caption = 'Leave Applications';
                    RunObject = Page "Leave Application List-Open";
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                Image = Administration;
                Visible = false;
                action(Currencies)
                {
                    Caption = 'Currencies';
                    Image = Currency;
                    RunObject = Page Currencies;
                }
                action("Accounting Periods")
                {
                    Caption = 'Accounting Periods';
                    Image = AccountingPeriods;
                    RunObject = Page "Accounting Periods";
                }
                action("Class Allowance Period")
                {
                    Caption = 'Class Allowance Period';
                    RunObject = Page "Class Allowance Period";
                }
                action("Number Series")
                {
                    Caption = 'Number Series';
                    RunObject = Page "No. Series";
                }
                action("Analysis Views")
                {
                    Caption = 'Analysis Views';
                    RunObject = Page "Analysis View List";
                }
                action("Account Schedules")
                {
                    Caption = 'Account Schedules';
                    RunObject = Page "Account Schedule Names";
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    RunObject = Page Dimensions;
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                }
                action("Bank Account Posting Groups")
                {
                    Caption = 'Bank Account Posting Groups';
                    RunObject = Page "Bank Account Posting Groups";
                }
            }
        }
        area(creation)
        {
            action("General Journal")
            {
                Caption = 'General Journal';
                Image = GeneralLedger;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                RunObject = Page "General Journal";
            }
            action("HELB Data Lines")
            {
                RunObject = Page "HELB Data Lines";
            }
            action("HELB Data")
            {
                RunObject = Page "HELB Data";
            }
        }
    }
}

profile "Acc Manager Intern"
{
    Description = 'Acc Manager Intern Role Center';
    RoleCenter = "CBSL Acc Manager Intern";
    Caption = 'Acc Manager Intern Role Center';
}

