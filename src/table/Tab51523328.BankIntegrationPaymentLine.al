

table 51523328 "Bank Integration Payment Line"
{

    fields
    {
        field(1;TransactionRef;Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"LineNo.";Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;TransactionRef)
        {
        }
    }

    fieldgroups
    {
    }
}

