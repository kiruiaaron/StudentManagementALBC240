

table 51523269 "HR Company or Other Training"
{

    fields
    {
        field(1; "Employee No."; Code[10])
        {
            NotBlank = true;
            TableRelation = "HR Employee"."No.";
        }
        field(2; "Course Title"; Code[20])
        {
            NotBlank = true;
            TableRelation = "R. Shortlisting Criteria".Code;

            trigger OnValidate()
            begin
                IF TrainingNeeds.GET("Course Title") THEN
                    Description := TrainingNeeds.Description;
            end;
        }
        field(3; "Cost Incurred By Employee"; Decimal)
        {

            trigger OnValidate()
            begin
                IF Posted THEN BEGIN
                    IF Results <> xRec.Results THEN BEGIN
                        MESSAGE('%1', 'You cannot change the costs after posting');
                        Results := xRec.Results;
                    END
                END
            end;
        }
        field(4; "Educaion Credits"; Decimal)
        {
        }
        field(5; "Training Credits"; Decimal)
        {
        }
        field(6; "Certificate Number"; Code[20])
        {
        }
        field(7; Results; Text[15])
        {
        }
        field(8; Competency; Option)
        {
            OptionMembers = " ",Competent,"Not yet competent";

            trigger OnValidate()
            begin
                IF Competency <> xRec.Competency THEN BEGIN
                    IF Competency = Competency::Competent THEN BEGIN
                        IF TrainingNeeds.GET("Course Title") THEN BEGIN
                            IF Qualifications.GET(TrainingNeeds.Qualification) THEN BEGIN
                                EmpQualifications.INIT;
                                EmpQualifications."Employee No." := "Employee No.";
                                //todo EmpQualifications."Qualification Type" := Qualifications."Qualification Type";
                                EmpQualifications."Qualification Code" := Qualifications.Code;
                                EmpQualifications.VALIDATE(EmpQualifications."Qualification Code");
                                EmpQualifications."From Date" := TrainingNeeds."Start Date";
                                EmpQualifications."To Date" := TrainingNeeds."End Date";
                                EmpQualifications.Type := EmpQualifications.Type::Internal;
                                EmpQualifications."Institution/Company" := TrainingNeeds.Provider;
                                EmpQualifications.INSERT;

                            END;
                        END;
                    END;
                END;

                IF Competency <> xRec.Competency THEN BEGIN
                    IF Competency <> Competency::Competent THEN BEGIN
                        IF xRec.Competency = Competency::Competent THEN BEGIN
                            IF TrainingNeeds.GET("Course Title") THEN BEGIN
                                IF EmpQualifications.GET("Employee No.", TrainingNeeds.Qualification) THEN
                                    EmpQualifications.DELETE;
                            END;

                        END;
                    END;
                END;
            end;
        }
        field(9; "Date of re-assessment"; Date)
        {
        }
        field(10; Post; Boolean)
        {
        }
        field(11; Posted; Boolean)
        {
            Editable = true;
        }
        field(12; Description; Text[250])
        {
        }
        field(13; "Need Source"; Option)
        {
            OptionCaption = 'Appraisal,Succesion,Training,Employee,Employee Skill Plan';
            OptionMembers = Appraisal,Succesion,Training,Employee,"Employee Skill Plan";
        }
        field(14; Approved; Boolean)
        {
        }
        field(27; Year; Integer)
        {
        }
        field(28; "Training Evaluation"; Text[250])
        {
        }
    }

    keys
    {
        key(Key1; "Employee No.", "Course Title", "Need Source")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Employee: Record "HR Employee";
        OK: Boolean;
        TrainingNeeds: Record "R. Shortlisting Criteria";
        Qualifications: Record 5202;
        EmpQualifications: Record "Employee Qualification";
}

