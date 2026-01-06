page 51523740 "Timetable Subform"
{
    AutoSplitKey = true;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Timetable Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Day Number";Rec."Day Number")
                {
                }
                field("Day Name";Rec."Day Name")
                {
                }
                field("Start Time";Rec."Start Time")
                {
                }
                field("End Time";Rec."End Time")
                {
                }
                field("Slot Period (Hrs)";Rec."Slot Period (Hrs)")
                {
                }
                field("Room Type";Rec."Room Type")
                {
                }
                field("Room Code";Rec."Room Code")
                {
                }
                field("Room Name";Rec."Room Name")
                {
                }
                field(Level;rEC.Level)
                {
                    BlankZero = true;
                }
                field("Programme Code";Rec."Programme Code")
                {
                }
                field("Unit Code";Rec."Unit Code")
                {
                }
                field("Unit Name";Rec."Unit Name")
                {
                }
                field(Pool;Rec.Pool)
                {
                }
                field("No. of Students";Rec."No. of Students")
                {
                }
                field("Lecturer Code";Rec."Lecturer Code")
                {
                }
                field("Lecturer Name";Rec."Lecturer Name")
                {
                }
            }
        }
    }

    actions
    {
    }
}

