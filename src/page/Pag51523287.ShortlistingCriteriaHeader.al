page 51523287 "Shortlisting Criteria Header"
{
    PageType = Document;
  //todo  SourceTable = "Recruitment Needs";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                // field("Need Code";Rec."Need Code")
                // {
                // }
                // field("Job ID"; Rec."Job ID")
                // {
                // }
                // field(Description; Rec.Description)
                // {
                // }
                // field(Positions; Rec.Positions)
                // {
                // }
            }
            part(KPA; "Shortlisting Criteria")
            {
            }
            field(" "; '')
            {
                CaptionClass = Text19055415;
                Style = Standard;
                StyleExpr = TRUE;
            }
        }
    }

    actions
    {
    }

    var
        Text19055415: Label 'Shortlisting Criteria';
}

