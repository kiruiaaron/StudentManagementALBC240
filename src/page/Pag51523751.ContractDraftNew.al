page 51523751 "Contract Draft-New"
{
    CardPageID = "Contract Draft";
    Editable = false;
    PageType = List;
    SourceTable = "Contract Draft";
    SourceTableView = WHERE(Status=FILTER(New));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No.";Rec."No.")
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field("Contract Initiation No.";Rec."Contract Initiation No.")
                {
                }
                field(Description;Rec.Description)
                {
                }
                field("Created By";Rec."Created By")
                {
                }
                field("Created Date";Rec."Created Date")
                {
                }
            }
        }
    }

    actions
    {
    }
}

