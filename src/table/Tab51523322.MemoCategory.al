table 51523322 "Memo Category"
{

    fields
    {
        field(1;"Category Code";Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Category Name";Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Away Permission";Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Category Code")
        {
        }
    }

    fieldgroups
    {
    }
}

