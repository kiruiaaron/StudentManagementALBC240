

table 51523285 "HR Training Participants"
{

    fields
    {
        field(1; "Training Code"; Code[30])
        {

            trigger OnValidate()
            begin
                /*IF Training."Training category"<> Training."Training category"::Group THEN
                ERROR(mcontent);
                */

            end;
        }
        field(2; "Employee No."; Code[30])
        {
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                IF Hr.GET("Employee No.") THEN
                    "Employee Name" := Hr."First Name" + ' ' + Hr."Middle Name" + ' ' + Hr."Last Name";
            end;
        }
        field(3; "Employee Name"; Text[60])
        {
        }
        field(4; Objectives; Text[100])
        {
        }
    }

    keys
    {
        key(Key1; "Training Code", "Employee No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Hr: Record "HR Employee";
        Training: Record "HR Training Applications";
}

