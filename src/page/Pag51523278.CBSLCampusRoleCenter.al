
page 51523278 "CBSL Campus Role Center"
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
                part("Trial Balance"; "Trial Balance")
                {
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
                systempart(MyNotes; MyNotes)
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
            action("Cashier Executive Summary")
            {
                Image = "report";
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Report "Cashier Executive Summary";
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
                        //TODO RunObject = Report "Trial Balance"6120;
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
                        RunObject = Report "Students Exemptions";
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
                }
            }
        }
        area(embedding)
        {
            action(GeneralJournals)
            {
                Caption = 'General Journals';
                Image = Journal;
               //todo RunObject = Page "General Journal Batches";
               //todo RunPageView = WHERE("Template Type" = CONST(General), Recurring = CONST(false));
            }
            action(PurchaseJournals)
            {
                Caption = 'Purchase Journals';
              //todo  RunObject = Page "General Journal Batches";
             //todo  RunPageView = WHERE("Template Type" = CONST(Purchases), Recurring = CONST(false));
            }
            action(SalesJournals)
            {
                Caption = 'Sales Journals';
               //todo RunObject = Page "General Journal Batches";
               //todo RunPageView = WHERE("Template Type" = CONST(Sales), Recurring = CONST(false));
            }
            action(PaymentJournals)
            {
                Caption = 'Payment Journals';
                Image = Journals;
              //todo  RunObject = Page "General Journal Batches";
              //todo  RunPageView = WHERE("Template Type" = CONST(Payments), Recurring = CONST(false));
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
            group("Cash Management ")
            {
                Caption = 'Cash Management';
                Image = Marketing;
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
                action("Cashiers Executive Summaries")
                {
                    Image = SuggestCustomerPayments;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Cashier Executive Summary";
                }
            }
            group("Admissions/Applications")
            {
                Caption = 'Admissions/Applications';
                Image = RegisteredDocs;
                action("Enquiry list")
                {
                    Caption = 'Enquiry list';
                    RunObject = Page "Enquiry List";
                    Visible = false;
                }
                action(Applications)
                {
                    Caption = 'Applications';
                    RunObject = Page "Application Form Header list";
                }
                action("Dean'sCommitee")
                {
                    Caption = 'Dean''s Commitee';
                    RunObject = Page "Application Form Board Process";
                    Visible = false;
                }
                action("Application Pending App Fee")
                {
                    Caption = 'Application Pending App Fee';
                    RunObject = Page "Pending Payments List";
                }
                action("Application Pending Processing")
                {
                    Caption = 'Application Pending Processing';
                    RunObject = Page "Pending Payments List";
                }
                action("Registrar Approval")
                {
                    Caption = 'Registrar Approval';
                    RunObject = Page "Application Registrar Approval";
                    Visible = false;
                }
                action("Dean's Commitee")
                {
                    Caption = 'Dean''s Commitee';
                    RunObject = Page "Application Form Board Process";
                    Visible = false;
                }
                action("Provisional Admitted Students")
                {
                    Caption = 'Provisional Admitted Students';
                    RunObject = Page "Print Admission Letter";
                }
                action("Provisional Admitted-KSM")
                {
                    Caption = 'Provisional Admitted-KSM';
                    RunObject = Page "Print Admission Letter-KSM";
                }
                action("Rejected Applications")
                {
                    Caption = 'Rejected Applications';
                    RunObject = Page "Rejected Applications List";
                }
                action("Admitted Students")
                {
                    Caption = 'Admitted Students';
                    RunObject = Page "Admitted Students";
                }
            }
            group("Student Finance")
            {
                Caption = 'Student Finance/Management';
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
            }
            group(Clearances)
            {
                Caption = 'Student Clearance';
                Image = Intrastat;
                action("Clearance List")
                {
                    Caption = 'Clearance List';
                    RunObject = Page "Clearance List";
                }
                action("Student Balances")
                {
                    RunObject = Page "Student Balance List";
                }
            }
            group(Alumini)
            {
                Caption = 'Alumini';
                Image = LotInfo;
                action("Student Aluminae")
                {
                    Caption = 'Student Aluminae';
                    RunObject = Page "Aluminae List";
                }
                action("Dropped Students")
                {
                    Caption = 'Dropped Students';
                    RunObject = Page "Dropped Student List";
                }
            }
            group("Time Table")
            {
                Caption = 'Time Table';
                Image = Worksheets;
                action("Teaching Time Table")
                {
                    Caption = 'Teaching Time Table';
                    Image = Timeline;
                    Promoted = true;
                    PromotedCategory = New;
                    RunObject = Page "Manual Time Table";
                }
                action("Exam Time Table")
                {
                    Caption = 'Exam Time Table';
                    Image = Timeline;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Exam Time Table";
                }
                action("Special Exam Time Table")
                {
                    Caption = 'Special Exam Time Table';
                    Image = "Table";
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Supp Exam Time Table";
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
                 //todo   RunObject = Page "Sales Invoice List";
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
                action(Vendors)
                {
                    Caption = 'Vendors';
                   //todo RunObject = Page "Vendor List";
                }
                action("Purchase Invoices")
                {
                    Caption = 'Purchase Invoices';
                  //todo  RunObject = Page "Purchase Invoices";
                }
                action("Purchase Credit Memos")
                {
                    Caption = 'Purchase Credit Memos';
                  //todo  RunObject = Page "Purchase Credit Memos";
                }
                action("Purchase Orders")
                {
                    Caption = 'Purchase Orders';
                  //todo  RunObject = Page "Purchase Order List";
                }
            }
            group("Cash Management")
            {
                Caption = 'Cash Management';
                Image = Bank;
                action("Mpesa Receipts")
                {
                    Caption = 'Mpesa Receipts';
                    Image = ReceivableBill;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page MPESA;
                }
                action("Posted Mpesa Receipts")
                {
                    Caption = 'Posted Mpesa Receipts';
                    Image = PostedReceipts;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Posted MPESA Receipt";
                }
                action("Bank Accounts")
                {
                    Caption = 'Bank Accounts';
                    RunObject = Page "Bank Account List";
                    Visible = false;
                }
                action("Bank Account Reconciliation")
                {
                    Caption = 'Bank Account Reconciliation';
                    RunObject = Page "Bank Acc. Reconciliation List";
                    Visible = false;
                }
                action(Interbank)
                {
                    Caption = 'Interbank';
                    RunObject = Page "InterBank Transfers List - Unp";
                }
                action("PaymentVouchers")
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
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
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
                 //todo   RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                   //todo RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Purchase Credit Memos")
                {
                    Caption = 'Posted Purchase Credit Memos';
                   //todo RunObject = Page "Posted Purchase Credit Memos";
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
                    RunObject = Page "Purchase requisition list-self";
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
                action("Pending My Approval")
                {
                 //todo   RunObject = Page "Requests to Approve";
                }
                action("New Facilitation")
                {
                    RunObject = Page "Petty Cash-Open";
                }
                action("Pending Facilitation")
                {
                    RunObject = Page "Petty Cash-Pending";
                }
                action("Approved Facilitation")
                {
                    RunObject = Page "Petty Cash-Approved";
                }
                action("My Approval Requests")
                {
                  //todo  RunObject = Page "Approval Request Entries";
                }
                action("Leave Applications")
                {
                    Caption = 'Leave Applications';
                    RunObject = Page "Leave Application List-Open";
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
    }
}

profile Campus
{
    Description = 'Campus Role Center';
    RoleCenter = "CBSL Campus Role Center";
    Caption = 'Campus Role Center';
}

