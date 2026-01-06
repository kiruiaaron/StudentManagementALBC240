
page 51523227 Deductions
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Deductions;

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
                field(Type; Rec.Type)
                {
                }
                field("Tax deductible"; Rec."Tax deductible")
                {
                }
                field(Advance; Rec.Advance)
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field(Percentage; Rec.Percentage)
                {
                }
                field("Calculation Method"; Rec."Calculation Method")
                {
                }
                field("G/L Account"; Rec."G/L Account")
                {
                }
                field("Flat Amount"; REC."Flat Amount")
                {
                }
                field("Total Amount"; Rec."Total Amount")
                {
                }
                field("Date Filter"; Rec."Date Filter")
                {
                }
                field("Posting Group Filter"; Rec."Posting Group Filter")
                {
                }
                field(Loan; Rec.Loan)
                {
                }
                field("Maximum Amount"; Rec."Maximum Amount")
                {
                }
                field("Grace Period"; Rec."Grace Period")
                {
                }
                field("Repayment Period"; Rec."Repayment Period")
                {
                }
                field("Pay Period Filter"; Rec."Pay Period Filter")
                {
                }
                field("Pension Scheme"; Rec."Pension Scheme")
                {
                }
                field("Deduction Table"; REC."Deduction Table")
                {
                }
                field("G/L Account Employer"; Rec."G/L Account Employer")
                {
                }
                field("Percentage Employer"; Rec."Percentage Employer")
                {
                }
                field("Minimum Amount"; Rec."Minimum Amount")
                {
                }
                field("Flat Amount Employer"; REC."Flat Amount Employer")
                {
                }
                field("Total Amount Employer"; REC."Total Amount Employer")
                {
                }
                field("Loan Type"; REC."Loan Type")
                {
                }
                field("Show Balance"; REC."Show Balance")
                {
                }
                field(CoinageRounding; REC.CoinageRounding)
                {
                }
                field("Employee Filter"; REC."Employee Filter")
                {
                }
                field("Opening Balance"; REC."Opening Balance")
                {
                }
                field("Department Filter"; Rec."Department Filter")
                {
                }
                field("Balance Mode"; REC."Balance Mode")
                {
                }
                field("Main Loan Code"; REC."Main Loan Code")
                {
                }
                field(Shares; REC.Shares)
                {
                }
                field("Show on report"; REC."Show on report")
                {
                }
                field("Non-Interest Loan"; REC."Non-Interest Loan")
                {
                }
                field("Exclude when on Leave"; REC."Exclude when on Leave")
                {
                }
                field("Co-operative"; REC."Co-operative")
                {
                }
                field("Total Shares"; REC."Total Shares")
                {
                }
                field(Rate; REC.Rate)
                {
                }
                field(IsMandatory; REC.IsMandatory)
                {
                }
                field(IsStatutoryDeduction; REC.IsStatutoryDeduction)
                {
                }
                field("IsCoop/LnRep"; REC."IsCoop/LnRep")
                {
                }
                field("IsUnion/SalAdvance"; REC."IsUnion/SalAdvance")
                {
                }
                field(Sorting; REC.Sorting)
                {
                }
                field(Rounding; REC.Rounding)
                {
                }
                field(IsProvident; REC.IsProvident)
                {
                }
                field(StaffBenevolent; REC.StaffBenevolent)
                {
                }
                field(Insurance; REC.Insurance)
                {
                }
                field(StimaInvestment; REC.StimaInvestment)
                {
                }
                field(SACCOLoanRepay; REC.SACCOLoanRepay)
                {
                }
                field("SACCOShare Contr"; REC."SACCOShare Contr")
                {
                }
                field("Customer Posting Group"; Rec."Customer Posting Group")
                {
                }
                field(PostingGroup; REC.PostingGroup)
                {
                }
                field("Voluntary Pension"; REC."Voluntary Pension")
                {
                }
                field(Summary; REC.Summary)
                {
                }
                field("NSSF Vol."; REC."NSSF Vol.")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Deductions Mass Update")
            {
                Caption = 'Deductions Mass Update';
                Image = Add;
                Promoted = true;

                trigger OnAction()
                begin
                    Actions := Actions::Add;
                    Sources := Sources::Deduction;
                   //todo AssignReport.UsePayment(Rec, Actions, Sources);
                    AssignReport.RUN;
                end;
            }
        }
    }

    var
        Payment: Record Earnings temporary;
        PaymentCode: Code[10];
        "Actions": Option Add,edit,Delete;
        Sources: Option Payment,Deduction,Saving;
        AssignReport: Report  "Mass Update Deductions";
}

