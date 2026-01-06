

page 51523464 "Mpesa Error Logs"
{
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Mpesa Error Logs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Mpesa Ref No."; Rec."Mpesa Ref No.")
                {
                }
                field("Student No."; Rec."Student No.")
                {
                }
                field("Error Description"; Rec."Error Description")
                {
                }
                field(Date; Rec.Date)
                {
                }
            }
        }
    }

    actions
    {
    }
}

