

table 51523238 "Disciplinary Remarks"
{
    //todo LookupPageID = 51511408;

    fields
    {
        field(1;Remark;Code[50])
        {
            NotBlank = true;
        }
        field(2;Description;Text[200])
        {
        }
        field(3;Comments;Text[200])
        {
        }
    }

    keys
    {
        key(Key1;Remark)
        {
        }
    }

    fieldgroups
    {
    }
}

