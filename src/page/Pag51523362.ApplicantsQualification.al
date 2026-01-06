
page 51523362 "Applicants Qualification"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Applicants Qualification";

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
                field("From Date"; Rec."From Date")
                {
                }
                field("To Date"; Rec."To Date")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Institution/Company";Rec."Institution/Company")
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

