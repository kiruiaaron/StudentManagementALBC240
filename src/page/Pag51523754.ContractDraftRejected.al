page 51523754 "Contract Draft-Rejected"
{
    CardPageID = "Contract Draft";
    Editable = false;
    PageType = List;
    SourceTable = "Contract Draft";
    SourceTableView = WHERE(Status=FILTER(Rejected));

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

