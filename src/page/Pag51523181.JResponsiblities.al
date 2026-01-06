
page 51523181 "J. Responsiblities"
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
            part(KPA; "Job Responsiblities")
            {
                SubPageLink = "Job ID"=FIELD("Job ID");
            }
            // field(; '')
            // {
            //     CaptionClass = Text19035248;
            //     Style = Standard;
            //     StyleExpr = TRUE;
            // }//TODO
        }
    }

    actions
    {
    }

    var
        Text19035248: Label 'Key Responsibilities';
}

