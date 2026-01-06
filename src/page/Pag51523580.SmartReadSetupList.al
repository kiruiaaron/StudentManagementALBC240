

page 51523580 "Smart Read Setup List"
{
    CardPageID = "Smart Read Setup Card";
    DeleteAllowed = false;
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Smart Read Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field("Allow Entrance From"; Rec."Allow Entrance From")
                {
                }
                field("Allow Entrance To"; Rec."Allow Entrance To")
                {
                }
                field("Created By"; Rec."Created By")
                {
                    Editable = false;
                }
                field(Date; Rec.Date)
                {
                    Editable = false;
                }
                field(Active; Rec.Active)
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Percentage of Billed Amount"; Rec."Percentage of Billed Amount")
                {
                }
                field("Programme Filter"; Rec."Programme Filter")
                {
                }
                field(Messsage; Rec.Messsage)
                {
                }
                field("Schedule Message"; Rec."Schedule Message")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

