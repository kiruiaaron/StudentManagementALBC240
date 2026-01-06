table 51523140 "Employee Leaves"
{

    fields
    {
        field(1;"Employee No";Code[20])
        {
            NotBlank = false;
            TableRelation = "HR Employee"."No.";
        }
        field(2;"Leave Code";Code[20])
        {
            NotBlank = true;
            TableRelation = "Leave Types".Code;

            trigger OnValidate()
            begin

                LeaveTypes.RESET;
                LeaveTypes.SETRANGE(LeaveTypes.Code,"Leave Code");
                IF LeaveTypes.FIND('-') THEN BEGIN;
                IF LeaveTypes.Gender <> LeaveTypes.Gender::Both THEN BEGIN
                EmployeeRec.RESET;
                EmployeeRec.SETRANGE(EmployeeRec."No.","Employee No");
                IF LeaveTypes.Gender = LeaveTypes.Gender::Female THEN BEGIN
                IF EmployeeRec.Gender <> EmployeeRec.Gender::Female THEN BEGIN
                "Leave Code":='';
                Balance:=0;
                ERROR('%1','You cannot assign this employee this leave.');
                END;
                END
                ELSE
                Entitlement:=LeaveTypes.Days;
                END
                ELSE
                Entitlement:=LeaveTypes.Days;
                END;

                Entitlement:=LeaveTypes.Days;
            end;
        }
        field(3;"Maturity Date";Date)
        {
        }
        field(4;Balance;Decimal)
        {

            trigger OnValidate()
            begin
                IF EmployeeRec.GET("Employee No") THEN BEGIN

                LeaveTypes.RESET;
                LeaveTypes.SETRANGE(LeaveTypes.Code,"Leave Code");
                LeaveTypes.SETRANGE("Annual Leave",TRUE);
                IF LeaveTypes.FIND('-') THEN BEGIN
                EmployeeRec."Leave Balance":=ROUND(Balance,1,'=');
                EmployeeRec.MODIFY;
                END;

                END;
            end;
        }
        field(5;"Acrued Days";Decimal)
        {
        }
        field(6;"Total Days Taken";Decimal)
        {
            CalcFormula = Sum("Leave Application"."Days Applied" WHERE ("Leave Status"=FILTER(Approved),
                                                                        Posted=FILTER(true),
                                                                        "Maturity Date"=FIELD("Maturity Date"),
                                                                        "Leave Code"=FIELD("Leave Code"),
                                                                        "Employee No"=FIELD("Employee No")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(7;Entitlement;Decimal)
        {

            trigger OnValidate()
            begin
                LeaveTypes.RESET;
                LeaveTypes.SETRANGE(LeaveTypes.Code,"Leave Code");
                LeaveTypes.SETRANGE("Annual Leave",TRUE);
                IF LeaveTypes.FIND('-') THEN
                Balance:=Entitlement+"Balance Brought Forward"-"Total Days Taken";

                VALIDATE(Balance);
            end;
        }
        field(8;"Balance Brought Forward";Decimal)
        {

            trigger OnValidate()
            begin
                LeaveTypes.RESET;
                LeaveTypes.SETRANGE(LeaveTypes.Code,"Leave Code");
                LeaveTypes.SETRANGE("Annual Leave",TRUE);
                IF LeaveTypes.FIND('-') THEN
                Balance:="Earned To Date"+"Balance Brought Forward"-"Total Days Taken"
                ELSE Balance:=Entitlement+"Balance Brought Forward"-"Total Days Taken";
                MODIFY;

                VALIDATE(Balance);
            end;
        }
        field(9;"Recalled Days";Decimal)
        {
        }
        field(10;"Days Absent";Decimal)
        {
        }
        field(11;Current;Boolean)
        {
        }
        field(12;"Earned To Date";Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                LeaveTypes.RESET;
                LeaveTypes.SETRANGE(LeaveTypes.Code,"Leave Code");
                LeaveTypes.SETRANGE("Annual Leave",TRUE);
                IF LeaveTypes.FIND('-') THEN
                Balance:="Earned To Date"+"Balance Brought Forward"-"Total Days Taken"
                ELSE ERROR('Earned to date is only applicable for Annual Leave Types Only');

                VALIDATE(Balance);
            end;
        }
    }

    keys
    {
        key(Key1;"Employee No","Leave Code","Maturity Date")
        {
        }
    }

    fieldgroups
    {
    }

    var
        LeaveTypes: Record "51523175";
        EmployeeRec: Record "HR Employee";
        LeaveBal: Integer;
}

