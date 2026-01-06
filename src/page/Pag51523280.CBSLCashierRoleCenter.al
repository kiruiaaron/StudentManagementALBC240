page 51523280 "CBSL Cashier Role Center"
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
                part("Students Cue"; "Students Cue")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Students Cue';
                }
                systempart(Outlook; Outlook)
                {
                }
            }
            group("   ")
            {
                systempart(Links; Links)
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
        area(processing)
        {
            group("Academic reports")
            {
                action("Student Balances")
                {
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    //TODO  RunObject = Report 39005807;
                }
                action("Fee Statements")
                {
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Customer Balances";
                }
                action("Statistics By Programme Category")
                {
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Student Audit";
                }
            }
            action("Cashier Executive Summary")
            {
                Image = SuggestCustomerPayments;
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Report "Cashier Executive Summary";
            }
        }
        area(embedding)
        {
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
            action("Application Pending App Fee")
            {
                Caption = 'Application Pending App Fee';
                RunObject = Page "Pending Payments List";
            }
            action("Application Pending Processing")
            {
                Caption = 'Application Pending Processing';
                RunObject = Page "Paid Applications List";
            }
            action("Registrar Approval")
            {
                Caption = 'Registrar Approval';
                RunObject = Page "Application Registrar Approval";
                Visible = false;
            }
            action("ACA-Student Clearance (Approved)")
            {
                Caption = 'ACA-Student Clearance (Approved)';
                RunObject = Page "ACA-Student Clearance (Approv)";
            }
        }
        area(sections)
        {
            group("Advanced Finance")
            {
                Caption = 'Advanced Finance';
                Image = Receivables;
                action("Chart of Accounts")
                {
                    Caption = 'Chart of Accounts';
                    RunObject = Page "Chart of Accounts";
                }
            }
            group("Cash Management")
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
            }
            group("Employee Self Service")
            {
                Caption = 'Employee Self Service';
                Image = Journals;
                action("Stores Requisitions")
                {
                    Caption = 'Stores Requisitions';
                    RunObject = Page "Store Requisitions List- self";
                }
                action("Approved Store Requisitions")
                {
                    RunObject = Page "Approved Store Requisitions";
                }
                action("Purchase Requisition")
                {
                    Caption = 'Purchase Requisition';
                    RunObject = Page "Purchase requisition list-self";
                    Visible = true;
                }
                action("Approved Purchase Requisition")
                {
                    RunObject = Page "Approved Purchase req Self";
                }
                action("Imprest Requisitions")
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
                    RunObject = Page "Imprests List-Approved"
;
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
                action("Student List")
                {
                    RunObject = Page "Admitted Students";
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
            group(Leave)
            {
                Enabled = false;
                Visible = false;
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
            group(Fleet)
            {
                action("Fleet Booking ")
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
                    RunObject = Page "ACA-Student Clearance (Open)";
                }
                action("Student Clearance (Cleared)")
                {
                    RunObject = Page "ACA-Student Clearance(Cleared)";
                }
                action("Request To Clear")
                {
                    RunObject = Page "Request To Clear";
                }
                action("My Approval requests")
                {
                    Caption = 'My Approval requests';
                   //todo RunObject = Page "Approval Request Entries";
                }
            }
        }
        area(reporting)
        {
            group(Periodic)
            {
                Caption = 'Periodic Reports';
                group(AcadReports2)
                {
                    Caption = 'Academic Reports';
                    Image = AnalysisView;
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
                        RunObject = Report "Class List- Paid & Paid";
                    }
                    action("Class List- Paid & Paid-NEW")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Class List- Paid & Paid S";
                    }
                    action("Student List Report")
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
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = CustomerLedger;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Students Details2";
                    }
                    action("Student Contacts")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = ContactReference;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Students Contacts";
                    }
                    action("Course Registration Form")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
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

profile "Cashier"
{
    Description = 'Cashier Role Center';
    RoleCenter = "CBSL Cashier Role Center";
    Caption = 'Cashier Role Center';
}
