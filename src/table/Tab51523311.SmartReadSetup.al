

table 51523311 "Smart Read Setup"
{

    fields
    {
        field(1; "Code"; Code[10])
        {
            Editable = false;
        }
        field(2; Semester; Code[10])
        {
            TableRelation = "Programme Semesters".Semester WHERE(Campus = FIELD(Campus),
                                                                  Current = FILTER(true));
        }
        field(3; "Allow Entrance From"; Date)
        {
        }
        field(4; "Allow Entrance To"; Date)
        {
        }
        field(5; "Created By"; Code[50])
        {
        }
        field(6; Date; Date)
        {
        }
        field(7; Active; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Semester);
                TESTFIELD("Allow Entrance From");
                TESTFIELD("Allow Entrance To");
                TESTFIELD(Campus);
                TESTFIELD("Percentage of Billed Amount");
            end;
        }
        field(8; Campus; Code[10])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(9; "Percentage of Billed Amount"; Decimal)
        {
        }
        field(10; "Programme Filter"; Code[50])
        {
        }
        field(11; "No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(13; Messsage; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Schedule Message"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Created By" := USERID;
        GeneralSetUp.GET;
        GeneralSetUp.TESTFIELD("Smart Read No");
        IF Code = '' THEN BEGIN
            NoSeriesManagement.InitSeries(GeneralSetUp."Smart Read No", xRec."No. Series", TODAY, Code, "No. Series");
        END;
        Date := TODAY;
    end;

    var
        GeneralSetUp: Record "General Set-Up";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        SemesterRec: Record Semester;
}

