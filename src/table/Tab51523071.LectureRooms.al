

table 51523071 "Lecture Rooms"
{

    fields
    {
        field(1;"Building Code";Code[20])
        {
            NotBlank = true;
            TableRelation = Building."Building Code";
        }
        field(2;"Code";Code[20])
        {
            NotBlank = true;
        }
        field(3;Description;Text[150])
        {
        }
        field(4;"Minimum Capacity";Decimal)
        {
        }
        field(5;"Maximum Capacity";Decimal)
        {
        }
        field(6;Remarks;Text[150])
        {
        }
        field(7;Facilities;Text[200])
        {
        }
        field(8;"Reserve For";Code[20])
        {
            TableRelation = Programme.Code;
        }
    }

    keys
    {
        key(Key1;"Building Code","Code")
        {
        }
    }

    fieldgroups
    {
    }
}

