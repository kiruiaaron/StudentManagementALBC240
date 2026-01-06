

table 51523237 "Disciplinary Case Ratings"
{
   //todo LookupPageID = 51511403;

    fields
    {
        field(1;"Code";Code[50])
        {
            NotBlank = true;
        }
        field(2;Description;Text[100])
        {
        }
        field(3;Comments;Text[200])
        {
        }
    }

    keys
    {
        key(Key1;"Code")
        {
        }
    }

    fieldgroups
    {
    }
}

