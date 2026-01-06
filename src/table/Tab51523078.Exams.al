
table 51523078 Exams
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
           // TableRelation = Table39106447.Field2 WHERE (Field1=FIELD("Programme Code"));
        }
        field(3;Semester;Code[20])
        {
            NotBlank = true;
           // TableRelation = Table39106456.Field2 WHERE (Field1=FIELD("Programme Code"));
        }
        field(4;"Code";Code[120])
        {
        }
        field(5;Desription;Text[200])
        {
        }
        field(9;"G/L Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(10;Department;Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST('DEPARTMENT'));
        }
        field(11;Remarks;Text[150])
        {
        }
        field(12;Type;Code[50])
        {
        }
        field(13;"Exam Code";Code[50])
        {
        }
        field(14;Date;Date)
        {
        }
        field(15;"Exam Body";Code[50])
        {
        }
        field(16;Designation;Code[50])
        {
        }
        field(17;Unit;Code[50])
        {
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD("Programme Code"),
                                                          "Stage Code"=FIELD("Stage Code"));
        }
        field(24;"Campus Code";Code[50])
        {
            TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST('CAMPUS'));
        }
        field(27;"UNISA No.";Code[50])
        {
        }
        field(28;"JKUAT No.";Code[50])
        {
        }
        field(29;"KNEC No.";Code[50])
        {
        }
        field(30;"Campus Filter";Code[50])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST('CAMPUS'));
        }
        field(31;"Programme Filter";Code[50])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
        }
        field(32;"Stage Filter";Code[60])
        {
            FieldClass = FlowFilter;
           // TableRelation = Table39106447.Field2 WHERE (Field1=FIELD("Programme Filter"));
        }
        field(33;"Semester Filter";Code[80])
        {
            FieldClass = FlowFilter;
           // TableRelation = Table39106456.Field2 WHERE (Field1=FIELD("Programme Filter"));
        }
        field(34;"Unit Filter";Code[80])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD("Programme Filter"),
                                                          "Stage Code"=FIELD("Stage Filter"));
        }
        field(35;"Exam Filter";Code[150])
        {
            FieldClass = FlowFilter;
            TableRelation = Exams.Code WHERE ("Programme Code"=FIELD("Programme Filter"),
                                              "Stage Code"=FIELD("Stage Filter"),
                                              Semester=FIELD("Semester Filter"),
                                              Unit=FIELD("Unit Filter"),
                                              "Campus Code"=FIELD("Campus Filter"));
        }
        field(36;"Max.Score";Decimal)
        {
        }
        field(37;"Contribution %";Decimal)
        {
        }
        field(38;Amount;Decimal)
        {
        }
        field(39;Faculty;Code[10])
        {
        }
        field(40;"Exam Period";Text[150])
        {
        }
        field(41;"Grading System";Option)
        {
            OptionMembers = Default,Custom;
        }
        field(42;DuplicateExams;Code[30])
        {
        }
        field(43;DuplicateSem;Code[30])
        {
            FieldClass = FlowFilter;
           // TableRelation = Table39106456.Field2 WHERE (Field1=FIELD("Programme Code"));
        }
        field(44;DuplicateType;Code[30])
        {
            FieldClass = FlowFilter;
        }
        field(45;DuplicatePeriod;Code[30])
        {
            FieldClass = FlowFilter;
           // TableRelation = Table67110.Field1;
        }
        field(46;DuplicateUnit;Code[10])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD("Programme Code"),
                                                          "Stage Code"=FIELD("Stage Code"));
        }
        field(47;Period;Text[150])
        {
            TableRelation = "Exam Periods".Code;
        }
    }

    keys
    {
        key(Key1;"Code","Programme Code","Stage Code",Unit,Semester)
        {
        }
        key(Key2;"Programme Code","Stage Code",Semester,"Code")
        {
        }
    }

    fieldgroups
    {
    }
}

