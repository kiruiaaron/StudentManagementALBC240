
page 51523097 "Stage Charges"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Stage Charges";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Recovered First"; Rec."Recovered First")
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field("Student Type"; Rec."Student Type")
                {
                }
                field("Recovery Priority"; Rec."Recovery Priority")
                {
                }
                field("Distribution (%)"; Rec."Distribution (%)")
                {
                }
                field("Distribution Account"; Rec."Distribution Account")
                {
                }
                field("Exam Fee"; Rec."Exam Fee")
                {
                }
                field("Campus Code"; Rec."Campus Code")
                {
                }
                field("Fees Type"; Rec."Fees Type")
                {
                }
                field("Programme Code"; Rec."Programme Code")
                {
                }
                field("Stage Code"; Rec."Stage Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

