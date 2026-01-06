page 51523776 "Staff Clearance"
{
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Related,Prepare,Invoice,Request Approval';
    SourceTable = "Staff Clearance";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No.";Rec."No.")
                {
                }
                field("Staff No.";Rec."Staff No.")
                {
                }
                field("Staff Name";Rec."Staff Name")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field(Description;Rec.Description)
                {
                }
                field("Clearing Date";Rec."Clearing Date")
                {
                }
                field(Confirmed;Rec.Confirmed)
                {
                }
                field("Immediate Supervisor";Rec."Immediate Supervisor")
                {
                }
                field(Status;Rec.Status)
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Clearance Levels")
            {
                Image = ReceiptLines;
                Promoted = true;
                PromotedCategory = Category6;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page 51523782;
                //todo RunPageLink = "Clearance No."=FIELD("No.");
            }
        }
    }
}

