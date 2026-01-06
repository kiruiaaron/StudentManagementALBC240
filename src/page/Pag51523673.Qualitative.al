

page 51523673 Qualitative
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Probation Perf Evaluation";
    SourceTableView = WHERE("Appraisal Heading Type"=FILTER("Other Goals"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Goals Description"; Rec."Goals Description")
                {
                    Caption = 'Other Attributes';
                    Editable = false;
                }
                field("Self-Assessment"; Rec."Self-Assessment")
                {
                }
                field("Supervisor Assessment"; Rec."Supervisor Assessment")
                {
                }
                field("Supervisor Rating(%)"; Rec."Supervisor Rating(%)")
                {
                }
                field("Area of Improvement"; Rec."Area of Improvement")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Appraisal Heading Type":=Rec."Appraisal Heading Type"::"Other Goals";
    end;
}

