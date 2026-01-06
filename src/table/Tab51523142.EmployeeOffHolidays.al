

table 51523142 "Employee Off/Holidays"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
        }
        field(3; Date; Date)
        {
            //todo TableRelation = Table52201.Field1;
            //todo ValidateTableRelation = false;
        }
        field(4; Approved; Boolean)
        {

            trigger OnValidate()
            begin

                "Leave Types".RESET;
                "Leave Types".SETRANGE("Leave Types"."Off/Holidays Days Leave", TRUE);
                IF "Leave Types".FIND('-') THEN;
                "Employee Leave".RESET;
                "Employee Leave".SETRANGE("Employee Leave"."Employee No", "Employee No");
                "Employee Leave".SETRANGE("Employee Leave"."Leave Code", "Leave Types".Code);
                IF "Employee Leave".FIND('-') THEN;
                IF Approved = TRUE THEN BEGIN
                    ;
                    "Employee Leave".Balance := "Employee Leave".Balance + 1;
                    "Employee Leave".MODIFY;
                END
                ELSE BEGIN
                    "Employee Leave".Balance := "Employee Leave".Balance - 1;
                    "Employee Leave".MODIFY;
                END;
            end;
        }
    }

    keys
    {
        key(Key1; "Employee No", Date)
        {
        }
    }

    fieldgroups
    {
    }

    var
        Holidays: Record 51523139;
        "Employee Leave": Record "Employee Leaves";
        "Leave Types": Record "Leave Types";
}

