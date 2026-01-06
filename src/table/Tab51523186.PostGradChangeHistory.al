
table 51523186 "Post Grad Change History"
{

    fields
    {
        field(1;"Programme Code";Code[20])
        {
            NotBlank = true;
           //todo TableRelation = Table39106343.Field1;
        }
        field(2;"Stage Code";Code[20])
        {
            NotBlank = true;
           //todo TableRelation = Table39106348.Field2 WHERE (Field1=FIELD("Programme Code"));
        }
        field(3;"Code";Code[20])
        {
            NotBlank = true;
        }
        field(4;Status;Option)
        {
            OptionCaption = ' ,Proposal,Research,Defence';
            OptionMembers = " ",Proposal,Research,Defence;
        }
        field(5;Date;Date)
        {
        }
        field(6;"User ID";Code[20])
        {
        }
        field(7;"Programme Option";Code[20])
        {
            /* TableRelation = Table39106387.Field3 WHERE (Field1=FIELD("Programme Code"),
                                                        Field2=FIELD("Stage Code")); *///todo
        }
        field(8;Semester;Code[20])
        {
            NotBlank = true;
           //todo TableRelation = Table39106357.Field2 WHERE (Field1=FIELD("Programme Code"));

            trigger OnValidate()
            begin
                //"Settlement Type":='';
            end;
        }
        field(9;Remarks;Text[100])
        {
        }
        field(10;"Student No";Code[20])
        {
            TableRelation = Customer."No.";
        }
    }

    keys
    {
        key(Key1;"Student No","Programme Code","Code",Status,Date,"User ID",Semester,Remarks)
        {
        }
    }

    fieldgroups
    {
    }
}

