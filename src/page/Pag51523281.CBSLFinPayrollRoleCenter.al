
page 51523281 "CBSL Fin_Payroll RoleCenter"
{
    PageType = RoleCenter;
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(rolecenter)
        {
            group(" ")
            {
                part("Employees Cue"; "HR Employee Cue")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Employees Cue';
                }
            }
            group("  ")
            {
                systempart(MyNotes; MyNotes)
                {
                }
                part("My Employees"; "Employee Payroll List")
                {
                    Caption = 'My Employees';
                }
                systempart(Links; Links)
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
            action("Balance Comp. - Prev. Y&ear")
            {
                Caption = 'Balance Comp. - Prev. Y&ear';
                Image = "Report";
                RunObject = Report "Balance Comp. - Prev. Year";
            }
            group(Academics)
            {
                Caption = 'Academics';
                Image = Departments;
                group("Academics Reports")
                {
                    Caption = 'Academics Reports';
                    Image = Departments;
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
                    action("Class List Paid")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Class List Paid";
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
                        //TODO RunObject = Report "Trial Balance"7000;
                    }
                    action("Other Charges Report")
                    {
                        Image = ChangeBatch;
                        Promoted = true;
                        PromotedCategory = "Report";
                        //TODO  RunObject = Report "Trial Balance"6120;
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
                    action("Course Reg_Paid")
                    {
                        Image = PaymentPeriod;
                        Promoted = true;
                        PromotedIsBig = true;
                        RunObject = Report "Course Reg_Balances";
                    }
                }
            }
        }
        area(embedding)
        {
            action(GeneralJournals)
            {
                Caption = 'General Journals';
                Image = Journal;
              //todo  RunObject = Page "General Journal Batches";
               //todo RunPageView = WHERE("Template Type" = CONST(General), Recurring = CONST(false));
            }
            action(PurchaseJournals)
            {
                Caption = 'Purchase Journals';
               //todo RunObject = Page "General Journal Batches";
              //todo  RunPageView = WHERE("Template Type" = CONST(Purchases), Recurring = CONST(false));
            }
            action(SalesJournals)
            {
                Caption = 'Sales Journals';
               //todo RunObject = Page "General Journal Batches";
              //todo  RunPageView = WHERE("Template Type" = CONST(Sales), Recurring = CONST(false));
            }
            action(PaymentJournals)
            {
                Caption = 'Payment Journals';
                Image = Journals;
              //todo  RunObject = Page "General Journal Batches";
              //todo  RunPageView = WHERE("Template Type" = CONST(Payments), Recurring = CONST(false));
            }
            action(CashReceiptJournals)
            {
                Caption = 'Cash Receipt Journals';
                Image = Journals;
             //todo   RunObject = Page "General Journal Batches";
              //todo  RunPageView = WHERE("Template Type" = CONST("Cash Receipts"), Recurring = CONST(false));
            }
            action(ICGeneralJournals)
            {
                Caption = 'IC General Journals';
              //todo  RunObject = Page "General Journal Batches";
              //todo  RunPageView = WHERE("Template Type" = CONST(Intercompany), Recurring = CONST(false));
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
        area(sections)
        {
            group(Employees)
            {
                Caption = 'Employees';
                Image = HRSetup;
                action("Employee List")
                {
                    Caption = 'Employee List';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    RunObject = Page "HR Employee List";
                }
            }
            group(Payroll)
            {
                Caption = 'Payroll';
                Image = ResourcePlanning;
                action("Approved Lecturer Payroll")
                {
                    Caption = 'Approved Lecturer Payroll';
                    RunObject = Page "Lecturer Payroll";
                    RunPageView = SORTING("No.")
                                  ORDER(Descending)
                                  WHERE("Approval Status" = FILTER(Approved));
                }
                action("Payroll Approval")
                {
                    Caption = 'Payroll Approval';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Main Payroll";
                    RunPageView = SORTING("No.")
                                   ORDER(Descending)
                                   WHERE(Status = FILTER('Open | Pending Approval'));
                }
                action("Approved Payroll")
                {
                    Caption = 'Approved Payroll';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Main Payroll";
                    RunPageView = SORTING("No.")
                                  ORDER(Descending)
                                  WHERE(Status = FILTER(Approved));
                }
                action("Employee Salary")
                {
                    Caption = 'Employee Salary';
                    RunObject = Page "Employee Payroll List";
                }
                action("Archived Employees")
                {
                    Caption = 'Archived Employees';
                    RunObject = Page "Employee Payroll-Archived";
                }
            }
            group("Student Finance")
            {
                Caption = 'Student Finance';
                Image = CostAccounting;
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
                action("Mpesa Receipts")
                {
                    RunObject = Page MPESA;
                }
                action("Bank Receipts")
                {
                    Caption = 'MPESA & Bank Receipts';
                    RunObject = Page "Bank Receipts";
                }
                action("Posted Bank Receipts")
                {
                    Caption = 'Posted MPESA & Bank Receipts';
                    Image = PostedReceipts;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Posted Bank Receipts";
                }
                action("Class Allowance Period")
                {
                    Caption = 'Class Allowance Period';
                    Image = Allocations;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Class Allowance Period";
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
                action("Card Register List")
                {
                    Caption = 'Card Register List';
                    RunObject = Page "Card Register List";
                }
            }
            group("General Ledger")
            {
                Caption = 'General Ledger';
                Image = Ledger;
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
            }
            group(Receivables)
            {
                Caption = 'Receivables';
                Image = Receivables;
                action(Customers)
                {
                    Caption = 'Customers';
                    RunObject = Page "Customer List";
                }
                action("Sales Invoices")
                {
                    Caption = 'Sales Invoices';
                  //todo  RunObject = Page "Sales Invoice List";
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
            group("Payment Vouchers")
            {
                Caption = 'Payment Vouchers';
                action("Payment Vouchers Open")
                {
                    RunObject = Page "Payment Vouchers";
                }
                action("Payment Vouchers Pending Approvals")
                {
                    Caption = 'Payment Vouchers Pending Approvals';
                    RunObject = Page "Payment Vouchers Pending Appro";
                }
                action("Payment Vouchers Approved.")
                {
                    RunObject = Page "Payment Vouchers Approved";
                }
                action("Other Payments")
                {
                    RunObject = Page "Other Payments";
                }
                action("Posted Payment Vouchers.")
                {
                    RunObject = Page "CshMgt Payment List - Posted";
                }
            }
            group(Payables)
            {
                Caption = 'Payables';
                Image = Payables;
                action(Vendors)
                {
                    Caption = 'Vendors';
                 //todo   RunObject = Page "Vendor List";
                }
                action("Purchase Invoices")
                {
                    Caption = 'Purchase Invoices';
                   //todo RunObject = Page "Purchase Invoices";
                }
                action("Purchase Credit Memos")
                {
                    Caption = 'Purchase Credit Memos';
                   //todo RunObject = Page "Purchase Credit Memos";
                }
                action("Purchase Orders")
                {
                    Caption = 'Purchase Orders';
                 //todo   RunObject = Page "Purchase Order List";
                }
            }
            group("Imprest Requisition")
            {
                Caption = 'Imprest Requisition';
                action("ImprestRequisitions")
                {
                    Caption = 'Imprest Requisitions';
                    RunObject = Page "Imprests List-Open";
                }
                action("Imprest Pending Approval")
                {
                    RunObject = Page "Imprests List-Pending";
                }
                action("Imprest Approved")
                {
                    RunObject = Page "Imprests List-Approved";
                }
                action("Imprest Surrender")
                {
                    Caption = 'Imprest Surrender';
                    RunObject = Page "Imprest Accounting";
                }
                action("Imprest Surrender Pending")
                {
                    RunObject = Page "Imprest Accounting-Pending App";
                }
                action("Imprest Surrender Approved")
                {
                    RunObject = Page "Imprest Accounting-Approved";
                }
            }
            group("Memo Requistion")
            {
                Caption = 'Memo Requistion';
                Visible = true;
                action("Memo Requisition New")
                {
                    Caption = 'Memo Requisition New';
                    RunObject = Page "Memo List";
                }
                action("Memo Req pending Approval")
                {
                    Caption = 'Memo Req pending Approval';
                    RunObject = Page "Memo Pending Approval List";
                }
                action("Memo Requistion Approved")
                {
                    Caption = 'Memo Requistion Approved';
                    RunObject = Page "Memo Approved List";
                }
            }
            group("Employee Self Service")
            {
                Caption = 'Employee Self Service';
                Image = Journals;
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
                action("ImprestSurrender")
                {
                    Caption = 'Imprest Surrender';
                    RunObject = Page "Imprest Accounting";
                }
                action("Request To Clear")
                {
                    Caption = 'Request To Clear';
                    RunObject = Page "Clearance Approval Entries";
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
            group(Approvals)
            {
                Caption = 'Approvals';
                Image = Alerts;
                action("Pending My Approval")
                {
                    Caption = 'Pending My Approval';
                  //todo  RunObject = Page "Requests to Approve";
                }
                action("My Approval requests")
                {
                    Caption = 'My Approval requests';
                  //todo  RunObject = Page "Approval Request Entries";
                }
            }
            group(Leave)
            {
                action("New Leave Application")
                {
                    RunObject = Page "Leave Application List-Open";
                }
                action("Leave Pending Approval")
                {
                    RunObject = Page "Leave Application List-Pending";
                }
                action("Approved Leave")
                {
                    RunObject = Page "Leave Application List-Approvd";
                }
            }
            group("Facilitation And Sundry")
            {
                action("Facilitation Pending Approval")
                {
                    RunObject = Page "Petty Cash-Pending";
                }
                action("Facilitation Approved")
                {
                    RunObject = Page "Petty Cash-Approved";
                }
                action("Facilitation New")
                {
                    RunObject = Page "Petty Cash-Open";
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
        }
        area(processing)
        {
            separator(Tasks)
            {
                Caption = 'Tasks';
                IsHeader = true;
            }
            group(Payrolls)
            {
                Caption = 'Payroll';
                Image = Payables;
                action("Human Resources Setup")
                {
                    Caption = 'Human Resources Setup';
                    Image = HRSetup;
                    Promoted = true;
                    RunObject = Page 5233;
                }
                action("Import Payments And Decuctions")
                {
                    Caption = 'Import Payments And Decuctions';
                    Image = ImportCodes;
                    Promoted = true;
                    PromotedCategory = Process;
                    //todo  RunObject = XMLport 51523022;
                    Visible = false;
                }
                action("Import Earnings and Deductions")
                {
                    Caption = 'Import Earnings and Deductions';
                    //todo  RunObject = XMLport 51523030;
                }
            }
            group("HR Reports")
            {
                Caption = 'HR Reports';
                Image = HumanResources;
                group("Payroll Reports")
                {
                    Caption = 'Payroll Reports';
                    Image = HumanResources;
                    action("Payroll Summary")
                    {
                        Image = DateRange;
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report "Payroll Summary";
                    }
                    action("Bank Summarized")
                    {
                        Image = BankAccountLedger;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Employee Bank Summarized";
                    }
                    action("Bank Summarized II")
                    {
                        RunObject = Report "Employee Bank Summarized FP";
                    }
                    action("Payroll Summary II")
                    {
                        Image = ServiceTax;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Class List Paid";
                    }
                    action("Bank Advise Schedule")
                    {
                        Image = BankAccountStatement;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Bank Advise Schedule";
                    }
                    action("Statutory and Welf Deductions")
                    {
                        Caption = 'Statutory and Welf Deductions';
                        Image = TaxDetail;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Statutory and Welf Deductions";
                    }
                    action("Union Contributions")
                    {
                        Caption = 'Union Contributions';
                        Image = ResourceCosts;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Union Contributions";
                    }
                    action(NHIF)
                    {
                        Caption = 'NHIF';
                        Image = StatisticsGroup;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report NHIF;
                    }
                    action(NSSF)
                    {
                        Image = ResourceJournal;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report NSSF;
                    }
                    action(NSSF_Gross)
                    {
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        PromotedOnly = true;
                        RunObject = Report NSSF_New;
                    }
                    action("Pension Company")
                    {
                        Image = Company;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Pension Company";
                    }
                    action("Monthly PAYE Report")
                    {
                        Image = Register;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Monthly PAYE Report";
                    }
                    action("Staff A/C's")
                    {
                        Caption = 'Staff A/C''s';
                        Image = CustomerLedger;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Staff A/C's";
                    }
                    action("Earning/Deduction Analysis")
                    {
                        Image = AnalysisView;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Earning/Deduction Analysis";
                    }
                    action("Earning/Deduction Analysis II")
                    {
                        Image = AnalysisViewDimension;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Emp-Earning/Deduction Analysis";
                    }
                    action("Payment Schedule")
                    {
                        Image = PaymentHistory;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Bank Advise Schedule-Check";
                    }
                    action("Payment ScheduleII")
                    {
                        Caption = 'Payment Schedule II';
                        Image = PaymentForecast;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Bank Advise Schedule-Check2";
                    }
                    action("KRA Paye")
                    {
                        Caption = 'KRA Paye';
                        Image = TaxPayment;
                        //TODO  RunObject = XMLport 51523006;
                    }
                    action("Housing Levy")
                    {
                        //TODO  RunObject = XMLport 51523027;
                    }
                    action("P9 Form")
                    {
                        Image = TaxPayment;
                        Promoted = true;
                        RunObject = Report P9;
                    }
                    action("Payroll Journal")
                    {
                        Image = JobJournal;
                        Promoted = true;
                        RunObject = Report "FINAL GLS TRANSFER";
                    }
                }
            }
            group("HR Payroll Setup")
            {
                Image = HRSetup;
                group("Payroll Setup")
                {
                    Image = HRSetup;
                    action("Employee Posting Group")
                    {
                        Caption = 'Employee Posting Group';
                        Image = PostedVoucherGroup;
                        Promoted = true;
                        RunObject = Page "Employee Posting Group";
                    }
                    action("Bracket Tables")
                    {
                        Caption = 'Bracket Tables';
                        Image = "Table";
                        Promoted = true;
                        RunObject = Page "Bracket Tables";
                    }
                    action("Tax Table")
                    {
                        Caption = 'Tax Table';
                        Image = "Table";
                        Promoted = true;
                        RunObject = Page "Tax Table";
                    }
                    action(Earnings)
                    {
                        Caption = 'Earnings';
                        Image = Agreement;
                        Promoted = true;
                        RunObject = Page Earnings;
                    }
                    action(Deductions)
                    {
                        Caption = 'Deductions';
                        Image = ExportShipment;
                        Promoted = true;
                        RunObject = Page Deductions;
                    }
                    action("Pay Periods")
                    {
                        Caption = 'Pay Periods';
                        Image = Period;
                        Promoted = true;
                        RunObject = Page "Pay Periods";
                    }
                    action("Salary Category")
                    {
                        Caption = 'Salary Category';
                        Image = Category;
                        Promoted = true;
                        RunObject = Page "Salary CategoryL";
                    }
                }
            }
            group("Students Finance Reports")
            {
                Image = Statistics;
                action("Per Programme Balances")
                {
                    Image = PrintInstallment;
                    Promoted = true;
                    RunObject = Report "Summary Enrollment - Programme";
                }
            }
        }
    }
}

profile "Finance Payroll"
{
    Description = 'Finance Payroll Role Center';
    RoleCenter = "CBSL Fin_Payroll RoleCenter";
    Caption = 'Finance Payroll Role Center';
}
