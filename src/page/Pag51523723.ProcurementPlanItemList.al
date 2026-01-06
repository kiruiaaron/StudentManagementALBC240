page 51523723 "Procurement Plan Item List"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = "Procurement Plan Line";
    SourceTableView = WHERE("Document Type"=FILTER("Departmental Plan"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Select;Rec.Select)
                {
                }
                field(Description;Rec.Description)
                {
                }
                field("Quantity Remaining";Rec."Quantity Remaining")
                {
                }
                field("Unit Cost";Rec."Unit Cost")
                {
                }
                field("Total Cost";Rec."Total Cost")
                {
                }
                field("Category Code";Rec."Category Code")
                {
                }
                field("Quantity Rem. (1st Sem)";Rec."Quantity Rem. (1st Sem)")
                {
                }
                field("Quantity Rem. (2nd Sem)";Rec."Quantity Rem. (2nd Sem)")
                {
                }
                field("Quantity Rem. (3rd Sem)";Rec."Quantity Rem. (3rd Sem)")
                {
                }
            }
        }
    }

    actions
    {
    }
}

