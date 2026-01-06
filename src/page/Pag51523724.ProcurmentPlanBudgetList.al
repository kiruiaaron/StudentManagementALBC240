page 51523724 "Procurment Plan Budget List"
{
    PageType = List;
    SourceTable = "Procurement Plan Budget";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Department Code";Rec."Department Code")
                {
                }
                field("Plan Period";Rec."Plan Period")
                {
                }
                field("Budgeted Amount";Rec."Budgeted Amount")
                {
                }
            }
        }
    }

    actions
    {
    }
}

