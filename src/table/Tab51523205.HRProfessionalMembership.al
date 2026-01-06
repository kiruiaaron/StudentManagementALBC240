

table 51523205 "HR Professional Membership"
{

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                OK := Employee.GET("Employee No.");
                IF OK THEN BEGIN
                    "Employee First Name" := Employee."First Name";
                    "Employee Last Name" := Employee."Last Name";
                END;
            end;
        }
        field(2; "Date Admitted"; Date)
        {
        }
        field(3; Organisation; Code[20])
        {
            //TableRelation = Table52063.Field1;
        }
        field(4; "Membership Type"; Code[20])
        {
            // TableRelation = Table52064.Field1;
        }
        field(5; Designation; Text[30])
        {
        }
        field(6; "Annual Fee"; Decimal)
        {
        }
        field(7; "Renewal Date"; Date)
        {
        }
        field(8; "Company Pays Fees"; Boolean)
        {
        }
        field(9; "Employee First Name"; Text[30])
        {
        }
        field(10; "Employee Last Name"; Text[30])
        {
        }
        field(11; Comment; Boolean)
        {
            CalcFormula = Exist("HR Human Resource Comments" WHERE("Table Name" = CONST("Proffesional Membership"),
                                                                    "No." = FIELD("Employee No.")));
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Employee No.", "Date Admitted")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        OK := Employee.GET("Employee No.");
        IF OK THEN BEGIN
            "Employee First Name" := Employee."First Name";
            "Employee Last Name" := Employee."Last Name";
        END;
    end;

    var
        Employee: Record "HR Employee";
        OK: Boolean;
}

