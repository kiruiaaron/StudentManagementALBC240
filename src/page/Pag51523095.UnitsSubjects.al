page 51523095 "Units/Subjects"
{
    PageType = List;
    SourceTable = "Units/Subjects.";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code;Rec.Code)
                {
                }
                //todo field(Description;Rec.Description)
                // {
                // }
                field("Unit Type";Rec."Unit Type")
                {
                }
                field("No. Units";Rec."No. Units")
                {
                    Caption = 'CF';
                }
                field("Programme Option";Rec."Programme Option")
                {
                }
                field(Amount;Rec.Amount)
                {
                }
                field("Project Unit";Rec."Project Unit")
                {
                }
                field("Time Table";Rec."Time Table")
                {
                }
                field("Not Allocated";Rec."Not Allocated")
                {
                }
                field("Student Type";Rec."Student Type")
                {
                }
                field("Common Unit";Rec."Common Unit")
                {
                }
                field("Credit Hours";Rec."Credit Hours")
                {
                    Caption = 'Credit Hours Per Week';
                }
                field("G/L Account";Rec."G/L Account")
                {
                }
                field("Normal Slots";Rec."Normal Slots")
                {
                }
                field("Lab Slots";Rec."Lab Slots")
                {
                }
                field("Semester Filter";Rec."Semester Filter")
                {
                }
                field("Students Registered";Rec."Students Registered")
                {
                }
                field("Total Income";Rec."Total Income")
                {
                }
                field(Remarks;Rec.Remarks)
                {
                }
                field(Department;Rec.Department)
                {
                    Caption = 'Course';
                }
                field(Prerequisite;Rec.Prerequisite)
                {
                }
                field("Programme Code";Rec."Programme Code")
                {
                }
                field("Select Supervisor on Portal";Rec."Select Supervisor on Portal")
                {
                }
                field("First Sem Unit";Rec."First Sem Unit")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Save New Units")
            {
                Caption = 'Save New Units';
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                       UnitsSubj.RESET;
                       //UnitsSubj.SETFILTER(UnitsSubj."New Unit",'%1',TRUE);
                       IF UnitsSubj.FIND('-') THEN BEGIN
                       REPEAT
                       //UnitsSubj."New Unit":=FALSE;
                       UnitsSubj.MODIFY;
                       UNTIL UnitsSubj.NEXT=0;
                       END;
                end;
            }
            group(Unit)
            {
                Caption = 'Unit';
                action("Fees Structure")
                {
                    Caption = 'Fees Structure';
                    RunObject = Page 51523328;
                }
            }
        }
    }

    var
        UnitsSubj: Record "Units/Subjects";
}

