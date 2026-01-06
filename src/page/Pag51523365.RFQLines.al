
page 51523365 "RFQ Lines"
{
    PageType = ListPart;
    SourceTable = "RFQ Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                }
                field("No."; Rec."No.")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Posting Group"; Rec."Posting Group")
                {
                    Visible = false;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    Visible = false;
                }
                field("Procurement Description"; Rec.Description)
                {
                    Caption = 'Procurement Description';
                    Editable = true;
                }
                field("Description 2"; Rec."Description 2")
                {
                    Visible = false;
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field(Specifications; Rec.Specifications)
                {
                    Caption = 'Employee Specifications';
                    Editable = false;
                }
                field("Lowest Quote Price";Rec."Lowest Quote Price")
                {
                    Visible = false;
                }
                field("Vendor Selected"; Rec."Vendor Selected")
                {
                }
            }
        }
    }

    actions
    {
    }
}

