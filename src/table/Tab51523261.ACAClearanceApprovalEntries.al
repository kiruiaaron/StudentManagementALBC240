

table 51523261 "ACA-Clearance Approval Entries"
{

    fields
    {
        field(1; "Clearance Level Code"; Code[50])
        {
            TableRelation = "ACA-Clearance Level Codes"."Clearance Level Code";
        }
        field(2; Department; Code[30])
        {
            //todo TableRelation = "Dimension Value".Code WHERE("Dimension Code" = FILTER(= DEPARTMENT));
        }
        field(3; "Initiated By"; Code[30])
        {
        }
        field(4; "Initiated Date"; Date)
        {
        }
        field(5; "Initiated Time"; Time)
        {
        }
        field(6; "Last Date Modified"; Date)
        {
        }
        field(7; "Last Time Modified"; Time)
        {
        }
        field(8; "Student Intake"; Code[20])
        {
        }
        field(9; "Clear By ID"; Code[30])
        {
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                IF UserSetup.GET("Clear By ID") THEN;
                /* IF Emp.GET(UserSetup."Employee ID") THEN
                    "Clearer Name" := Emp."First Name" + ' ' + Emp."Last Name"; *///todo
            end;
        }
        field(10; Cleared; Boolean)
        {
        }
        field(11; "Priority Level"; Option)
        {
            OptionCaption = 'Normal,1st Level,Final level';
            OptionMembers = Normal,"1st Level","Final level";
        }
        field(12; "Student ID"; Code[30])
        {
            TableRelation = Customer."No." WHERE("Customer Type" = FILTER(Student));
        }
        field(13; "Academic Year"; Code[20])
        {
            TableRelation = "Academic Year".Code;
        }
        field(14; Semester; Code[20])
        {
            TableRelation = Semester.Code;
        }
        field(15; Status; Option)
        {
            OptionCaption = 'Created,Open,Cleared,Rejected,Cancelled';
            OptionMembers = Created,Open,Cleared,Rejected,Cancelled;
        }
        field(16; "Student Name"; Text[100])
        {
            CalcFormula = Lookup(Customer.Name WHERE("No." = FIELD("Student ID")));
            FieldClass = FlowField;
        }
        field(17; "Dept Status"; Option)
        {
            OptionCaption = 'Library,StdAffairs,Faculty,Exams,StdFinance,FinancialAcc';
            OptionMembers = Library,StdAffairs,Faculty,Exams,StdFinance,FinancialAcc;
        }
        field(18; "Finance UserId"; Code[50])
        {
        }
        field(19; "Library UserId"; Code[50])
        {
        }
        field(20; "Faculty UserId"; Code[50])
        {
        }
        field(21; "Exams UserID"; Code[50])
        {
        }
        field(22; "STD Affairs UserID"; Code[50])
        {
        }
        field(23; "STD Finance UserID"; Code[50])
        {
        }
        field(24; "Financial Acc UserID"; Code[50])
        {
        }
        field(25; "Rejection Comments"; Text[100])
        {
        }
        field(26; "Last Modified By"; Code[50])
        {
            TableRelation = "User Setup";
        }
        field(27; Campus; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(28; "Clearer Name"; Text[30])
        {
        }
        field(29; Programme; Code[20])
        {
        }
    }

    keys
    {
        key(Key1; "Clearance Level Code", Department, "Student ID", Campus)
        {
        }
    }

    fieldgroups
    {
    }

    var
        UserSetup: Record "User Setup";
        Emp: Record "HR Employee";

    procedure ShowLineComments()
    var
        ClearCommentLine: Record 51523303;
        ClearCommentSheet: Page 51523469;
    begin
        TESTFIELD("Student ID");
        ClearCommentLine.SETRANGE("Student No.", "Student ID");
        ClearCommentLine.SETRANGE(Programme, Programme);
        ClearCommentLine.SETRANGE("Clearance Code", "Clearance Level Code");
        ClearCommentSheet.SETTABLEVIEW(ClearCommentLine);
        ClearCommentSheet.RUNMODAL;
    end;
}

