

page 51523358 "CBSL Accounting M Intern"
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
                Visible = false;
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
        /* group(Finance)
        {
            Caption = 'Finance';
            Image = ExecuteBatch;
            group("Finance Reports")
            {
                Caption = 'Finance Reports';
                Image = ExecuteBatch;
                action("<Cashier Executive Summary>")
                {
                    Caption = 'Cashier Executive Summary';
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    RunObject = Report "Cashier Executive Summary";
                }
            }
        } *///todo
        area(sections)
        {
            group("Student Finance")
            {
                Caption = 'Student Finance';
                Image = CostAccounting;
                action("Class Allowance Period")
                {
                    Caption = 'Class Allowance Period';
                    Image = Allocations;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Class Allowance Period";
                }
            }
        }
    }
}

profile "Accounting M Intern"
{
    Description = 'Accounting M Intern Role Center';
    RoleCenter = "CBSL Accounting M Intern";
    Caption = 'Accounting M Intern Role Center';
}

