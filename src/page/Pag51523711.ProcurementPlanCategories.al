page 51523711 "Procurement Plan Categories"
{
    PageType = List;
    SourceTable = "Procurement Plan Category";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code;Rec.Code)
                {
                }
                field(Description;Rec.Description)
                {
                }
                field(Type;Rec.Type)
                {
                }
                field("Item Type";Rec."Item Type")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

