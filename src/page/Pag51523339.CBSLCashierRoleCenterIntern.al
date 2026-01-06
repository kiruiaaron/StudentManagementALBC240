

page 51523339 "CBSL Cashier RoleCenter Intern"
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
            group("  ")
            {
                systempart(Links; Links)
                {
                }
                systempart(Notes; Notes)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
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
        }
        area(sections)
        {
            group("Advanced Finance")
            {
                Caption = 'Advanced Finance';
                Enabled = false;
                Image = Receivables;
                Visible = false;
            }
            group("Cash Managements")
            {
                Caption = 'Cash Management';
                Enabled = false;
                Image = Marketing;
                Visible = false;
                action("Back Office Receipt")
                {
                    Caption = 'Back Office Receipts';
                    RunObject = Page "Back Office Receipt List";
                }
            }
        }
        area(creation)
        {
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
                action("Posted Back Office Receipt")
                {
                    Caption = 'Posted Back Office Receipts';
                    RunObject = Page "Back Office Receipts-Posted";
                }
            }
        }
        area(reporting)
        {
            group(Periodic)
            {
                Caption = 'Periodic Reports';
            }
        }
    }
}

profile "Cashier Intern"
{
    Description = 'Cashier Intern Role Center';
    RoleCenter = "CBSL Cashier RoleCenter Intern";
    Caption = 'Cashier Intern Role Center';
}

