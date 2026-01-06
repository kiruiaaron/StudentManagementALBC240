

codeunit 51523030 "HR Copy to SAQA Training"
{

    /* trigger OnRun()
    begin
    end;

    var
        SAQATraining: Record "52026";
        Employee: Record "52000";
        OK: Boolean;

    procedure CopyToSAQATrainingES(RecordOfEmpSkillsPlan: Record "52073")
    begin
                      OK:= Employee.GET(RecordOfEmpSkillsPlan."Employee No.");
                      IF OK THEN BEGIN
                      SAQATraining.INIT;
                      SAQATraining."line no" += 10000;
                      SAQATraining."Employee No.":= RecordOfEmpSkillsPlan."Employee No.";
                      SAQATraining."Course Title":= RecordOfEmpSkillsPlan."Course Title";
                      SAQATraining."NQF Course Title":= RecordOfEmpSkillsPlan."NQF Course Title";
                      SAQATraining."Assessment/End Date":= RecordOfEmpSkillsPlan."Date Completed";
                      SAQATraining."NQF Level":= RecordOfEmpSkillsPlan."NQF Level";
                      SAQATraining."Education Credits":= RecordOfEmpSkillsPlan."Education Credits";
                      SAQATraining."Training Credits":= RecordOfEmpSkillsPlan."Training Credits";
                      SAQATraining."Type Of Intervention":= RecordOfEmpSkillsPlan."Type Of Intervention";
                      SAQATraining.Duration:= RecordOfEmpSkillsPlan.Duration;
                      SAQATraining."Duration Units":= RecordOfEmpSkillsPlan."Duration Units";
                      SAQATraining.Cost:= RecordOfEmpSkillsPlan.Cost;
                      SAQATraining."Name Of Provider":= RecordOfEmpSkillsPlan.Institution;
                      SAQATraining.Year:= RecordOfEmpSkillsPlan."Scheduled Year";
                   //  IF OK THEN BEGIN
                      SAQATraining."Employee First Name":= Employee."Known As";
                      SAQATraining."Employee Last Name":= Employee."Last Name";
                      END;
                      SAQATraining.INSERT;
                      MESSAGE('A record has been created in SAQA Trainig History.');
    end;

    procedure CopyToSAQATrainingEQ(RecordOfExistingQualifictions: Record "52058")
    begin
                      OK:= Employee.GET(RecordOfExistingQualifictions."Employee No.");
                      SAQATraining.INIT;
                      SAQATraining."Employee No.":= RecordOfExistingQualifictions."Employee No.";
                      SAQATraining."Course Title":= RecordOfExistingQualifictions."Course Title";
                      SAQATraining."NQF Course Title":= RecordOfExistingQualifictions."NQF Course Title";
                      SAQATraining."NQF Level":= RecordOfExistingQualifictions."NQF Level";
                      SAQATraining."Education Credits":= RecordOfExistingQualifictions."Education Credits";
                      SAQATraining."Training Credits":= RecordOfExistingQualifictions."Training Credits";
                      SAQATraining.Duration:= RecordOfExistingQualifictions."Duration Of Qualification";
                      SAQATraining."Type Of Intervention":= RecordOfExistingQualifictions."Type Of Intervention";
                      SAQATraining."Name Of Provider":= RecordOfExistingQualifictions."Name Of Provider";
                      SAQATraining."Duration Units":= RecordOfExistingQualifictions."Duration Units";
                      SAQATraining."Start Date":= RecordOfExistingQualifictions."Attended From";
                      SAQATraining."Assessment/End Date":= RecordOfExistingQualifictions."Attended To";
                      SAQATraining.Year:= DATE2DMY(RecordOfExistingQualifictions."Attended To",3);
                      SAQATraining."External/In House":=0;
                      IF OK THEN BEGIN
                      SAQATraining."Employee First Name":= Employee."Known As";
                      SAQATraining."Employee Last Name":= Employee."Last Name";
                      END;
                      SAQATraining.INSERT;
                      MESSAGE('A record has been created in SAQA Trainig History.');
    end;

    procedure CopyToSAQATrainingIT(RecordOfInformalTraining: Record "52067")
    begin
                      OK:= Employee.GET(RecordOfInformalTraining."Employee No.");
                      SAQATraining.INIT;
                      SAQATraining."Employee No.":= RecordOfInformalTraining."Employee No.";
                      SAQATraining."Course Title":= RecordOfInformalTraining."Course Title";
                      SAQATraining."NQF Course Title":= RecordOfInformalTraining.Post;
                      SAQATraining."Assessment/End Date":= RecordOfInformalTraining."Cost Incurred By Employee";
                      SAQATraining."Type Of Intervention":= RecordOfInformalTraining."Need Source";
                      SAQATraining."NQF Level":= RecordOfInformalTraining."Date of re-assessment";
                      SAQATraining."Education Credits":= RecordOfInformalTraining.Approved;
                      SAQATraining."Training Credits":= RecordOfInformalTraining."Training Credits";
                      SAQATraining.Duration:= RecordOfInformalTraining."Training Credits";
                      SAQATraining."Duration Units":= RecordOfInformalTraining."Certificate Number";
                      SAQATraining.Cost:= RecordOfInformalTraining.Results;
                      SAQATraining."Name Of Provider":= RecordOfInformalTraining.Posted;
                      SAQATraining.Year:= DATE2DMY(RecordOfInformalTraining."Cost Incurred By Employee",3);
                      SAQATraining."Assessment/End Date":= RecordOfInformalTraining."Cost Incurred By Employee";
                      IF OK THEN BEGIN
                      SAQATraining."Employee First Name":= Employee."Known As";
                      SAQATraining."Employee Last Name":= Employee."Last Name";
                      END;
                      SAQATraining.INSERT;
                      MESSAGE('A record has been created in SAQA Trainig History.');
    end;

    procedure CopyAppraisalToES(AppraisalRec: Record "52088")
    var
        EmployeeSkillsPlan: Record "52072";
        EmployeeSkillsPlanLines: Record "52073";
        DevelopCodesTable: Record "52096";
        DevelopmentPlansCopy: Codeunit "52006";
        Employee: Record "52000";
        OK: Boolean;
        Found: Boolean;
        year: Integer;
    begin
                 OK:= Employee.GET(AppraisalRec."Employee No.");
                 year := DATE2DMY(AppraisalRec."Appraisal Date",3);
                 Found := EmployeeSkillsPlan.GET(AppraisalRec."Employee No.",year,AppraisalRec."Development Plan");

                 IF NOT Found THEN BEGIN
                 EmployeeSkillsPlan.INIT;
                 EmployeeSkillsPlan."Employee No.":= AppraisalRec."Employee No.";
                      IF OK THEN BEGIN
                      EmployeeSkillsPlan."Employee First Name":= Employee."Known As";
                      EmployeeSkillsPlan."Employee Last Name":= Employee."Last Name";
                      END;
                 EmployeeSkillsPlan."Development Plan":= AppraisalRec."Development Plan";
                 EmployeeSkillsPlan."Appraisal Year":= year;
                 EmployeeSkillsPlan.INSERT;
                 END;

                 DevelopmentPlansCopy.GetDevPlan(AppraisalRec."Development Plan",AppraisalRec."Employee No.",year);
                 EmployeeSkillsPlan.SETRANGE("Employee No.",AppraisalRec."Employee No.");
                 MESSAGE('A record has been created in Employee Skills Plan.');
    end;

    procedure "CopyAppraisalToESExt."(AppraisalRecTE: Record "52103")
    var
        EmployeeSkillsPlan: Record "52072";
        EmployeeSkillsPlanLines: Record "52105";
        ExtDevelopCodes: Record "52104";
        Employee: Record "52000";
        OK: Boolean;
        Found: Boolean;
        year: Integer;
    begin

                 Found := FALSE;
                 OK:= Employee.GET(AppraisalRecTE."Employee No.");
                 year := DATE2DMY(AppraisalRecTE."Appraisal Date",3);
                 EmployeeSkillsPlan.FIND('-');
                 REPEAT
                 IF (EmployeeSkillsPlan."Employee No." = AppraisalRecTE."Employee No.") THEN BEGIN
                  IF (EmployeeSkillsPlan."Appraisal Year" = year) THEN BEGIN
                   Found := TRUE;
                  END;
                 END;
                 UNTIL EmployeeSkillsPlan.NEXT = 0;

                 IF NOT Found THEN BEGIN
                 EmployeeSkillsPlan.INIT;
                 EmployeeSkillsPlan."Employee No.":= AppraisalRecTE."Employee No.";
                      IF OK THEN BEGIN
                      EmployeeSkillsPlan."Employee First Name":= Employee."Known As";
                      EmployeeSkillsPlan."Employee Last Name":= Employee."Last Name";
                      END;

                 EmployeeSkillsPlan."Appraisal Year":= year;
                 EmployeeSkillsPlan."Development Plan":= '';
                 EmployeeSkillsPlan.INSERT;
                 END;

                 EmployeeSkillsPlanLines.INIT;
                 EmployeeSkillsPlanLines."Employee No.":= AppraisalRecTE."Employee No.";
                 EmployeeSkillsPlanLines."Ext. Development Plan Code":= AppraisalRecTE."External Development Plan";
                 EmployeeSkillsPlanLines."Scheduled Year":= year;
                 EmployeeSkillsPlanLines.INSERT;
                 MESSAGE('A record has been created in Employee Skills Plan.');
    end;

    procedure "CopyToSAQATrainingESExt."(RecordOfEmpSkillsPlan: Record "52105")
    begin
                      OK:= Employee.GET(RecordOfEmpSkillsPlan."Employee No.");
                      SAQATraining.INIT;
                      SAQATraining."Employee No.":= RecordOfEmpSkillsPlan."Employee No.";
                      SAQATraining."Course Title":= RecordOfEmpSkillsPlan."Course Title";
                      SAQATraining."NQF Course Title":= RecordOfEmpSkillsPlan."NQF Course Title";
                      SAQATraining."Assessment/End Date":= RecordOfEmpSkillsPlan."Date Completed";
                      SAQATraining."NQF Level":= RecordOfEmpSkillsPlan."NQF Level";
                      SAQATraining."Education Credits":= RecordOfEmpSkillsPlan."Education Credits";
                      SAQATraining."Training Credits":= RecordOfEmpSkillsPlan."Training Credits";
                      SAQATraining."Type Of Intervention":= RecordOfEmpSkillsPlan."Type Of Intervention";
                      SAQATraining.Duration:= RecordOfEmpSkillsPlan.Duration;
                      SAQATraining."Duration Units":= RecordOfEmpSkillsPlan."Duration Units";
                      SAQATraining.Cost:= RecordOfEmpSkillsPlan.Cost;
                      SAQATraining."Name Of Provider":= RecordOfEmpSkillsPlan.Institution;
                      SAQATraining.Year:= RecordOfEmpSkillsPlan."Scheduled Year";
                      IF OK THEN BEGIN
                      SAQATraining."Employee First Name":= Employee."Known As";
                      SAQATraining."Employee Last Name":= Employee."Last Name";
                      END;
                      SAQATraining.INSERT;
                      MESSAGE('A record has been created in SAQA Trainig History.');
    end; *///TODO
}

