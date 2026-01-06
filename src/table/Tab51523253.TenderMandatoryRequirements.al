

table 51523253 "Tender Mandatory Requirements"
{

    fields
    {
        field(1;"Tender No";Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2;Specification;Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5;Type;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Non Stock Item,Item,,Fixed Asset';
            OptionMembers = " ","Non Stock Item",Item,,"Fixed Asset";
        }
        field(6;No;Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = IF (Type=CONST("Non Stock Item")) "G/L Account"
                            ELSE IF (Type=CONST(Item)) Item
                            ELSE IF (Type=CONST("Fixed Asset")) "Fixed Asset";
        }
        field(7;Description;Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(8;Remarks;Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Tender No")
        {
        }
    }

    fieldgroups
    {
    }
}

