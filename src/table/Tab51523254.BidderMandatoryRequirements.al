

table 51523254 "Bidder Mandatory Requirements"
{

    fields
    {
        field(1;"Tender No";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Company Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3;Specification;Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4;Complied;Boolean)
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
        field(9;"Evaluater User Id";Code[80])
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

