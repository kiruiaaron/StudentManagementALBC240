
page 51523232 "Employee Posting Group"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "CBSL Employee Posting Group";


    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Salary Account"; Rec."Salary Account")
                {
                }
                field("Income Tax Account"; Rec."Income Tax Account")
                {
                }
                field("SSF Employer Account"; REC."SSF Employer Account")
                {
                }
                field("SSF Employee Account"; REC."SSF Employee Account")
                {
                }
                field("Net Salary Payable"; REC."Net Salary Payable")
                {
                }
                field("Operating Overtime"; REC."Operating Overtime")
                {
                }
                field("Tax Relief"; REC."Tax Relief")
                {
                }
                field("Employee Provident Fund Acc."; REC."Employee Provident Fund Acc.")
                {
                }
                field("Pay Period Filter"; Rec."Pay Period Filter")
                {
                }
                field("Pension Employer Acc"; REC."Pension Employer Acc")
                {
                }
                field("Pension Employee Acc"; REC."Pension Employee Acc")
                {
                }
                field("Earnings and deductions"; REC."Earnings and deductions")
                {
                }
                field("Staff Benevolent"; REC."Staff Benevolent")
                {
                }
                field(SalaryExpenseAC; Rec.SalaryExpenseAC)
                {
                }
                field(DirectorsFeeGL; Rec.DirectorsFeeGL)
                {
                }
            }
        }
    }

    actions
    {
    }
}

