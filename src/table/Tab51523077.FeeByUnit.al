

table 51523077 "Fee By Unit"
{

    fields
    {
        field(1;"Programme Code";Code[20])
        {
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(2;"Stage Code";Code[20])
        {
            NotBlank = true;
            //TableRelation = Table39106447.Field2 WHERE (Field1=FIELD("Programme Code"));
        }
        field(3;"Unit Code";Code[20])
        {
            NotBlank = true;
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD("Programme Code"),
                                                          "Stage Code"=FIELD("Stage Code"));
        }
        field(4;"Settlemet Type";Code[20])
        {
            NotBlank = true;
            TableRelation = "Settlement Type".Code;
        }
        field(5;"Seq.";Integer)
        {
            NotBlank = true;
        }
        field(6;"Break Down";Decimal)
        {
        }
        field(7;Remarks;Text[150])
        {
        }
        field(9;Semester;Code[20])
        {
            NotBlank = true;
            //TableRelation = Table39106456.Field2 WHERE (Field1=FIELD("Programme Code"));
        }
        field(10;"Student Type";Option)
        {
            OptionCaption = 'Full Time,Part Time,Distance Learning,Weekend';
            OptionMembers = "Full Time","Part Time","Distance Learning",Weekend;
        }
        field(11;"No Of Units";Integer)
        {
            CalcFormula = Count("Units/Subjects." WHERE ("Programme Code"=FIELD("Programme Code"),
                                                         "Stage Code"=FIELD("Stage Code")));
            FieldClass = FlowField;
        }
        field(12;"Fees Type";Code[20])
        {
            TableRelation = "Fees Types".Code;
        }
    }

    keys
    {
        key(Key1;"Programme Code","Stage Code","Unit Code",Semester,"Student Type","Settlemet Type","Seq.","Fees Type")
        {
        }
    }

    fieldgroups
    {
    }
}

