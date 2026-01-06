

table 51523308 "Exam Exemption Remarks"
{

    fields
    {
        field(1; "Student No."; Code[20])
        {
            TableRelation = Customer."No." WHERE("Customer Type" = CONST(Student));
        }
        field(2; Semester; Code[20])
        {
            TableRelation = "Course Registration".Semester WHERE("Student No." = FIELD("Student No."));

            trigger OnValidate()
            begin
                CourseReg.RESET;
                CourseReg.SETRANGE("Student No.", "Student No.");
                CourseReg.SETRANGE(Semester, Semester);
                IF CourseReg.FINDFIRST THEN
                    Programme := CourseReg.Programme;
            end;
        }
        field(3; Programme; Code[20])
        {
            NotBlank = false;
            TableRelation = Programme;
        }
        field(4; "Line No."; Integer)
        {
        }
        field(6; "Exemption Comment"; Text[150])
        {

            trigger OnValidate()
            begin
                Active := TRUE;
            end;
        }
        field(7; Date; Date)
        {
        }
        field(8; "User ID"; Code[30])
        {
            Editable = false;
        }
        field(9; Active; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Expirty Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Student No.", Date, "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "User ID" := USERID;
    end;

    var
        Sem: Record Semester;
        CourseReg: Record "Course Registration";

    procedure SetUpNewLine()
    var
        ExamExempCommentLine: Record "Exam Exemption Remarks";
    begin
        ExamExempCommentLine.SETRANGE("Student No.", "Student No.");
        //ExamExempCommentLine.SETRANGE(Semester,Semester);
        //ExamExempCommentLine.SETRANGE(Programme,Programme);
        ExamExempCommentLine.SETRANGE(Date, WORKDATE);
        IF NOT ExamExempCommentLine.FINDFIRST THEN BEGIN
            Date := WORKDATE;
            "User ID" := "User ID";

            CourseReg.RESET;
            CourseReg.SETRANGE("Student No.", "Student No.");
            CourseReg.SETRANGE(Semester, Semester);
            IF CourseReg.FINDFIRST THEN
                Programme := CourseReg.Programme;
        END;
    end;
}

