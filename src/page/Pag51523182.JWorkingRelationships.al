
page 51523182 "J. Working Relationships"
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
            part(KPA; "Job Working Relationships")
            {
                SubPageLink = "Job ID"=FIELD("Job ID");
            }
            // field(; '')
            // {
            //     CaptionClass = Text19007263;
            //     Style = Standard;
            //     StyleExpr = TRUE;
            // }//TODO
        }
    }

    actions
    {
    }

    var
        Text19007263: Label 'Working Relationships';
}

