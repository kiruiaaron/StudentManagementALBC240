

page 51523152 "Store Requisition Line UP"
{
    PageType = ListPart;
    SourceTable = "Store Requistion Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Requistion No"; Rec."Requistion No")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Qty in store"; Rec."Qty in store")
                {
                }
                field("Request Status"; Rec."Request Status")
                {
                }
                field("Action Type"; Rec."Action Type")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field("Total Budget"; Rec."Total Budget")
                {
                }
                field("Current Month Budget"; Rec."Current Month Budget")
                {
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                }
                field("Line Amount"; Rec."Line Amount")
                {
                }
                field("Quantity Requested"; Rec."Quantity Requested")
                {
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                }
                field("Current Actuals Amount"; Rec."Current Actuals Amount")
                {
                }
                field(Committed; Rec.Committed)
                {
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                }
                field("Shortcut Dimension 4 Code"; Rec."Shortcut Dimension 4 Code")
                {
                }
                field("Issuing Store"; Rec."Issuing Store")
                {
                }
            }
        }
    }

    actions
    {
    }
}

