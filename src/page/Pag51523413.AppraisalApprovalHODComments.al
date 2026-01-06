page 51523413 "Appraisal Approval HODComments"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Appraisal Approval HODComments";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No";Rec."Appraisal No")
                {
                }
                field("Line No"; Rec."Line No")
                {
                }
                field("Appraisal Period";Rec."Appraisal Period")
                {
                }
                field(UserID; UserID)
                {
                }
                field(Date; Rec.Date)
                {
                }
                field(Comments; Rec.Comments)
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
        //"Appraisal Heading Type":="Appraisal Heading Type"::Extramural;
        Rec.Date := TODAY;
    end;
}

