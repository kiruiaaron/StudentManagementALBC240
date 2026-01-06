

table 51523210 "Course Registration Remarks"
{

    fields
    {
        field(1; "Student No."; Code[20])
        {
            TableRelation = Customer."No." WHERE("Customer Type" = CONST(Student));
        }
        field(2; Semester; Code[20])
        {
        }
        field(3; Programme; Code[20])
        {
            NotBlank = false;
        }
        field(4; "Register for"; Option)
        {
            NotBlank = false;
            OptionCaption = 'Stage,Unit/Subject,Supplementary';
            OptionMembers = Stage,"Unit/Subject",Supplementary;
        }
        field(5; Stage; Code[20])
        {
            NotBlank = false;
        }
        field(6; "Line No."; Integer)
        {
        }
        field(7; Comment; Text[150])
        {
        }
        field(8; Date; Date)
        {
        }
        field(10; "Reg. Transacton ID"; Code[20])
        {
        }
        field(11; "Code"; Code[10])
        {
            Caption = 'Code';
        }
    }

    keys
    {
        key(Key1; "Reg. Transacton ID", "Student No.", Programme, Semester, Stage, "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    procedure SetUpNewLine()
    var
        CRegCommentLine: Record "Course Registration Remarks";
    begin
        CRegCommentLine.SETRANGE("Student No.", "Student No.");
        CRegCommentLine.SETRANGE(Semester, Semester);
        CRegCommentLine.SETRANGE(Programme, Programme);
        CRegCommentLine.SETRANGE(Stage, Stage);
        CRegCommentLine.SETRANGE("Reg. Transacton ID", "Reg. Transacton ID");
        CRegCommentLine.SETRANGE(Date, WORKDATE);
        IF NOT CRegCommentLine.FINDFIRST THEN
            Date := WORKDATE;
    end;
}

