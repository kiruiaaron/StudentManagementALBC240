page 51523684 "Online App Req Attachments"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Online App Req Attachment";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field("Required File Description"; Rec."Required File Description")
                {
                }
                field(Mandatory; Rec.Mandatory)
                {
                }
                field(Section; Rec.Section)
                {
                }
            }
        }
    }

    actions
    {
    }
}

