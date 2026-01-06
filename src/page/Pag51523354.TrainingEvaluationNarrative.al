page 51523354 "Training Evaluation-Narrative"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Training Evaluation Lines";
    SourceTableView = WHERE("Answer Type"=CONST(Narrative));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Question; Rec.Question)
                {
                    Enabled = false;
                }
                field(Narrative; Rec.Narrative)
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

