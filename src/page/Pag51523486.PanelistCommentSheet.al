page 51523486 "Panelist Comment Sheet"
{
    AutoSplitKey = true;
    PageType = List;
    SourceTable = 51523377;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type";Rec."Document Type")
                {
                    Editable = false;
                }
                field("Document No.";Rec."Document No.")
                {
                    Editable = false;
                }
                field("Application No.";Rec."Application No.")
                {
                    Editable = false;
                }
                field(Comment;Rec.Comment)
                {
                }
                field(Date;Rec.Date)
                {
                    Editable = false;
                }
                field("User ID";Rec."User ID")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

