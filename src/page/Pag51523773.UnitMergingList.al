page 51523773 "Unit Merging List"
{
    CardPageID = "Unit Merging List";
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Related,Prepare,Invoice,Request Approval';
    SourceTable = "Unit Merging";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Programme Code";Rec."Programme Code")
                {
                }
                field("Unit Code";Rec."Unit Code")
                {
                }
                field("Unit Name";Rec."Unit Name")
                {
                }
                field("No. of Related Units";Rec."No. of Related Units")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(" ")
            {
                Image = Print;
                action("Related Units")
                {
                    Ellipsis = true;
                    Image = Relationship;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    RunObject = Page 51523774;
                    //todo RunPageLink = "Base Programme Code"=FIELD("Programme Code"),
                         //         "Base Unit Code"=FIELD("Unit Code");
                }
            }
        }
    }
}

