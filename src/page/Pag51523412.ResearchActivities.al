
page 51523412 "Research Activities"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Appraisal Approval HODComments";
    SourceTableView = WHERE("Appraisal Heading Type"=FILTER(Research));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Appraisal Heading Type":=Rec."Appraisal Heading Type"::Research;
    end;
}

