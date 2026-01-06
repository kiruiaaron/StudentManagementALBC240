page 51523348 "Training Proffesional"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Training Prof_Tech";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Qualification; Rec.Qualification)
                {
                }
                field(Instiution; Rec.Instiution)
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
            }
            field("Are you properly deployed";Rec."Are you properly deployed")
            {
            }
            field(Explain; Rec.Explain)
            {
                MultiLine = true;
            }
        }
    }

    actions
    {
    }
}

