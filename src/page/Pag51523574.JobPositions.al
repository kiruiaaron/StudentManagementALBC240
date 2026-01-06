

page 51523574 "Job Positions"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Company jobs";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Job ID"; Rec."Job ID")
                {
                }
                field("Job Description"; Rec."Job Description")
                {
                    Caption = '<Job Title>';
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
                field("Vacant Posistions"; Rec."Vacant Posistions")
                {
                }
                field("No of Position"; Rec."No of Position")
                {
                }
                field(Grade; Rec.Grade)
                {
                }
                field(Department; Rec.Department)
                {
                }
                field("Probation Period"; Rec."Probation Period")
                {
                }
            }
        }
    }

    actions
    {
    }
}

