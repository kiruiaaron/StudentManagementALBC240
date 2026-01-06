page 51523378 "Departmental Performance Goals"
{
    PageType = ListPart;
    SourceTable = "Departmental Objectives";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Period; Rec.Period)
                {
                }
                field("Deparmtent Code"; Rec."Deparmtent Code")
                {
                }
                field(Objective; Rec.Objective)
                {
                }
                field(Weight; Rec.Weight)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Course Reg F&unctions")
            {
                Caption = 'Course Reg F&unctions';
                Image = "Action";
                // separator()
                // {
                // }
                action("Exemption Letter")
                {
                    Caption = 'Exemption Letter';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                }
                // separator()
                // {
                // }
                action("Undo Deleted Reg.")
                {
                    Caption = 'Undo Deleted Reg.';
                    Image = Undo;
                    Promoted = true;
                    PromotedCategory = Process;
                }
            }
            action("Key Performance Indicator")
            {
                Caption = 'Key Performance Indicator';
                Image = ResourceSkills;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Department Key Perf Ind";
                RunPageLink = "Department Goal"=FIELD(Objective),
                              "Appraisal Period"=FIELD(Period),
                              "Department Code"=FIELD("Deparmtent Code");
            }
        }
    }
}

