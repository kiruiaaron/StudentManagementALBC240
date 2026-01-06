

codeunit 51523028 "HR Employee Development Plans"
{

    /* trigger OnRun()
    begin
    end;

    var
        DevelopmentPlanTable: Record "52071";
        Found: Boolean;
        OK: Boolean;
        EmployeeSkillsPlan: Record "52073";

    procedure GetDevPlan(DevPlanCode: Code[10];EmpNo: Code[20];Year: Integer)
    begin

                  DevelopmentPlanTable.SETRANGE("Development Plan Code",DevPlanCode);
                  OK :=DevelopmentPlanTable.FIND('-');
                  IF OK THEN BEGIN
                    REPEAT
                         EmployeeSkillsPlan.INIT;
                         EmployeeSkillsPlan."Employee No.":= EmpNo;
                         EmployeeSkillsPlan."Development Plan Code":= DevPlanCode;
                         EmployeeSkillsPlan."Primary Skills Category":= DevelopmentPlanTable."Primary Skills Category";
                         EmployeeSkillsPlan."Accreditation Status":= DevelopmentPlanTable."Accreditation Status";
                         EmployeeSkillsPlan."Type Of Intervention":= DevelopmentPlanTable."Type Of Intervention";
                         EmployeeSkillsPlan."Objective Of Intervention":= DevelopmentPlanTable."Objective Of Intervention";
                         EmployeeSkillsPlan.Institution:= DevelopmentPlanTable.Institution;
                         EmployeeSkillsPlan."Scheduled Year":= Year;
                         EmployeeSkillsPlan."NQF Course Title":= DevelopmentPlanTable."NQF Course Title";
                         EmployeeSkillsPlan."NQF Level":= DevelopmentPlanTable."NQF Level";
                         EmployeeSkillsPlan."Education Credits":= DevelopmentPlanTable."Education Credits";
                         EmployeeSkillsPlan."Training Credits":= DevelopmentPlanTable."Training Credits";
                         EmployeeSkillsPlan.Duration:= DevelopmentPlanTable.Duration;
                         EmployeeSkillsPlan."Duration Units":= DevelopmentPlanTable.Units;
                         EmployeeSkillsPlan.Cost:= DevelopmentPlanTable.Cost;
                         EmployeeSkillsPlan.INSERT;
                     UNTIL DevelopmentPlanTable.NEXT = 0;
                    END;
                   DevelopmentPlanTable.SETRANGE("Development Plan Code");
    end; *///TODO
}

