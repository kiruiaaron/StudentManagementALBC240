
page 51523255 "Applications Cue"
{
    PageType = CardPart;
    SourceTable = "Academic Cue";

    layout
    {
        area(content)
        {
            cuegroup(Applications)
            {
                Caption = 'Applications';
                field("Application - Pending App Fee";Rec."Application - Pending App Fee")
                {
                    ApplicationArea = Basic,Suite;
                    DrillDownPageID = "Pending Payments List";
                }
                field("Application - Pending Process";Rec."Application - Pending Process")
                {
                    ApplicationArea = Basic,Suite;
                    DrillDownPageID = "Paid Applications List";
                }
                field("Provisional - Admitted Student";Rec."Provisional - Admitted Student")
                {
                    ApplicationArea = Basic,Suite;
                    DrillDownPageID = "Print Admission Letter";
                }
                field("Admitted Student";Rec."Admitted Student")
                {
                    ApplicationArea = Basic,Suite;
                    DrillDownPageID = "Admitted Students";
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.SETFILTER(UserFilter,USERID);
        Rec.SETFILTER(DateFilter,FORMAT(WORKDATE));
    end;
}

