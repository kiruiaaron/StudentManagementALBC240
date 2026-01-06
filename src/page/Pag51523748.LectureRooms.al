page 51523748 "Lecture Room"
{
    PageType = List;
    SourceTable = "Lecture Room";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code;Rec.Code)
                {
                }
                field(Name;Rec.Name)
                {
                }
                field(Type;Rec.Type)
                {
                }
                field(Capacity;Rec.Capacity)
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field("Slot Period (Hrs)";Rec."Slot Period (Hrs)")
                {
                }
                field(Active;Rec.Active)
                {
                }
            }
        }
    }

    actions
    {
    }
}

