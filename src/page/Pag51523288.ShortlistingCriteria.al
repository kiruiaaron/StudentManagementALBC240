page 51523288 "Shortlisting Criteria"
{
    PageType = ListPart;
    SourceTable = "R. Shortlisting Criteria";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("Duration Units"; Rec."Duration Units")
                {
                }
                field(Duration; Rec.Duration)
                {
                }
            }
        }
    }

    actions
    {
    }
}

