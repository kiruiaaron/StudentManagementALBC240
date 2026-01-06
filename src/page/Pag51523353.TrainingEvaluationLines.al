page 51523353 "Training Evaluation Lines"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Training Evaluation Lines";
    SourceTableView = WHERE("Answer Type"=CONST(Selection));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Question;Rec.Question)
                {
                    Editable = false;
                }
                field(Selection;Rec.Selection)
                {
                }
                field("Effectivness Rating";Rec."Effectivness Rating")
                {
                }
            }
        }
    }

    actions
    {
    }
}

