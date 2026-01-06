

table 51523219 "Training Evaluation"
{

    fields
    {
        field(1; "No."; Code[20])
        {
            Editable = false;
        }
        field(2; "Evaluation  Date"; Date)
        {
        }
        field(3; "Employee No"; Code[10])
        {
            TableRelation = Employee;
        }
        field(4; "Employee Name"; Text[50])
        {
        }
        field(5; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
        }
        field(6; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(7; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Released,Pending Prepayment';
            OptionMembers = Open,"Pending Approval",Released,"Pending Prepayment";
        }
        field(8; Designation; Text[100])
        {
        }
        field(9; Period; DateFormula)
        {
        }
        field(10; "No. Of Days"; Decimal)
        {
        }
        field(11; "Training Insitution"; Text[50])
        {
        }
        field(12; Venue; Text[30])
        {

            trigger OnValidate()
            begin
                CALCFIELDS(Budget, Actual, Commitment);
                "Available Funds" := Budget - Actual - Commitment;
            end;
        }
        field(13; "Tuition Fee"; Decimal)
        {

            trigger OnValidate()
            begin
                "Total Cost" := "Tuition Fee" + "Per Diem" + "Air Ticket";
            end;
        }
        field(14; "Per Diem"; Decimal)
        {

            trigger OnValidate()
            begin
                "Total Cost" := "Tuition Fee" + "Per Diem" + "Air Ticket";
            end;
        }
        field(15; "Air Ticket"; Decimal)
        {

            trigger OnValidate()
            begin
                "Total Cost" := "Tuition Fee" + "Per Diem" + "Air Ticket";
            end;
        }
        field(16; "Total Cost"; Decimal)
        {
        }
        field(17; "Course Title"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Training Needs".Code;

            trigger OnValidate()
            begin
                IF TrainingNeeds.GET("Course Title") THEN;
                 //todo   Description := TrainingNeeds.Description;
            end;
        }
        field(18; Description; Text[150])
        {
        }
        field(19; "Planned Start Date"; Date)
        {

            trigger OnValidate()
            begin
                CALCFIELDS(Budget, Actual, Commitment);
                "Available Funds" := Budget - Actual - Commitment;
            end;
        }
        field(20; "Planned End Date"; Date)
        {

            trigger OnValidate()
            begin
                CALCFIELDS(Budget, Actual, Commitment);
                "Available Funds" := Budget - Actual - Commitment;
            end;
        }
        field(21; "Country Code"; Code[10])
        {
            TableRelation = "Country/Region";
        }
        field(22; "CBK Website Address"; Text[250])
        {
        }
        field(23; "Exchange Rate"; Decimal)
        {
            DecimalPlaces = 4 : 4;

            trigger OnValidate()
            begin
                "Total Cost (LCY)" := "Exchange Rate" * "Total Cost";
                CALCFIELDS(Budget, Actual, Commitment);
                "Available Funds" := Budget - Actual - Commitment;
            end;
        }
        field(24; "Total Cost (LCY)"; Decimal)
        {
        }
        field(25; Currency; Code[10])
        {
        }
        field(26; Budget; Decimal)
        {
            CalcFormula = Sum("G/L Budget Entry".Amount WHERE("Budget Name" = FIELD("Budget Name"),
                                                               "G/L Account No." = FIELD("GL Account"),
                                                               "Global Dimension 2 Code" = FIELD("Department Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; Actual; Decimal)
        {
            CalcFormula = Sum("G/L Entry".Amount WHERE("G/L Account No." = FIELD("GL Account"),
                                                        "Global Dimension 2 Code" = FIELD("Department Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; Commitment; Decimal)
        {
            Editable = false;
            FieldClass = FlowField;
        }
        field(29; "GL Account"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(30; "Budget Name"; Code[10])
        {
            Caption = 'Fiscal Year';
            TableRelation = "G/L Budget Name";
        }
        field(31; "Available Funds"; Decimal)
        {
        }
        field(32; "Request No"; Code[20])
        {
            TableRelation = "HR Training Applications"."Application No" WHERE(Status = CONST(Approved));

            trigger OnValidate()
            begin
                IF TrainingReq.GET("Request No") THEN BEGIN
                    "Employee No" := TrainingReq."Employee No.";
                    "Employee Name" := TrainingReq."Employee Name";
                    "Department Code" := TrainingReq.Department;
                    //Designation:=TrainingReq.Designation;
                    "Training Insitution" := TrainingReq."Training Institution";
                    Venue := FORMAT(TrainingReq.Location);
                    Description := TrainingReq.Description;
                    "Planned Start Date" := TrainingReq."From Date";
                    "Planned End Date" := TrainingReq."To Date";
                    "No. Of Days" := TrainingReq.Duration;

                    TrainingEvalTemplate.RESET;
                    //TrainingEvalTemplate.SETRANGE(TrainingEvalTemplate."AIT/Evaluation",TrainingEvalTemplate."AIT/Evaluation"::"2");
                    IF TrainingEvalTemplate.FIND('-') THEN
                        REPEAT
                            TrainingEvalLines.INIT;
                            TrainingEvalLines."Evaluation No" := "No.";
                            TrainingEvalLines."Line No" := TrainingEvalTemplate."Line No";
                            TrainingEvalLines.Question := TrainingEvalTemplate.Question;
                            TrainingEvalLines.Bold := TrainingEvalTemplate.Bold;
                            TrainingEvalLines."Answer Type" := TrainingEvalTemplate."Answer Type";
                            IF NOT TrainingEvalLines.GET("No.", TrainingEvalLines."Line No") THEN
                                TrainingEvalLines.INSERT


                        UNTIL TrainingEvalTemplate.NEXT = 0;


                END;
            end;
        }
        field(33; "User ID"; Code[80])
        {
        }
        field(34; "Qualification Type"; Option)
        {
            OptionMembers = " ",Academic,Professional,Technical,Experience,"Personal Attributes";
        }
        field(35; "Qualification Code"; Code[10])
        {
            //todo TableRelation = Qualification.Code WHERE("Qualification Type" = FIELD("Qualification Type"));
        }
        field(36; "Workstation Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(37; "Total Score %"; Decimal)
        {
            CalcFormula = Sum("Training Evaluation Lines"."Effectivness Rating" WHERE("Evaluation No" = FIELD("No.")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "Employee Name")
        {
        }
    }

    trigger OnInsert()
    begin

        IF "No." = '' THEN BEGIN
            HumanResSetup.GET;
            //todo  HumanResSetup.TESTFIELD(HumanResSetup."Training Evaluation Nos");
            //todo NoSeriesMgt.InitSeries(HumanResSetup."Training Evaluation Nos", xRec."No. Series", 0D, "No.", "No. Series");
            //"GL Account":=HumanResSetup."Account No (Training)";
        END;
        "Evaluation  Date" := TODAY;
        "User ID" := USERID;
        IF UserSetup.GET(USERID) THEN BEGIN
            //todo"Employee No" := UserSetup."Employee ID";
            /* IF empl.GET(UserSetup."Employee ID") THEN
                "Employee Name" := empl."First Name" + ' ' + empl."Middle Name" + ' ' + empl."Last Name";
            "Department Code" := empl."Department Code";
            Designation := empl."Job Title"; *///todo
        END;
    end;

    var
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        empl: Record "HR Employee";
        TrainingNeeds: Record "Training Needs";
        CountryRec: Record 9;
        CompanyInfo: Record 79;
        PurchSetup: Record "Purchases & Payables Setup";
        TrainingReq: Record "HR Training Applications";
        TrainingEvalTemplate: Record "Training Evaluation Template";
        TrainingEvalLines: Record "Training Evaluation Lines";
}

