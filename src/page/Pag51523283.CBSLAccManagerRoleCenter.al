page 51523283 "CBSL Acc Manager RoleCenter"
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
                part("Finance Performance";"Finance Performance")
                {
                    Visible = false;
                }
                part("Account Manager Activities";"Account Manager Activities")
                {
                }
                part("My Customers";"My Customers")
                {
                }
                part("Trial Balance";"Trial Balance")
                {
                    AccessByPermission = TableData 17=R;
                    ApplicationArea = Basic,Suite;
                }
                part("Power BI Report Spinner Part";"Power BI Report Spinner Part")
                {
                    ApplicationArea = Basic,Suite;
                }
            }
            group("  ")
            {
                part("Trailing Sales Orders Chart";"Trailing Sales Orders Chart")
                {
                    Visible = false;
                }
                part("My Job Queue";"My Job Queue")
                {
                    Visible = false;
                }
                part("Cash Flow Forecast Chart";"Cash Flow Forecast Chart")
                {
                }
                part("My Vendors";"My Vendors")
                {
                }
                part("Favorite Accounts";"My Accounts")
                {
                    ApplicationArea = Basic,Suite;
                    Caption = 'Favorite Accounts';
                }
                part("Report Inbox Part";"Report Inbox Part")
                {
                }
                systempart(MyNotes;MyNotes)
                {
                }
            }
            group("   ")
            {
                part("Purchase Agent Activities";"Purchase Agent Activities")
                {
                }
                part("My Vendor";"My Vendors")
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
                RunObject = Report 51523101;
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
                        RunObject = Report 51523020;
                    }
                    action("Class allowance report")
                    {
                        Promoted = true;
                        PromotedIsBig = true;
                        RunObject = Report 51523025;
                    }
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
                    action("Class List Paid & allowed")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523009;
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
                       //todo RunObject = Report "Trial Balance"7000;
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
                    action(" Helb Data Report")
                    {
                        Caption = ' Helb Data Report';
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523140;
                    }
                    action("Course Registration Report Aud")
                    {
                        Image = Registered;
                        Promoted = true;
                        PromotedIsBig = true;
                        RunObject = Report 51523147;
                    }
                }
                action("Course Reg_Paid")
                {
                    Image = PaymentPeriod;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Report 51523148;
                }
                action("Course Registration Report")
                {
                    Image = "Report";
                    RunObject = Report 51523153;
                }
                action("Graduation Award List")
                {
                    Caption = 'Graduation Award List';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Report 51523004;
                }
                action("Exam Serial No Report")
                {
                    Caption = 'Exam Serial No Report';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Report 51523210;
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
                    RunObject = Report 51523020;
                }
                action("Course Registration Report FN")
                {
                    Image = PrintExcise;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523153;
                }
                action("Registered Students Per Unit")
                {
                    Image = PrintExcise;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523166;
                }
                action("Helb Data Report")
                {
                    Image = PrintExcise;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523140;
                }
                action("NITA Levy Report")
                {
                    Image = PrintReport;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523185;
                }
            }
        }
        area(embedding)
        {
            action(GeneralJournals)
            {
                Caption = 'General Journals';
                Image = Journal;
                //TODO RunObject = Page "General Journal Batches";
                // RunPageView = WHERE("Template Type"=CONST(General),
                //                     Recurring=CONST(No));
            }
            action(PurchaseJournals)
            {
                Caption = 'Purchase Journals';
                //TODO RunObject = Page "General Journal Batches";
                // RunPageView = WHERE(Template Type=CONST(Purchases),
                //                     Recurring=CONST(No));
            }
            action(SalesJournals)
            {
                Caption = 'Sales Journals';
                //TODO RunObject = Page "General Journal Batches";
                // RunPageView = WHERE(Template Type=CONST(Sales),
                //                     Recurring=CONST(No));
            }
            action(PaymentJournals)
            {
                Caption = 'Payment Journals';
                Image = Journals;
                //TODO RunObject = Page "General Journal Batches";
                // RunPageView = WHERE(Template Type=CONST(Payments),
                //                     Recurring=CONST(No));
            }
            action(CashReceiptJournals)
            {
                Caption = 'Cash Receipt Journals';
                Image = Journals;
                //TODO RunObject = Page "General Journal Batches";
                // RunPageView = WHERE(Template Type=CONST(Cash Receipts),
                //                     Recurring=CONST(No));
            }
            action(ICGeneralJournals)
            {
                Caption = 'IC General Journals';
                //TODO RunObject = Page "General Journal Batches";
                // RunPageView = WHERE(Template Type=CONST(Intercompany),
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
                    action("General&Ledger")
                    {
                        RunObject = Page 118;
                    }
                    action(Semesters)
                    {
                        Image = FixedAssetLedger;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page 51523085;
                    }
                }
            }
        }
        area(sections)
        {
            group("Admission/Application ")
            {
                action("Application Pending App Fee")
                {
                    Caption = 'Application Pending App Fee';
                    RunObject = Page "Pending Payments List";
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
                action("SPP Claims")
                {
                    RunObject = Page 51523511;
                }
                action("Student Billing-GSS")
                {
                    Caption = 'Student Billing-GSS';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Registration List -GSS";
                }
                action("Mpesa Receipts")
                {
                    Caption = 'Mpesa Receipts';
                    Image = ReceivableBill;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523462;
                }
                action("Posted Mpesa Receipts")
                {
                    Caption = 'Posted Mpesa Receipts';
                    Image = PostedReceipts;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523463;
                }
                action("Bank Receipts")
                {
                    Caption = 'MPESA & Bank Receipts';
                    RunObject = Page 51523613;
                }
                action("Posted Bank Receipts")
                {
                    Caption = 'Posted MPESA & Bank Receipts';
                    Image = PostedReceipts;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523614;
                }
                action("Posted Application Receipt-List")
                {
                    Caption = 'Posted Application Receipt-List';
                    RunObject = Page 51523324;
                }
                action("Admitted students")
                {
                    RunObject = Page "Admitted Students";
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
                action("Student Finance Clearance")
                {
                    Caption = 'Student Finance Clearance';
                    Image = OpportunitiesList;
                    Promoted = true;
                    RunObject = Page 51523304;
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
                action("Programme List")
                {
                    RunObject = Page "Programmes List";
                }
                action("Card Register List")
                {
                    RunObject = Page 51523582;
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
                action(Customers)
                {
                    Caption = 'Customers';
                    RunObject = Page "Customer List";
                }
                action("Sales Invoices")
                {
                    Caption = 'Sales Invoices';
                 //TODO   RunObject = Page "Sales Invoice List";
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
                  //TODO  RunObject = Page "Vendor List";
                }
                action("Purchase Invoices")
                {
                    Caption = 'Purchase Invoices';
                  //TODO  RunObject = Page "Purchase Invoices";
                }
                action("Purchase Credit Memos")
                {
                    Caption = 'Purchase Credit Memos';
                  //TODO  RunObject = Page "Purchase Credit Memos";
                }
                action("Approved Purchase Requistions")
                {
                    RunObject = Page "Approved Purchase requisitions";
                }
                action("Purchase Orders")
                {
                    Caption = 'Purchase Orders';
                   //TODO RunObject = Page "Purchase Order List";
                }
            }
            group("Cash Management")
            {
                Caption = 'Cash Management';
                Image = Bank;
                action("Back Office Receipts")
                {
                    Caption = 'Back Office Receipts';
                    RunObject = Page 51523118;
                }
                action("Posted Back Office Receipts")
                {
                    Caption = 'Posted Back Office Receipts';
                    RunObject = Page 51523120;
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
                    RunObject = Page 51523112;
                }
                action("Payment&Vouchers")
                {
                    Caption = 'Payment Vouchers';
                    RunObject = Page 51523128;
                }
                action("Payment Vouchers Pending ")
                {
                    RunObject = Page 51523499;
                }
                action("Payment Vouchers Approved")
                {
                    RunObject = Page 51523500;
                }
                action("Posted&Payment Vouchers")
                {
                    RunObject = Page 51523125;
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
            group("Imprest&Surrender")
            {
                action("Imprest Surrender Pending")
                {
                    RunObject = Page 51523542;
                }
                action("Imprest Surrender Approved")
                {
                    RunObject = Page 51523543;
                }
                action("Imprest Surrender Posted")
                {
                    RunObject = Page 51523571;
                }
            }
            group(Imprestss)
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
            }
            group("Payment& Vouchers")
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
                action("Payments Vouchers Paid")
                {
                    RunObject = Page 51523558;
                }
                action("Posted Payment Vouchers.")
                {
                    RunObject = Page 51523125;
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
                action("Payment Vouchers")
                {
                    Caption = 'Payment Vouchers';
                    RunObject = Page 51523128;
                }
                action("Other Payments")
                {
                    Caption = 'Other Payments';
                    RunObject = Page 51523121;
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
                    Visible = false;
                }
                action("Store Requistion List")
                {
                    Caption = 'Store Requistion List';
                    RunObject = Page 51523151;
                }
                action("PRs Pending Committe Approval")
                {
                    Caption = 'PRs Pending Committe Approval';
                    RunObject = Page 51523590;
                }
                action("PRs Committe Approved")
                {
                    Caption = 'PRs Committe Approved';
                    RunObject = Page 51523591;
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
                action(Insurance)
                {
                    Caption = 'Insurance';
                    RunObject = Page "Insurance List";
                }
                action("Fixed Assets G/L Journals")
                {
                    Caption = 'Fixed Assets G/L Journals';
                    //TODO RunObject = Page "General Journal Batches";
                    // RunPageView = WHERE("Template Type"=CONST(Assets),
                    //                     Recurring=CONST(No));
                }
                action("Fixed Assets Journals")
                {
                    Caption = 'Fixed Assets Journals';
                    RunObject = Page "FA Journal Batches";
                   //TODO RunPageView = WHERE(Recurring=CONST(No));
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
                    //TODO RunObject = Page "General Journal Batches";
                    // RunPageView = WHERE(Template Type=CONST(General),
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
                    //TODO RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                   //TODO RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Purchase Credit Memos")
                {
                    Caption = 'Posted Purchase Credit Memos';
                  //TODO  RunObject = Page "Posted Purchase Credit Memos";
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
                action("Posted Imprests")
                {
                    Caption = 'Posted Imprests';
                    RunObject = Page 51523141;
                }
                action("Archived HELB Data")
                {
                    Caption = 'Archived HELB Data';
                    RunObject = Page 51523053;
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
                action("Imprest Surrender Pending1")
                {
                    RunObject = Page "Imprest Accounting-Pending App";
                }
                action("Imprest Surrender Approved1")
                {
                    RunObject = Page "Imprest Accounting-Approved";
                }
                action("Imprest Requisitions")
                {
                    Caption = 'Imprest Requisitions';
                    RunObject = Page "Imprests List-Open";
                }
                action("Pending My Approval")
                {
                    Caption = 'Pending My Approval';
                 //TODO   RunObject = Page "Requests to Approve";
                }
                action("Clearance Requests to Approve")
                {
                    Caption = 'Clearance Requests to Approve';
                    RunObject = Page 51523669;
                }
                action("Request To Clear")
                {
                    RunObject = Page 51523428;
                }
                action("Student Clearance (Open)")
                {
                    RunObject = Page 51523421;
                }
                action("Student Pending Clearance")
                {
                    RunObject = Page 51523520;
                }
                action("Student Clearance (Cleared)")
                {
                    RunObject = Page 51523521;
                }
                action("My Approval requests")
                {
                    Caption = 'My Approval requests';
                   //TODO RunObject = Page "Approval Request Entries";
                }
                action("Leave Applications")
                {
                    Caption = 'Leave Applications';
                    RunObject = Page "Leave Application List-Open";
                }
                action("Fleet Booking")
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
                action("Facilitation All Pending")
                {
                    RunObject = Page 51523593;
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
                action("Purchase Requistion Types")
                {
                    RunObject = Page 51523473;
                }
                action("Imprest And Facility Types")
                {
                    RunObject = Page 51523541;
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
                action("Smart Read Setup List")
                {
                    Caption = 'Smart Read Setup List';
                    RunObject = Page 51523580;
                }
                action("User Setup")
                {
                    Caption = 'User Setup';
                    RunObject = Page 51523532;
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
                RunObject = Page 51523052;
            }
            action("HELB Data")
            {
                RunObject = Page 51523051;
            }
        }
    }
}

profile "Account Manager"
{
    Description = 'Accounting Manager Role Center';
    RoleCenter = "CBSL Acc Manager RoleCenter";
    Caption = 'Accounting Manager Role Center';
}

