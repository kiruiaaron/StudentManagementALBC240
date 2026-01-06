
page 51523407 "Training Evaluation List-Appr"
{
    Caption = 'Training Evaluation List-Approved';
    CardPageID = "Training Evaluation Card";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Training Evaluation";
    SourceTableView = WHERE(Status = CONST("Pending Approval"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Evaluation  Date";Rec."Evaluation  Date")
                {
                }
                field("Employee No"; Rec."Employee No")
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                }
                field("No. Series"; Rec."No. Series")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(Designation; Rec.Designation)
                {
                }
                field(Period; Rec.Period)
                {
                }
                field("No. Of Days";Rec."No. Of Days")
                {
                }
                field("Training Insitution";Rec."Training Insitution")
                {
                }
                field(Venue; Rec.Venue)
                {
                }
                field("Tuition Fee";Rec."Tuition Fee")
                {
                }
                field("Per Diem";Rec."Per Diem")
                {
                }
                field("Air Ticket";Rec."Air Ticket")
                {
                }
                field("Total Cost";Rec."Total Cost")
                {
                }
                field("Course Title";Rec."Course Title")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Planned Start Date";Rec."Planned Start Date")
                {
                }
                field("Planned End Date";Rec."Planned End Date")
                {
                }
            }
        }
    }

    actions
    {
    }
}

