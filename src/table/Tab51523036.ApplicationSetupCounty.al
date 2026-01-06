    
table 51523036 "Application Setup County"
{
    DrillDownPageID = 51523077;
    LookupPageID = 51523077;

    fields
    {
        field(1;"Code";Code[50])
        {
            Description = 'Stores the code of the district in the database';
        }
        field(2;Description;Text[50])
        {
            Description = 'Stores the district''s description in the database';
        }
        field(3;Province;Code[50])
        {
            Description = 'Stores the Disctrict province';
            TableRelation = "Application Setup Provinces".Code;
        }
        field(4;"Province Desc";Text[50])
        {
            CalcFormula = Lookup("Application Setup Provinces".Description WHERE (Code=FIELD(Code)));
            FieldClass = FlowField;
        }
        field(5;"Intake Filter";Code[50])
        {
            FieldClass = FlowFilter;
            TableRelation = Intake.Code;
        }
        field(6;"Academic  Year Filter";Code[50])
        {
            FieldClass = FlowFilter;
            TableRelation = "Academic Year".Code;
        }
        field(7;"Course Filter";Code[50])
        {
            FieldClass = FlowFilter;
        }
        field(8;"Applicants Taken";Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE ("County Code"=FIELD(Code),
                                                                 "Academic Year"=FIELD("Academic  Year Filter"),
                                                                 Cohort=FIELD("Intake Filter"),
                                                                 "First Choice Course"=FIELD("Course Filter"),
                                                                 "Admitted Status"=CONST("Admissible Direct Entry")));
            FieldClass = FlowField;
        }
        field(9;"Applicants Interviewed";Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE ("County Code"=FIELD(Code),
                                                                 "Academic Year"=FIELD("Academic  Year Filter"),
                                                                 Cohort=FIELD("Intake Filter"),
                                                                 "First Choice Course"=FIELD("Course Filter"),                                                                 
                                                                 "Total Interview Marks"=FILTER(<>0)));
            FieldClass = FlowField;
        }
        field(10;"Total Students";Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE ("County Code"=FIELD(Code),
                                                                 "Student No"=FILTER(<>'')));
            FieldClass = FlowField;
        }
        field(11;"Total Male";Integer)
        {
            CalcFormula = Count(Customer WHERE (County=FIELD(Code))); //TODOGender=CONST(Male)
            FieldClass = FlowField;
        }
        field(12;"Total Female";Integer)
        {
            CalcFormula = Count(Customer WHERE (County=FIELD(Code))); //Gender=CONST(Female)
            FieldClass = FlowField;
        }
        field(13;"Total Stud";Integer)
        {
            CalcFormula = Count(Customer WHERE (County=FIELD(Code)));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;"Code")
        {
        }
        key(Key2;Province)
        {
        }
    }

    fieldgroups
    {
    }
}

