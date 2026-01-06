page 51523176 "J. Position Supervised"
{
    PageType = Document;
    SourceTable = "Company jobs";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("Job ID"; Rec."Job ID")
                {
                }
                field("Job Description"; Rec."Job Description")
                {
                }
            }
            part(KPA; "Position Supervised")
            {
                SubPageLink = "Job ID"=FIELD("Job ID");
            }
            // field(; '')
            // {
            //     CaptionClass = Text19055674;
            //     Style = Standard;
            //     StyleExpr = TRUE;
            // }//todo
        }
    }

    actions
    {
    }

    var
        Text19055674: Label 'Positions Supervised';
}

