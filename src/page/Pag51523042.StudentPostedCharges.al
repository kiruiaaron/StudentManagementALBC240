page 51523042 "Student Posted Charges"
{
    Editable = false;
    PageType = ListPart;
    SourceTable = 21;
    SourceTableView = WHERE(Amount = FILTER(> 0));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Remaining Amount"; Rec."Remaining Amount")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                // field("Reg. ID"; Rec."Reg. ID")
                // {
                // }//todo
            }
        }
    }

    actions
    {
    }
}

