
table 51523213 "Training Assessment Needs"
{

    fields
    {
        field(1; "Code"; Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                IF Code <> xRec.Code THEN BEGIN
                    HumanResSetup.GET;
                    //TODONoSeriesMgt.TestManual(HumanResSetup."Training Assessment Nos.");
                    "No. Series" := '';
                END;
            end;
        }
        field(2; Description; Text[250])
        {
        }
        field(3; "Start Date"; Date)
        {
        }
        field(4; "End Date"; Date)
        {
        }
        field(5; "Duration Units"; Option)
        {
            OptionMembers = Hours,Days,Weeks,Months,Years;
        }
        field(6; Duration; Decimal)
        {
        }
        field(7; "Cost Of Training"; Decimal)
        {

            trigger OnValidate()
            begin
                IF Posted THEN BEGIN
                    IF Duration <> xRec.Duration THEN BEGIN
                        MESSAGE('%1', 'You cannot change the costs after posting');
                        Duration := xRec.Duration;
                    END
                END
            end;
        }
        field(8; Location; Text[100])
        {
        }
        field(9; Qualification; Code[30])
        {
            NotBlank = true;
            TableRelation = Qualification.Code;
        }
        field(10; "Document Date"; Date)
        {
        }
        field(11; Source; Code[50])
        {
            NotBlank = true;
        }
        field(12; "Need Source"; Option)
        {
            OptionCaption = 'Appraisal,Succesion,Training,Employee,Employee Skill Plan';
            OptionMembers = Appraisal,Succesion,Training,Employee,"Employee Skill Plan";
        }
        field(13; Provider; Code[20])
        {
            TableRelation = Vendor."No.";
        }
        field(14; Post; Boolean)
        {
        }
        field(15; Posted; Boolean)
        {
            Editable = true;
        }
        field(16; "Campus Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(17; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(18; "Employee No."; Code[30])
        {
        }
        field(19; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
        }
        field(20; "Employee Name"; Text[30])
        {
        }
        field(21; "Department Name"; Text[30])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(22; "Workstation Name"; Text[30])
        {
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        IF Code = '' THEN BEGIN
            HumanResSetup.GET;
            //TODOHumanResSetup.TESTFIELD(HumanResSetup."Training Assessment Nos.");
            //NoSeriesMgt.InitSeries(HumanResSetup."Training Assessment Nos.", xRec."No. Series", 0D, Code, "No. Series");
        END;

        "Document Date" := TODAY;

        UserSetup.RESET;
        UserSetup.SETRANGE(UserSetup."User ID", USERID);
        IF UserSetup.FIND('-') THEN BEGIN
            //TODO"Employee No." := UserSetup."Employee ID";
            Employee.RESET;
            // IF Employee.GET(UserSetup."Employee ID") THEN BEGIN
            //     "Employee Name" := Employee."First Name" + Employee."Middle Name" + Employee."Last Name";
            //     "Campus Code" := Employee."Global Dimension 1 Code";
            //     DimensionValue.RESET;
            //     IF DimensionValue.GET('CAMPUS', "Campus Code") THEN
            //         "Workstation Name" := DimensionValue.Name;

            //     "Department Code" := Employee."Global Dimension 2 Code";
            //     DimensionValue.RESET;
            //     IF DimensionValue.GET('DEPARTMENT', "Department Code") THEN
            //         "Department Name" := DimensionValue.Name;


            //     //TrainAssess.INIT;

            // END;
        END;
    end;

    var
        Employee: Record Employee;
        OK: Boolean;
        AppraisalLines: Record "Appraisal Line";
        TrainingNeed: Text[250];
        DevelopmentNeed: Record "Appraisal Development Needs";
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        DimensionValue: Record "Dimension Value";
        AccPeriod: Record 50;
        FiscalStart: Date;
        UserSetup: Record "User Setup";
        TrainNeed: Record "Training Needs";
        TrainAssess: Record "Training Ass Evaluation";
}

