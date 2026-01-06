

page 51523157 "Budgetary Control Setup"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Budgetary Control Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Mandatory; Rec.Mandatory)
                {
                }
            }
            group(Budget)
            {
                Caption = 'Budget';
                field("Current Budget Code"; Rec."Current Budget Code")
                {
                }
                field("Current Budget Start Date"; Rec."Current Budget Start Date")
                {
                }
                field("Current Budget End Date"; Rec."Current Budget End Date")
                {
                }
                field("Budget Dimension 1 Code"; Rec."Budget Dimension 1 Code")
                {
                }
                field("Budget Dimension 2 Code"; Rec."Budget Dimension 2 Code")
                {
                }
                field("Budget Dimension 3 Code"; Rec."Budget Dimension 3 Code")
                {
                }
                field("Budget Dimension 4 Code"; Rec."Budget Dimension 4 Code")
                {
                }
                field("Budget Dimension 5 Code"; Rec."Budget Dimension 5 Code")
                {
                }
                field("Budget Dimension 6 Code"; Rec."Budget Dimension 6 Code")
                {
                }
                field("Allow OverExpenditure"; Rec."Allow OverExpenditure")
                {
                }
                field("Over Expenditure Limit"; Rec."Over Expenditure Limit")
                {
                }
            }
            group(Actuals)
            {
                Caption = 'Actuals';
                field("Analysis View Code";Rec."Analysis View Code")
                {
                }
                field("Dimension 1 Code"; Rec."Dimension 1 Code")
                {
                }
                field("Dimension 2 Code"; Rec."Dimension 2 Code")
                {
                }
                field("Dimension 3 Code"; Rec."Dimension 3 Code")
                {
                }
                field("Dimension 4 Code"; Rec."Dimension 4 Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

