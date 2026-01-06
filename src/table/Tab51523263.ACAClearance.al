
table 51523263 "ACA-Clearance"
{
    Permissions = TableData 454 = rim;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            TableRelation = Customer WHERE("Customer Type" = FILTER(Student));

            trigger OnValidate()
            begin
                IF Cust.GET("No.") THEN BEGIN
                    Name := Cust.Name;
                    "Global Dimension 1 Code" := Cust."Global Dimension 1 Code";
                    "Global Dimension 2 Code" := Cust."Global Dimension 2 Code";
                    //todo"Intake Code" := Cust."Intake Period";
                    "Phone No." := Cust."Phone No.";
                END;
            end;
        }
        field(2; Programme; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Course Registration".Programme WHERE("Student No." = FIELD("No."));

            trigger OnValidate()
            var
                CourseRegistrationRec: Record "Course Registration";
                StudentGraduationDetailCard: Page "Student Graduation Detail Card";
            begin
                IF Prog.GET(Programme) THEN BEGIN
                    "Programme Department" := Prog."Exam Department";
                    "Programme Name" := Prog.Description;
                    "Programme Department" := Prog."Exam Department";
                END

                ELSE
                    "Programme Department" := '';
                //check if student is registered
                CourseRegistrationRec.RESET;
                CourseRegistrationRec.SETRANGE(Programme, Programme);
                CourseRegistrationRec.SETRANGE("Student No.", "No.");
                IF NOT CourseRegistrationRec.FINDFIRST THEN
                    ERROR('Programme Not registered!');


                /*SemRec.RESET;
                SemRec.SETRANGE(Campus,'MAIN');
                SemRec.SETRANGE("Current Semester",TRUE);
                IF SemRec.FINDFIRST THEN BEGIN
                "Clearance Semester":=SemRec.Code;
                "Clearance Academic Year":=SemRec."Academic Year";
                END;*/


                ProgSem.RESET;
                ProgSem.SETRANGE("Programme Code", Programme);
                ProgSem.SETRANGE(Campus, 'MAIN');
                ProgSem.SETRANGE(Current, TRUE);
                IF ProgSem.FINDFIRST THEN BEGIN
                    "Clearance Semester" := ProgSem.Semester;
                    "Clearance Academic Year" := ProgSem."Academic Year";
                END;

            end;
        }
        field(3; Name; Text[100])
        {
            Caption = 'Name';
            DataClassification = ToBeClassified;
        }
        field(4; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(5; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(6; "Cleared for Graduation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Graduation Period"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Exam Periods".Code;
        }
        field(8; "Units Cleared"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Graduation Cleared Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Graduation Cleared By"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Clearance Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,None,Open,Active,Cleared';
            OptionMembers = " ","None",Open,Active,Cleared;
        }
        field(12; "Clearance Initiated By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Clearance Initiated Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Clearance Initiated Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Clearance Semester"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD("Global Dimension 2 Code"));
        }
        field(16; "Clearance Academic Year"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Intake Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Clearance Reason"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Graduation,Suspension,Transfer';
            OptionMembers = " ",Graduation,Suspension,Transfer;
        }
        field(19; "Balance (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE("Customer No." = FIELD("No.")));
            Caption = 'Balance (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Phone No."; Text[100])
        {
            Caption = 'Phone No.';
            DataClassification = ToBeClassified;
            ExtendedDatatype = PhoneNo;
        }
        field(21; Gender; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Male,Female';
            OptionMembers = " ",Male,Female;
        }
        field(22; "Clearance Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Programme Department"; Code[10])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(24; "Programme Name"; Text[100])
        {
        }
        field(25; "Pending Approver"; Code[50])
        {
            CalcFormula = Lookup("Approval Entry"."Approver ID" WHERE("Document No." = FIELD("No."),
                                                                       Status = FILTER(Open)));
            FieldClass = FlowField;
        }
        field(26; "Approval Status"; Option)
        {
            Editable = false;
            OptionCaption = 'Open,Pending Approval,Released,Rejected';
            OptionMembers = Open,"Pending Approval",Released,Rejected;
        }
        field(27; Department; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(28; "Approved By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(29; "No of Approvals"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("No."),
                                                        Status = FILTER(Open | Created)));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.", Programme)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        //ERROR('Please note the Student Clearance Excercise for 2023 has been Closed');
        "Clearance Date" := TODAY;
        "Clearance Initiated By" := USERID;
        "Clearance Initiated Date" := TODAY;
        "Clearance Initiated Time" := TIME;
    end;

    var
        Prog: Record Programme;
        Cust: Record Customer;
        SemRec: Record Semester;
        ProgSem: Record "Programme Semesters";
}

