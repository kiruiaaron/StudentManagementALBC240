

table 51523153 "R. Shortlisting Criteria"
{

    fields
    {
        field(1; "Code"; Code[20])
        {
            NotBlank = true;
        }
        field(2; Description; Text[200])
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
        field(10; "Re-Assessment Date"; Date)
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
        field(16; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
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

    var
        Employee: Record "HR Employee";
        OK: Boolean;
}

