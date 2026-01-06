

table 51523223 "Applicants Qualification"
{

    fields
    {
        field(1; "Applicant No."; Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = true;
            TableRelation = Applicants."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Qualification Code"; Code[20])
        {
            Caption = 'Qualification Code';
            NotBlank = true;
            //todo TableRelation = Qualification.Code WHERE("Qualification Type" = FIELD("Qualification Type"));

            trigger OnValidate()
            begin
                Qualifications.RESET;
                Qualifications.SETRANGE(Qualifications.Code, "Qualification Code");
                IF Qualifications.FIND('-') THEN
                    Qualification := Qualifications.Description;
                Scores(Rec);
            end;
        }
        field(4; "From Date"; Date)
        {
            Caption = 'From Date';
        }
        field(5; "To Date"; Date)
        {
            Caption = 'To Date';
        }
        field(6; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = ' ,Internal,External,Previous Position';
            OptionMembers = " ",Internal,External,"Previous Position";
        }
        field(7; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(8; "Institution/Company"; Text[30])
        {
            Caption = 'Institution/Company';
        }
        field(9; Cost; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Cost';
        }
        field(10; "Course Grade"; Text[30])
        {
            Caption = 'Course Grade';
        }
        field(11; "Employee Status"; Option)
        {
            Caption = 'Employee Status';
            Editable = false;
            OptionCaption = 'Active,Inactive,Terminated';
            OptionMembers = Active,Inactive,Terminated;
        }
        field(12; Comment; Boolean)
        {
            Caption = 'Comment';
            Editable = false;
        }
        field(13; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(50000; "Qualification Type"; Option)
        {
            NotBlank = false;
            OptionMembers = " ",Academic,Professional,Technical,Experience,"Personal Attributes";
        }
        field(50001; Qualification; Text[200])
        {
            NotBlank = true;
        }
        field(50003; "Score ID"; Decimal)
        {
            TableRelation = "Score Setup"."Score ID";
        }
    }

    keys
    {
        key(Key1; "Applicant No.", "Qualification Type", "Qualification Code", "Line No.")
        {
            SumIndexFields = "Score ID";
        }
        key(Key2; "Qualification Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Qualifications: Record 5202;
        Applicant: Record Applicants;
        Position: Code[20];
        JobReq: Record 51523198;
       //todo RecruitmentNeeds: Record "Recruitment Needs";

    procedure Scores(var Rec: Record 51523223): Boolean
    begin

        Applicant.GET(Rec."Applicant No.");
        //todo RecruitmentNeeds.RESET;
        //todo RecruitmentNeeds.SETRANGE("Need Code", Applicant."Need Code");
        //todo IF RecruitmentNeeds.FINDFIRST THEN BEGIN
        // todo    IF JobReq.GET(RecruitmentNeeds."Job ID") THEN BEGIN
        //todo         Rec."Score ID" := JobReq."Score ID";
        //todo         EXIT(TRUE);
        //     END
        //     ELSE
        //         EXIT(FALSE);
        // END;
    end;
}

