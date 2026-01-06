page 51523391 "Employee Other Incidents List"
{
    CardPageID = "Employee Other Incidents";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = 5200;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("First Name"; Rec."First Name")
                {
                }
                field("Middle Name"; Rec."Middle Name")
                {
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                // field(Position; Rec.Position)
                // {
                // }//todo
            }
        }
    }

    actions
    {
    }
}

