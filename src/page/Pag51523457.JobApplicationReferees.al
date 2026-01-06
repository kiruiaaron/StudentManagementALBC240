

page 51523457 "Job Application Referees"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Job Application Referees";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Names; Rec.Names)
                {
                }
                field(Designation; Rec.Designation)
                {
                }
                field(Company; Rec.Company)
                {
                }
                field(Address; Rec.Address)
                {
                }
                field("Telephone No"; Rec."Telephone No")
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field(No; Rec.No)
                {
                }
            }
        }
    }

    actions
    {
    }
}

