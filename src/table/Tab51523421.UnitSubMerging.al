table 51523421 "Unit Sub-Merging"
{

    fields
    {
        field(1;"Programme Code";Code[20])
        {
            DataClassification = ToBeClassified;
         //todo   TableRelation = Programme WHERE (Archived=FILTER(false));
        }
        field(3;"Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD("Programme Code"));

            trigger OnValidate()
            begin
                ValidateUnitMapped;
                "Unit Name":=GetUnitName("Unit Code");
            end;
        }
        field(4;"Unit Name";Text[150])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5;"Base Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Units/Subjects.".Code;

            trigger OnValidate()
            begin
                ValidateUnitMapped;
                "Unit Name":=GetUnitName("Unit Code");
            end;
        }
        field(6;"Base Programme Code";Code[20])
        {
            DataClassification = ToBeClassified;
          //todo  TableRelation = Programme WHERE (Archived=FILTER(false));
        }
    }

    keys
    {
        key(Key1;"Base Programme Code","Base Unit Code","Unit Code")
        {
        }
        key(Key2;"Unit Code")
        {
        }
    }

    fieldgroups
    {
    }

    local procedure GetUnitName(UnitCode: Code[20]): Text[150]
    var
        UnitsSubjects: Record "Units/Subjects.";
    begin
        UnitsSubjects.RESET;
        UnitsSubjects.SETRANGE(Code,UnitCode);
        IF UnitsSubjects.FINDFIRST THEN
          EXIT(UnitsSubjects.Desription);
    end;

    local procedure ValidateUnitMapped()
    var
        UnitSubMapping: Record "Unit Sub-Merging";
        Error000: Label 'Unit Mapping already exist';
        Error001: Label 'Mapping same units not allowed';
    begin
        IF UnitSubMapping.GET("Base Programme Code","Base Unit Code","Unit Code") THEN
          ERROR(Error000);
    end;
}

