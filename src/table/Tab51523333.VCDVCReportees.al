

table 51523333 "VC_DVC_Reportees"
{

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code;
        }
        field(2; "Reportee Deparment"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code;

            trigger OnValidate()
            begin
                IF DimValue.GET('DEPARTMENT', "Reportee Deparment") THEN
                    "Department Name" := DimValue.Name
                ELSE
                    "Department Name" := '';
            end;
        }
        field(3; Responsible; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";
        }
        field(4; "Department Name"; Text[70])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; "Reportee Deparment Head"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";
        }
        field(6; "Admin Dept"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Appraisal Period"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Appraisal Periods".Period;
        }
        field(8; "No. Of Staff"; Integer)
        {
            //TODO CalcFormula = Count("Employee Appraisal" WHERE("Appraisal Period" = FIELD("Appraisal Period"),
            //                                                 "Department Code" = FIELD("Reportee Deparment"),
            //                                                 "Appaisal Stages" = FILTER(Evaluation | Evaluation Review|Appraisee Comments|Completed)));
            FieldClass = FlowField;
        }
        field(9; "Average Score"; Decimal)
        {
            CalcFormula = Sum("Departmental Key Perform Ind"."Weighted Score" WHERE("Department Code" = FIELD("Reportee Deparment"),
                                                                                     "Appraisal Period" = FIELD("Appraisal Period")));
            FieldClass = FlowField;
        }
        field(10; "Dept Rating"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Code", "Reportee Deparment", "Appraisal Period")
        {
        }
    }

    fieldgroups
    {
    }

    var
        DimValue: Record "Dimension Value";
}

