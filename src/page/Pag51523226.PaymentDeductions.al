page 51523226 "Payment & Deductions"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Assignment Matrix";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Employer Amount"; Rec."Employer Amount")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Next Period Entry"; REC."Next Period Entry")
                {
                }
                field("Payroll Period"; Rec."Payroll Period")
                {
                }
                field(Retirement; Rec.Retirement)
                {
                }
                field("Interest Amount"; Rec."Interest Amount")
                {
                }
                field("No. of Units"; Rec."No. of Units")
                {
                }
                field(Percentage; Rec.Percentage)
                {
                }
            }
        }
    }

    actions
    {
    }
}

