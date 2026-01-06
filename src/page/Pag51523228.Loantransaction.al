
page 51523228 "Loan transaction"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Loans transactions";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Name; Rec.Name)
                {
                }
                field(Employee; Rec.Employee)
                {
                }
                field("Maximum limit"; Rec."Maximum limit")
                {
                }
                field("Loan Amount"; Rec."Loan Amount")
                {
                }
                field("Repayment Grace period"; Rec."Repayment Grace period")
                {
                }
                field("Repayment Period"; Rec."Repayment Period")
                {
                }
                field("Outstanding Amount"; Rec."Outstanding Amount")
                {
                }
                field("Amount Paid"; Rec."Amount Paid")
                {
                }
                field("Period Repayments"; Rec."Period Repayments")
                {
                }
                field("Repayment Begin Date"; Rec."Repayment Begin Date")
                {
                }
                field("Repayment End Date"; REC."Repayment End Date")
                {
                }
                field("Loan Date"; REC."Loan Date")
                {
                }
                field("No. of Repayments Period"; REC."No. of Repayments Period")
                {
                }
                field("Interest Rate"; REC."Interest Rate")
                {
                }
                field("Opening Balance"; REC."Opening Balance")
                {
                }
                field("Date Filter"; Rec."Date Filter")
                {
                }
                field("Interest Type"; REC."Interest Type")
                {
                }
                field("Interest Repaid to Date"; REC."Interest Repaid to Date")
                {
                }
                field("Cumm. Period Repayments"; REC."Cumm. Period Repayments")
                {
                }
                field("Bal Account Type"; REC."Bal Account Type")
                {
                }
                field("Bal Account No"; REC."Bal Account No")
                {
                }
                field("Interest Account"; REC."Interest Account")
                {
                }
                field("Debt Updated"; REC."Debt Updated")
                {
                }
                field("Debtor Code"; Rec."Debtor Code")
                {
                }
                field("External Interest Rate"; REC."External Interest Rate")
                {
                }
                field("Cumm. Period Repayments1"; REC."Cumm. Period Repayments1")
                {
                }
                field("Original Loan Amount"; REC."Original Loan Amount")
                {
                }
                field("HELB LOAN"; REC."HELB LOAN")
                {
                }
                field("Amortized Monthly Repayment"; REC."Amortized Monthly Repayment")
                {
                }
            }
        }
    }

    actions
    {
    }

    var
        Loans: Record "Loans transactions";
        Emp: Record Employee;
        Journal: Record "Gen. Journal Line";
}

