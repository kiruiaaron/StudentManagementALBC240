page 51523276 "CBSL Student Fin Role Center"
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
                systempart(MyNotes;MyNotes)
                {
                }
                part("Student Billing";"Student Billing List")
                {
                    Caption = 'Student Billing';
                    Visible = true;
                }
                part("Bank Account";"Bank Account List")
                {
                    Caption = 'Bank Account';
                }
                part(Charge;Charge)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Import Receipts")
            {
                Caption = 'Import Receipts';
                Image = ImportExport;
              //todo  RunObject = XMLport 51523010;
                Visible = false;
            }
            action("Close Current Semester")
            {
                Caption = 'Close Current Semester';
                Image = "Report";
              //todo  RunObject = Report 39006016;
                Visible = false;
            }
            action("Post Batch Billing")
            {
                Caption = 'Post Batch Billing';
                Image = Report2;
                Promoted = true;
             //todo   RunObject = Report 39005980;
                Visible = false;
            }
            action("Genereal Setup")
            {
                Caption = 'Genereal Setup';
                Image = GeneralPostingSetup;
                Promoted = true;
                RunObject = Page 51523088;
            }
            action("General&journal")
            {
                Caption = 'General journal';
                Image = Journal;
                RunObject = Page "General Journal";
            }
            action(Programme)
            {
                Caption = 'Programmes';
                Image = List;
                Promoted = true;
                RunObject = Page "Programmes List";
            }
        }
        area(embedding)
        {
            action(Customer)
            {
                Caption = 'Customers';
                Image = Customer;
                Promoted = true;
                RunObject = Page "Customer List";
            }
            action("Student&Billing")
            {
                Caption = 'Student Billing';
                Image = "Order";
                Promoted = true;
                RunObject = Page 51523277;
            }
            action("Stores Requisitions")
            {
                Caption = 'Stores Requisitions';
                RunObject = Page "Store Requisitions List";
            }
            action("Request To Clear")
            {
                RunObject = Page 51523428;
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
            group(Fleet)
            {
                action("Fleet Booking (New)")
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
                action("Facilitation Pending Approval")
                {
                    RunObject = Page 51523530;
                }
                action("Facilitation Approved")
                {
                    RunObject = Page 51523531;
                }
                action("Facilitation New")
                {
                    RunObject = Page 51523528;
                }
            }
        }
        area(reporting)
        {
            group("Reports And Analysis")
            {
                Caption = 'Reports And Analysis';
                Image = Journals;
                action("Fee Structure")
                {
                    Caption = 'Fee Structure';
                    Image = Balance;
                    RunObject = Report 51523018;
                }
                action("Proforma Invoices")
                {
                    Caption = 'Proforma Invoices';
                    Image = PrintVoucher;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523093;
                    Visible = true;
                }
                action("Student Statements")
                {
                    Caption = 'Student Statements';
                    Image = Journals;
                    RunObject = Report 51523095;
                }
                action("Payment Journals")
                {
                    Caption = 'Payment Journals';
                    Image = Journals;
                   //todo RunObject = Page "General Journal Batches";
                    // RunPageView = WHERE("Template Type"=CONST(Payments),
                    //                     Recurring=CONST(No));
                }
                action("General Journals")
                {
                    Caption = 'General Journals';
                    Image = Journal;
                    //todo RunObject = Page "General Journal Batches";
                    // RunPageView = WHERE("Template Type"=CONST(General),
                    //                     Recurring=CONST(No));
                }
                action("Student Billings Analysis")
                {
                    Caption = 'Student Billings Analysis';
                    Image = "Report";
                    RunObject = Report 51523096;
                }
                action("Registration Billing")
                {
                    Caption = 'Registration Billing';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523097;
                }
                action("Students Balances")
                {
                    Caption = 'Students Balances';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523078;
                }
                action("Customer - Summary Aging Simp.")
                {
                    Caption = 'Customer - Summary Aging Simp.';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 109;
                }
                action("Customer - Student Aging Simp.")
                {
                    Caption = 'Customer - Student Aging Simp.';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523098;
                }
                action("Customer -Summary Aging Debit.")
                {
                    Caption = 'Customer -Summary Aging Debit.';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523099;
                }
                action("Customer Summary Aging Credit.")
                {
                    Caption = 'Customer Summary Aging Credit.';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523100;
                }
                action("Aged&Accounts Receivable-New")
                {
                    Caption = 'Aged Accounts Receivable-New';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523101;
                }
                action("KCA - Summary Aging")
                {
                    Caption = 'KCA - Summary Aging';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523102;
                }
                action("Aged Accounts Receivable-New")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Report 51523101;
                }
            }
            separator(History)
            {
                Caption = 'History';
                IsHeader = true;
            }
            action("Navi&gate")
            {
                Caption = 'Navi&gate';
                Image = Navigate;
              //todo  RunObject = Page Navigate;
            }
            action("general journal")
            {
                Caption = 'general journal';
                Image = Journal;
                Promoted = true;
                RunObject = Page "General Journal";
            }
        }
        area(sections)
        {
            group(Basics)
            {
                Caption = 'Basics';
                action(Programmes)
                {
                    Caption = 'Programmes';
                    Image = List;
                    Promoted = true;
                    RunObject = Page "Programmes List";
                }
                action(Customers)
                {
                    Caption = 'Customers';
                    Image = Customer;
                    Promoted = true;
                    RunObject = Page "Customer List";
                }
                action("Student-Billing")
                {
                    Caption = 'Student Billing';
                    Image = "Order";
                    Promoted = true;
                    RunObject = Page 51523277;
                }
                action("Student Billing")
                {
                    Caption = 'Student Billing';
                    Image = OpportunitiesList;
                    Promoted = true;
                    RunObject = Page 51523304;
                }
            }
            group(Approvals)
            {
                Caption = 'Approvals';
                Image = Alerts;
                action("Pending My Approval")
                {
                    Caption = 'Pending My Approval';
                   //todo RunObject = Page "Requests to Approve";
                }
                action("My Approval requests")
                {
                    Caption = 'My Approval requests';
                   //todo RunObject = Page "Approval Request Entries";
                }
            }
        }
    }
}

profile "Student Finance"
{
    Description = 'Student Finance Role Center';
    RoleCenter = "CBSL Student Fin Role Center";
    Caption = 'Student Finance Role Center';
}

