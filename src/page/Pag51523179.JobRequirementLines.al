page 51523179 "Job Requirement Lines"
{
    PageType = ListPart;
    SourceTable = "Job Requirement";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Qualification Type"; Rec."Qualification Type")
                {
                }
                field("Qualification Code"; Rec."Qualification Code")
                {
                }
                field(Qualification; Rec.Qualification)
                {
                }
                field(Priority; Rec.Priority)
                {
                }
                field("Score ID"; Rec."Score ID")
                {
                }
            }
        }
    }

    actions
    {
    }
}

