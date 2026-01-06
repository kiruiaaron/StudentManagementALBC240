
page 51523068 "Lecture Rooms"
{
    PageType = List;
    Caption = 'Lecture Rooms';
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Lecture Rooms";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Building Code"; Rec."Building Code")
                {
                }
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Minimum Capacity"; Rec."Minimum Capacity")
                {
                }
                field("Maximum Capacity"; Rec."Maximum Capacity")
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field(Facilities; Rec.Facilities)
                {
                }
                field("Reserve For"; Rec."Reserve For")
                {
                }
            }
        }
    }

    actions
    {
    }
}

