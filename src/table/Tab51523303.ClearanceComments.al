

table 51523303 "Clearance Comments"
{

    fields
    {
        field(1; "Student No."; Code[20])
        {
            TableRelation = Customer."No." WHERE("Customer Type" = CONST(Student));
        }
        field(2; Programme; Code[20])
        {
            NotBlank = false;
        }
        field(3; "Line No."; Integer)
        {
        }
        field(4; Comment; Text[150])
        {
        }
        field(5; Date; Date)
        {
        }
        field(6; "Clearance Code"; Code[20])
        {
        }
    }

    keys
    {
        key(Key1; "Student No.", Programme, "Clearance Code", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    procedure SetUpNewLine()
    var
        ClearCommentLine: Record 51523303;
    begin
        ClearCommentLine.SETRANGE("Student No.", "Student No.");
        ClearCommentLine.SETRANGE(Programme, Programme);
        ClearCommentLine.SETRANGE(Date, WORKDATE);
        IF NOT ClearCommentLine.FINDFIRST THEN
            Date := WORKDATE;
    end;
}

