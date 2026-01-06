

table 51523324 "Lecturer Payroll Line"
{

    fields
    {
        field(10; "No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Lecturer Payroll Header";
        }
        field(20; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(30; "Employee No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                IF HREmployeeRec.GET("Employee No.") THEN
                    "Employee Name" := HREmployeeRec.FullName;
                //ELSE
                //ERROR('invalid no!');
            end;
        }
        field(40; "Employee Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50; "Unit Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Units/Subjects.".Code;

            trigger OnValidate()
            begin
                UnitRec.RESET;
                UnitRec.SETRANGE(Code, "Unit Code");
                IF UnitRec.FIND('-') THEN
                    "Unit Name" := UnitRec.Desription
                ELSE
                    "Unit Name" := '';
            end;
        }
        field(60; "Unit Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70; "Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Amount := "Unit Cost" * Quantity;
            end;
        }
        field(80; Quantity; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Amount := "Unit Cost" * Quantity;
            end;
        }
        field(90; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(100; Programme; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(110; Mode; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(120; "Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(130; "Credit Hrs"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(140; "Department Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            //TODO  TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST(DEPARTMENT));

            trigger OnValidate()
            begin
                /*
                 { IF (("Department Code" <> xRec."Department Code") AND (xRec."Department Code" <> '')) THEN BEGIN
                      CareerEvent.SetMessage('Department Changed');
                      CareerEvent.RUNMODAL;
                      OK:= CareerEvent.ReturnResult;
                       IF OK THEN BEGIN
                          IF NOT CareerHistory.FIND('-') THEN
                           CareerHistory."Line No.":=1
                         ELSE BEGIN
                           CareerHistory.FIND('+');
                           CareerHistory."Line No.":=CareerHistory."Line No."+1;
                         END;
                          CareerHistory.INIT;
                          CareerHistory."Employee No.":= "No.";
                          CareerHistory."Date Of Event":= WORKDATE;
                          CareerHistory."Career Event":= 'Department Changed';
                          CareerHistory.Department:="Department Code";
                          CareerHistory."Employee First Name":= "Known As";
                          CareerHistory."Employee Last Name":= "Last Name";
                          CareerHistory.INSERT;
                       END;
                     //  Code below commented by Linus
                      {
                       IF ("Resource No." <> '') AND Res.WRITEPERMISSION THEN
                         EmployeeResUpdate.ResUpdate(Rec)
                      }
                   END;
                }
               //Added to change dept on employee table and assignment matrix table
               //employee payroll
               IF Payroll.GET("No.") THEN BEGIN
               Payroll."Department Code":="Department Code";
               Payroll.MODIFY;
               END;

               //
                GetPayPeriod;
               // "Payroll Period":=PayStartDate;
               //  "Pay Period":=PayPeriodText;

               //Employee No,Type,Code,Payroll Period,Department Code


               AssMatrix.RESET;
               AssMatrix.SETRANGE(AssMatrix."Employee No","No.");
               AssMatrix.SETRANGE("Payroll Period",PayStartDate);
               IF AssMatrix.FIND('-') THEN BEGIN
                REPEAT
                 AssMatrixTemp.TRANSFERFIELDS(AssMatrix);
                 AssMatrixTemp."Department Code":="Department Code";
                 AssMatrixTemp.INSERT;
                 AssMatrix.DELETE;
                UNTIL AssMatrix.NEXT=0;
               END;


               AssMatrixTemp.RESET;
               AssMatrixTemp.SETRANGE(AssMatrixTemp."Employee No","No.");
               AssMatrixTemp.SETRANGE("Payroll Period",PayStartDate);
               IF AssMatrixTemp.FIND('-') THEN BEGIN
                REPEAT
                 AssMatrix.TRANSFERFIELDS(AssMatrixTemp);
                 //AssMatrix."Department Code":="Department Code";
                 AssMatrix.INSERT;
                AssMatrixTemp.DELETE;
                UNTIL AssMatrixTemp.NEXT=0;
               END;
                */

            end;
        }
        field(150; Campus; Code[20])
        {
            DataClassification = ToBeClassified;
            //TODO TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST(CAMPUS));
        }
        field(160; Remarks; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(161; Updated; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(162; "Class Size"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "No.", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        LecturPayrollHead.RESET;
        LecturPayrollHead.SETRANGE("No.", "No.");
        LecturPayrollHead.SETRANGE("Approval Status", LecturPayrollHead."Approval Status"::"Pending Approval", LecturPayrollHead."Approval Status"::Approved);
        IF LecturPayrollHead.FIND('-') THEN BEGIN
            ERROR('You are not allowed to delete ' + FORMAT(LecturPayrollHead."Approval Status") + 'records');
        END;
    end;

    trigger OnModify()
    begin
        LecturPayrollHead.RESET;
        LecturPayrollHead.SETRANGE("No.", "No.");
        LecturPayrollHead.SETRANGE("Approval Status", LecturPayrollHead."Approval Status"::"Pending Approval", LecturPayrollHead."Approval Status"::Approved);
        IF LecturPayrollHead.FIND('-') THEN BEGIN
            ERROR('You are not allowed to modify ' + FORMAT(LecturPayrollHead."Approval Status") + 'records');
        END;
    end;

    trigger OnRename()
    begin
        LecturPayrollHead.RESET;
        LecturPayrollHead.SETRANGE("No.", "No.");
        LecturPayrollHead.SETRANGE("Approval Status", LecturPayrollHead."Approval Status"::"Pending Approval", LecturPayrollHead."Approval Status"::Approved);
        IF LecturPayrollHead.FIND('-') THEN BEGIN
            ERROR('You are not allowed to rename ' + FORMAT(LecturPayrollHead."Approval Status") + 'records');
        END;
    end;

    var
        HREmployeeRec: Record "HR Employee";
        UnitRec: Record "Units/Subjects.";
        LecturPayrollHead: Record 51523323;
}

