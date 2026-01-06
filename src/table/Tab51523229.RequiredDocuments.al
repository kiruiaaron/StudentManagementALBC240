

table 51523229 "Required Documents"
{

    fields
    {
        field(1;"Recruitment Req. No";Code[20])
        {
            NotBlank = true;
          //todo  TableRelation = "Recruitment Needs";
        }
        field(2;"Document Description";Text[100])
        {
            NotBlank = true;
        }
        field(3;Attached;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Recruitment Req. No")
        {
        }
    }

    fieldgroups
    {
    }
}

