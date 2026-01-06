page 51523746 "Timetable Units"
{
    InsertAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Related,Prepare,Invoice,Request Approval';
    SourceTable = "Timetable Unit";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Programme Code";Rec."Programme Code")
                {
                }
                field("Unit Code";Rec."Unit Code")
                {
                }
                field("Lecturer Code";Rec."Lecturer Code")
                {
                }
                field("Lecturer Name";Rec."Lecturer Name")
                {
                }
                field(Level;rEC.Level)
                {
                }
                field("Unit Name";Rec."Unit Name")
                {
                }
                field("Slot Period (Hrs)";Rec."Slot Period (Hrs)")
                {
                }
                field("No. of Students";Rec."No. of Students")
                {
                }
                field(Pool;Rec.Pool)
                {
                }
                field("No. of Students Per Pool";Rec."No. of Students Per Pool")
                {
                }
                field("Room Type";Rec."Room Type")
                {
                }
                field(Assigned;Rec.Assigned)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.SETCURRENTKEY("Programme Code",Level,"No. of Students");
        Rec.ASCENDING(TRUE);
    end;
}

