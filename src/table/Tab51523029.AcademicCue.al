
table 51523029 "Academic Cue"
{

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
        }
        field(2; "Students - Current"; Integer)
        {
           //TODO CalcFormula = Count(Customer WHERE("Customer Type" = FILTER(Student),                                                Status = FILTER(Current)));
            FieldClass = FlowField;
        }
        field(3; "Students - Alluminae"; Integer)
        {
           // CalcFormula = Count(Customer WHERE("Customer Type" = FILTER(Student),                                                Status = FILTER(Alluminae)));
            FieldClass = FlowField;
        }
        field(4; "Students - Discplinary"; Integer)
        {
           //CalcFormula = Count(Customer WHERE("Customer Type" = FILTER(Student),                                                Status = FILTER(Discplinary)));
            FieldClass = FlowField;
        }
        field(5; "Students - Registration"; Integer)
        {
           // CalcFormula = Count(Customer WHERE("Customer Type" = FILTER(Student),                                                Status = FILTER(Registration)));
            FieldClass = FlowField;
        }
        field(6; "Students - Leave"; Integer)
        {
           // CalcFormula = Count(Customer WHERE("Customer Type" = FILTER(Student),                                                Status = FILTER(Leave)));
            FieldClass = FlowField;
        }
        field(7; "Application - Pending App Fee"; Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE(Status = FILTER(Department),
                                                                 "Application Date" = FIELD(DateFilter)));
            FieldClass = FlowField;
        }
        field(8; "Application - Pending Process"; Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE(Status = FILTER("Department Approved"),
                                                                 "Application Date"=FIELD(DateFilter)));
            FieldClass = FlowField;
        }
        field(9;"Provisional - Admitted Student";Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE (Status=CONST(New),
                                                                 "Admission No"=FILTER(<>0),
                                                                 Date=FIELD(DateFilter)));
            FieldClass = FlowField;
        }
        field(10;"Admitted Student";Integer)
        {
            CalcFormula = Count("Admission Form Header" WHERE (Status=FILTER(Filled),
                                                               Date=FIELD(DateFilter)));
            FieldClass = FlowField;
        }
        field(11;DateFilter;Date)
        {
            FieldClass = FlowFilter;
        }
        field(12;UserFilter;Code[30])
        {
            FieldClass = FlowFilter;
        }
    }

    keys
    {
        key(Key1;"Primary Key")
        {
        }
    }

    fieldgroups
    {
    }
}

