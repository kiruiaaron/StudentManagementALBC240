
page 51523282 "HR Employee Cue"
{
    PageType = CardPart;
    SourceTable = "Hr Cue";

    layout
    {
        area(content)
        {
            cuegroup("HR Employees")
            {
                Caption = 'HR Employees';
                field("Employee-Active";Rec."Employee-Active")
                {
                    ApplicationArea = Basic,Suite;
                    Caption = 'Active Employees';
                    DrillDownPageID = "HR Employee List";
                }
                field("Employee-Male";Rec."Employee-Male")
                {
                    ApplicationArea = Basic,Suite;
                    Caption = 'Employees - Male';
                    DrillDownPageID = "HR Employee List";
                }
                field("Employee-Female";Rec."Employee-Female")
                {
                    ApplicationArea = Basic,Suite;
                    Caption = 'Employees - Female';
                    DrillDownPageID = "HR Employee List";
                }
                field(InactiveEmp;Rec."Employee-InActive")
                {
                    ApplicationArea = Basic,Suite;
                    Caption = 'In-Active Employees';
                }
            }
        }
    }

    actions
    {
    }
}

