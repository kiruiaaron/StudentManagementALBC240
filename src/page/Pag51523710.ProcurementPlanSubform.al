page 51523710 "Procurement Plan Subform"
{
    AutoSplitKey = true;
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = 51523031;
    SourceTableView = WHERE("Document Type"=FILTER("Departmental Plan"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description;Rec.Description)
                {
                }
                field("Category Code";Rec."Category Code")
                {
                }
                field(Quantity;Rec.Quantity)
                {
                }
                field("Unit of Measure Code";Rec."Unit of Measure Code")
                {
                }
                field("Unit Cost";Rec."Unit Cost")
                {
                }
                field("Total Cost";Rec."Total Cost")
                {
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
                field("Quantity (1st Sem)";Rec."Quantity (1st Sem)")
                {
                }
                field("Quantity (2nd Sem)";Rec."Quantity (2nd Sem)")
                {
                }
                field("Quantity (3rd Sem)";Rec."Quantity (3rd Sem)")
                {
                }
                field("Total Cost (1st Sem)";Rec."Total Cost (1st Sem)")
                {
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
                field("Total Cost (2nd Sem)";Rec."Total Cost (2nd Sem)")
                {
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
                field("Total Cost (3rd Sem)";Rec."Total Cost (3rd Sem)")
                {
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
                field(Balanced;Rec.Balanced)
                {
                }
            }
        }
    }

    actions
    {
    }
}

