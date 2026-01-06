

table 51523197 "Student Prerequisite Approval"
{

    fields
    {
        field(1;"Reg. Transaction ID";Code[20])
        {
            NotBlank = true;
            //TableRelation = Table39106463.Field10;
        }
        field(2;"Student No.";Code[20])
        {
            TableRelation = Customer."No.";
        }
        field(3;Programme;Code[20])
        {
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(4;Stage;Code[20])
        {
            NotBlank = true;
            //TableRelation = Table39106447.Field2 WHERE (Field1=FIELD(Programme));
        }
        field(5;Prerequisite;Text[150])
        {
        }
        field(6;Mandatory;Boolean)
        {
        }
        field(7;Approved;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Reg. Transaction ID")
        {
        }
    }

    fieldgroups
    {
    }
}

