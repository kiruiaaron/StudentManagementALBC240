page 51523297 "CBSL Fin accounting RoleCenter"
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
                part("Finance Performance";"Finance Performance")
                {
                    Visible = false;
                }
                part("Account Manager Activities";"Account Manager Activities")
                {
                    Visible = true;
                }
                part("My Customers";"My Customers")
                {
                    Visible = true;
                }
                part("Trial Balance";"Trial Balance")
                {
                    AccessByPermission = TableData 17=R;
                    ApplicationArea = Basic,Suite;
                    Visible = true;
                }
                part("Power BI Report Spinner Part";"Power BI Report Spinner Part")
                {
                    ApplicationArea = Basic,Suite;
                    Visible = true;
                }
            }
            group("  ")
            {
                part("Trailing Sales Orders Chart";"Trailing Sales Orders Chart")
                {
                    Visible = true;
                }
                part("My Job Queue";"My Job Queue")
                {
                    Visible = false;
                }
                part("Cash Flow Forecast Chart";"Cash Flow Forecast Chart")
                {
                    Visible = true;
                }
                part("My Vendors";"My Vendors")
                {
                    Visible = true;
                }
                part("Favorite Accounts";9153)
                {
                    ApplicationArea = Basic,Suite;
                    Caption = 'Favorite Accounts';
                    Visible = true;
                }
                part("Report Inbox Part";"Report Inbox Part")
                {
                    Visible = true;
                }
                systempart(MyNotes;MyNotes)
                {
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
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
                        RunObject = Report 51523006;
                    }
                    action("By Programme")
                    {
                        Image = Report2;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523007;
                    }
                    action("By Stage")
                    {
                        Image = Report2;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523007;
                    }
                    action("Class List Paid")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523103;
                    }
                    action("Class List  Not Paid & Allowed")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523010;
                    }
                    action("Class List- Paid & Paid SPP")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523011;
                    }
                    action("Class List- Paid & Allowed")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523011;
                    }
                    action("Class List- Paid & Paid-NEW")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523012;
                    }
                    action("Student List")
                    {
                        Image = ResourceJournal;
                        Promoted = true;
                        PromotedCategory = "Report";
                      //todo  RunObject = Report "Trial Balance"7000;
                    }
                    action("Other Charges Report")
                    {
                        Image = ChangeBatch;
                        Promoted = true;
                        PromotedCategory = "Report";
                       //todo RunObject = Report "Trial Balance"6120;
                    }
                    action("Students Registered")
                    {
                        Image = Register;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523013;
                    }
                    action("Student Exemptions")
                    {
                        Image = Excise;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523014;
                    }
                    action("Student Details")
                    {
                        Caption = 'Student Details';
                        Image = CustomerLedger;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523015;
                    }
                    action("Student Contacts")
                    {
                        Caption = 'Student Contacts';
                        Image = ContactReference;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523016;
                    }
                    action("Course Registration Form")
                    {
                        Caption = 'Course Registration Form';
                        Image = ResourceCosts;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523017;
                    }
                    action("Nominal Roll Exams")
                    {
                        Image = DataEntry;
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report 51523006;
                    }
                }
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
                        RunObject = Page 51523085;
                    }
                    action("General Setup")
                    {
                        Image = SetupLines;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page 51523088;
                    }
                    action("General Ledger Setup")
                    {
                        RunObject = Page 118;
                    }
                    action("Users Setup")
                    {
                        RunObject = Page 119;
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
                // RunPageView = WHERE("Template Type"=CONST(General),
                //                     Recurring=CONST(No));
            }
            action(PurchaseJournals)
            {
                Caption = 'Purchase Journals';
                //todo RunObject = Page "General Journal Batches";
                // RunPageView = WHERE("Template Type"=CONST(Purchases),
                //                     Recurring=CONST(No));
            }
            action(SalesJournals)
            {
                Caption = 'Sales Journals';
                //todo RunObject = Page "General Journal Batches";
                // RunPageView = WHERE(Template Type=CONST(Sales),
                //                     Recurring=CONST(No));
            }
            action(PaymentJournals)
            {
                Caption = 'Payment Journals';
                Image = Journals;
                //todo RunObject = Page "General Journal Batches";
                // RunPageView = WHERE(Template Type=CONST(Payments),
                //                     Recurring=CONST(No));
            }
            action(CashReceiptJournals)
            {
                Caption = 'Cash Receipt Journals';
                Image = Journals;
                //todo RunObject = Page "General Journal Batches";
                // RunPageView = WHERE(Template Type=CONST(Cash Receipts),
                //                     Recurring=CONST(No));
            }
            action(ICGeneralJournals)
            {
                Caption = 'IC General Journals';
                //todo RunObject = Page "General Journal Batches";
                //todo RunPageView = WHERE(Template Type=CONST(Intercompany),
                //                     Recurring=CONST(No));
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
                action("Class&Allowance Period")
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
                    RunObject = Page 51523050;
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
                   //todo RunObject = Page "Sales Invoice List";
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
                  //todo  RunObject = Page "Vendor List";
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
                    RunObject = Page 51523112;
                }
                action("Payment&Vouchers")
                {
                    Caption = 'Payment Vouchers';
                    RunObject = Page 51523128;
                }
                action("Petty Cash")
                {
                    Caption = 'Petty Cash';
                    RunObject = Page 51523121;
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
                    RunObject = Page 51523112;
                }
                action("Back Office Receipt List")
                {
                    Caption = 'Back Office Receipt List';
                    RunObject = Page 51523118;
                }
                action("Payment&Voucherss")
                {
                    Caption = 'Payment Vouchers';
                    RunObject = Page 51523128;
                }
                action("Other&Payments")
                {
                    Caption = 'Other Payments';
                    RunObject = Page 51523121;
                }
                action(Imprestss)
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
                    RunObject = Page 51523151;
                }
            }
            group("Fixed&Assets")
            {
                Caption = 'Fixed Assets';
                Image = FixedAssets;
                action("Fixed Assets")
                {
                    Caption = 'Fixed Assets';
                    RunObject = Page "Fixed Asset List";
                }
                action("Fixed Asset List-Procurement Complete")
                {
                    Caption = 'Fixed Asset List-Procurement Complete';
                    RunObject = Page 51523623;
                }
                action(Insurance)
                {
                    Caption = 'Insurance';
                    RunObject = Page "Insurance List";
                }
                action("Fixed Assets G/L Journals")
                {
                    Caption = 'Fixed Assets G/L Journals';
                  //todo  RunObject = Page "General Journal Batches";
                 //todo   RunPageView = WHERE(Template Type=CONST(Assets),
                                      //  Recurring=CONST(No));
                }
                action("Fixed Assets Journals")
                {
                    Caption = 'Fixed Assets Journals';
                    RunObject = Page "FA Journal Batches";
                 //todo   RunPageView = WHERE(Recurring=CONST(No));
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
                  //todo  RunObject = Page "General Journal Batches";
                    //todo RunPageView = WHERE(Template Type=CONST(General),
                    //                     Recurring=CONST(true));
                }
                action("Recurring Fixed Asset Journals")
                {
                    Caption = 'Recurring Fixed Asset Journals';
                    RunObject = Page "FA Journal Batches";
                    RunPageView = WHERE(Recurring=CONST(true));
                }
            }
            group("Cash Flow")
            {
                Caption = 'Cash Flow';
                Image = CashFlow;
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
                //todo    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Purchase Credit Memos")
                {
                    Caption = 'Posted Purchase Credit Memos';
                  //todo  RunObject = Page "Posted Purchase Credit Memos";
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
                    RunObject = Page 51523114;
                }
                action("Posted Payment Vouchers")
                {
                    Caption = 'Posted Payment Vouchers';
                    RunObject = Page 51523125;
                }
                action("Posted Petty Cash")
                {
                    Caption = 'Posted Petty Cash';
                    RunObject = Page 51523126;
                }
            }
            group(Imprest)
            {
                Caption = 'Imprest';
                action("Imprest List")
                {
                    RunObject = Page 51523533;
                }
                action("Imprest List Pending")
                {
                    RunObject = Page 51523534;
                }
                action("Imprest List Approved")
                {
                    RunObject = Page 51523535;
                }
                action("Posted Imprest List")
                {
                    RunObject = Page 51523141;
                }
                action("Employee User Accounts")
                {
                    RunObject = Page 51523532;
                }
                action("Cancelled Imprest List")
                {
                    RunObject = Page 51523145;
                }
                action("Imprest And Facility Types")
                {
                    RunObject = Page 51523541;
                }
            }
            group("Payment Vouchers")
            {
                Caption = 'Payment Vouchers';
                action("Payment Vouchers Open")
                {
                    RunObject = Page 51523128;
                }
                action("Payment Vouchers Pending Approvals")
                {
                    Caption = 'Payment Vouchers Pending Approvals';
                    RunObject = Page 51523499;
                }
                action("Payment Vouchers Approved.")
                {
                    RunObject = Page 51523500;
                }
                action("Other Payments")
                {
                    RunObject = Page 51523121;
                }
                action("Posted Payment Vouchers.")
                {
                    RunObject = Page 51523125;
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
                action("Student Clearance (Open)")
                {
                    RunObject = Page 51523421;
                }
                action("Student Clearance (Cleared)")
                {
                    RunObject = Page 51523423;
                }
                action("My Approval requests")
                {
                    Caption = 'My Approval requests';
                  //todo  RunObject = Page "Approval Request Entries";
                }
                action("Posted Imprests")
                {
                    Caption = 'Posted Imprests';
                    RunObject = Page 51523141;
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
                    RunObject = Page 51523208;
                }
            }
            group("Employee Requisition")
            {
                Caption = 'Employee Requisition';
                action("Employee Requisitions")
                {
                    RunObject = Page "Employee Requisitions";
                }
                action("Employee Requisitions Pending")
                {
                    RunObject = Page "Employee Requisitions Pending";
                }
                action("Employee Requisitions Approved")
                {
                    RunObject = Page "Employee Requisitions Approved";
                }
            }
            group(Fleet)
            {
                action("Fleet Booking (new)")
                {
                    RunObject = Page "Fleet Booking List";
                }
                action("Fleet Booking Pending")
                {
                    RunObject = Page "Fleet Booking Pending";
                }
                action("Fleet Booking Approved")
                {
                    RunObject = Page "Fleet Booking Approved";
                }
            }
            group(SpaceBooking)
            {
                Caption = 'Space Booking';
                action("Space Bookings-New")
                {
                    RunObject = Page 51523701;
                }
                action("Space Bookings-Pending")
                {
                    RunObject = Page 51523702;
                }
                action("Space Bookings-Approved")
                {
                    RunObject = Page 51523703;
                }
                action("Space Bookings-Rejected")
                {
                    RunObject = Page 51523704;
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
                    RunObject = Page 51523539;
                }
            }
            group("Facilitation And Sundry")
            {
                action("Facilitation New")
                {
                    RunObject = Page 51523528;
                }
                action("Facilitation Pending Approval")
                {
                    RunObject = Page 51523530;
                }
                action("Facilitation Approved")
                {
                    RunObject = Page 51523531;
                }
                action("Approved Purchase Requiaitions")
                {
                    RunObject = Page "Approved Purchase requisitions";
                }
                action("Facilitation All Approved")
                {
                    RunObject = Page 51523537;
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                Image = Administration;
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
        }
    }
}

profile "Finance Accounting"
{
    Description = 'Finance Accounting Role Center';
    RoleCenter = "CBSL Fin accounting RoleCenter";
    Caption = 'Finance Accounting Role Center';
}


