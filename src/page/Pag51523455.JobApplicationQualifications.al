page 51523455 "Job Application Qualifications"
{
    AutoSplitKey = false;
    PageType = List;
    SourceTable = "Job Application Qualification";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Qualification Type";Rec."Qualification Type")
                {
                }
                field(Qualification;Rec.Qualification)
                {
                }
                field("From Date";Rec."From Date")
                {
                }
                field("To Date";Rec."To Date")
                {
                }
                field(Type;Rec.Type)
                {
                }
                field("Institution/Company";Rec."Institution/Company")
                {
                }
            }
        }
    }

    actions
    {
    }
}

