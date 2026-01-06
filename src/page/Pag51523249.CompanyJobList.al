page 51523249 "Company Job List"
{
    CardPageID = "Job Positions";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Company jobs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job ID"; Rec."Job ID")
                {
                }
                field("Job Description"; Rec."Job Description")
                {
                }
                field("No of Posts"; Rec."No of Posts")
                {
                }
                field("Position Reporting to"; Rec."Position Reporting to")
                {
                }
                field("Occupied Position"; Rec."Occupied Position")
                {
                }
            }
        }
    }

    actions
    {
    }
}

