page 51523254 "Students Cue"
{
    PageType = CardPart;
    SourceTable = "Academic Cue";

    layout
    {
        area(content)
        {
            cuegroup(Students)
            {
                Caption = 'Students';
                field("Students - Current";Rec."Students - Current")
                {
                    ApplicationArea = Basic,Suite;
                    DrillDownPageID = "Student List";
                }
                field("Students - Alluminae";Rec."Students - Alluminae")
                {
                    ApplicationArea = Basic,Suite;
                    DrillDownPageID = "Student List";
                }
                field("Students - Discplinary";Rec."Students - Discplinary")
                {
                    ApplicationArea = Basic,Suite;
                    DrillDownPageID = "Student List";
                }
                field("Students - Registration";REC."Students - Registration")
                {
                    ApplicationArea = Basic,Suite;
                    DrillDownPageID = "Student List";
                }
                field("Students - Leave";Rec."Students - Leave")
                {
                    ApplicationArea = Basic,Suite;
                    DrillDownPageID = "Student List";
                }
            }
        }
    }

    actions
    {
    }
}

