page 51523178 "J. Specification"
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
                field("Total Score"; Rec."Total Score")
                {
                }
            }
            part(KPA;  "Job Requirement Lines")
            {
                SubPageLink = "Job Id"=FIELD("Job ID");
            }
            // field(; '')
            // {
            //     CaptionClass = Text19024070;
            //     Style = Standard;
            //     StyleExpr = TRUE;
            // }//todo
        }
    }

    actions
    {
    }

    var
        Text19024070: Label 'Job Specification';
}

