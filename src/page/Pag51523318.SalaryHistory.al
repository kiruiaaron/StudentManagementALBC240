
page 51523318 "Salary History"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "CBSL Employee Ledger Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Employee; Rec.Employee)
                {
                }
                field("Payroll Period"; Rec."Payroll Period")
                {
                }
                field("Basic Pay"; Rec."Basic Pay")
                {
                }
                field("Income Tax";Rec."Income Tax")
                {
                }
                field(BfMpr; Rec.BfMpr)
                {
                }
                field("Net Pay";Rec."Net Pay")
                {
                }
                field(Year; Rec.Year)
                {
                }
                field(TaxableAmount; Rec.TaxableAmount)
                {
                }
                field(MothsWorked; Rec.MothsWorked)
                {
                }
            }
        }
    }

    actions
    {
    }
}

