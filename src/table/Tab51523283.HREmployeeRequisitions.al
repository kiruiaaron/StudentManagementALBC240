

table 51523283 "HR Employee Requisitions"
{

    fields
    {
        field(2; "Job ID"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Company jobs"."Job ID";

            trigger OnValidate()
            begin
                HRJobs.RESET;
                IF HRJobs.GET("Job ID") THEN BEGIN
                    "Job Description" := HRJobs."Job Description";
                    "Vacant Positions" := HRJobs."Vacant Posistions";
                    "Job Grade" := HRJobs.Grade;
                    "Global Dimension 2 Code" := HRJobs.Department;
                    "Job Supervisor/Manager" := HRJobs."Position Reporting to";
                END;
            end;
        }
        field(3; "Requisition Date"; Date)
        {

            trigger OnValidate()
            begin
                IF (Rec."Requisition Date" - TODAY) < 0 THEN
                    MESSAGE('Days in the past are not allowed');
            end;
        }
        field(4; Priority; Option)
        {
            OptionCaption = 'High,Medium,Low';
            OptionMembers = High,Medium,Low;
        }
        field(5; Positions; Integer)
        {
        }
        field(6; Approved; Boolean)
        {

            trigger OnValidate()
            begin
                "Date Approved" := TODAY;
            end;
        }
        field(7; "Date Approved"; Date)
        {
        }
        field(8; "Job Description"; Text[200])
        {
            Editable = false;
        }
        field(9; Stage; Code[20])
        {
            FieldClass = FlowFilter;
        }
        field(10; Score; Decimal)
        {
            FieldClass = Normal;
        }
        field(11; "Stage Code"; Code[20])
        {
        }
        field(12; Qualified; Boolean)
        {
            FieldClass = Normal;
        }
        field(13; "Job Supervisor/Manager"; Code[10])
        {
            Editable = false;
            FieldClass = Normal;
        }
        field(14; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(17; "Turn Around Time"; Integer)
        {
            Editable = false;
        }
        field(21; "Grace Period"; Integer)
        {
        }
        field(25; Closed; Boolean)
        {
            Editable = false;
        }
        field(26; "Requisition Type"; Option)
        {
            OptionCaption = ' ,Internal,External,Both';
            OptionMembers = " ",Internal,External,Both;
        }
        field(27; "Closing Date"; Date)
        {
        }
        field(28; Status; Option)
        {
            Editable = true;
            OptionCaption = 'New,Pending Approval,Approved';
            OptionMembers = New,"Pending Approval",Approved;
        }
        field(38; "Required Positions"; Decimal)
        {

            trigger OnValidate()
            begin
                IF "Required Positions" > "Vacant Positions" THEN BEGIN
                    ERROR('Required positions exceed the total  no of Vacant Positions');
                END;

                IF "Required Positions" <= 0 THEN BEGIN
                    ERROR('Required positions cannot be Less Than or Equal to Zero');
                END;
            end;
        }
        field(39; "Vacant Positions"; Decimal)
        {
            Editable = false;
        }
        field(81; "Shortcut Dimension 3 Code"; Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Shortcut Dimension 3 Code';
            DataClassification = ToBeClassified;
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(108; "Memo No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Memo Header"."No." WHERE("Approval Status" = FILTER(Approved),
                                                     "User ID" = FIELD(Requestor),
                                                     "User ID" = FIELD(Requestor));
        }
        field(3949; "Reason for Request(Other)"; Text[100])
        {
        }
        field(3950; "Any Additional Information"; Text[100])
        {
        }
        field(3958; "Job Grade"; Text[100])
        {
            Editable = false;
        }
        field(3964; "Type of Contract Required"; Option)
        {
            OptionCaption = ',Permanent and Pensionable,Contract with Pension,Contract less than 1 Year,Contract without Pension';
            OptionMembers = ,"Permanent and Pensionable","Contract with pension","Contract less than 1 Year","Contract without pension";
        }
        field(3965; "Reason For Request"; Option)
        {
            OptionMembers = "New Vacancy",Replacement,Retirement,Retrenchment,Demise,Other;
        }
        field(3966; Requestor; Code[50])
        {
            Editable = false;
        }
        field(3967; "No. Series"; Code[10])
        {
        }
        field(3968; "Requisition No."; Code[20])
        {
        }
        field(3969; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center BR".Code;
        }
        field(3970; Gender; Option)
        {
            OptionCaption = ' ,Male,Female';
            OptionMembers = " ",Male,Female;
        }
        field(3971; "Job Ref No"; Code[100])
        {
        }
        field(50000; Advertised; Boolean)
        {
        }
        field(50001; "Opening Date"; Date)
        {
        }
        field(50002; "Academic Qualifications"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Academic,Non Academic';
            OptionMembers = Academic,"Non Academic";
        }
        field(50003; "Type Of Contract"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Fulltime,Part Time,Temporary';
            OptionMembers = Fulltime,"Part Time","Temporary",Intership;
        }
        field(50004; "Min Academic Qualifications"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Employee Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Academic,Admin';
            OptionMembers = Academic,Admin;
        }
    }

    keys
    {
        key(Key1; "Requisition No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Requisition No.", "Job Description")
        {
        }
    }

    trigger OnDelete()
    begin

        IF Status <> Status::New THEN
            ERROR('You cannot delete this record if its status is' + ' ' + FORMAT(Status));
    end;

    trigger OnInsert()
    begin
        //GENERATE DOCUMENT NUMBER
        IF "Requisition No." = '' THEN BEGIN
            HRSetup.GET;
            //TODO HRSetup.TESTFIELD(HRSetup."Employee Requisition Nos.");
            //TODO NoSeriesMgt.InitSeries(HRSetup."Employee Requisition Nos.", xRec."No. Series", 0D, "Requisition No.", "No. Series");
        END;
        //POPULATE FIELDS
        Requestor := USERID;
        "Requisition Date" := TODAY;

        MESSAGE('Kindly Attach the Job Description Before Sending for Approval');
    end;

    var
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        HRJobs: Record "Company jobs";
        HREmployeeReq: Record "HR Employee Requisitions";
}

