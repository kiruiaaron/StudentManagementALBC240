table 51523067 "Programme Stages"
{
    DrillDownPageID = 51523080;
    LookupPageID = 51523080;

    fields
    {
        field(1;"Programme Code";Code[20])
        {
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(2;Code;Code[20])
        {
            NotBlank = false;

            trigger OnValidate()
            begin
                /*
                IF Prog.GET("Programme Code") THEN BEGIN
                Prog.TESTFIELD(Prog.Department);
                Department:=Prog.Department;
                END;
                */

            end;
        }
        field(3;Description;Text[150])
        {
        }
        field(4;"G/L Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(5;Department;Code[20])
        {
            NotBlank = false;
           //todo TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST(COURSE));
        }
        field(6;Remarks;Text[150])
        {
        }
        field(7;"Total Income";Decimal)
        {
            CalcFormula = Sum("Student Charges"."Amount Paid" WHERE (Programme=FIELD("Programme Code"),
                                                                     Stage=FIELD(Code),
                                                                     Semester=FIELD("Semester Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(8;"Student Registered";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             Status=FIELD(Status),
                                                             Reversed=CONST(false),
                                                             "Intake Code"=FIELD("INTAKE FILTER")));
            Editable = true;
            FieldClass = FlowField;
        }
        field(9;"Semester Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Semester.Code;
        }
        field(10;"Modules Registration";Boolean)
        {
        }
        field(11;"Period (M)";Integer)
        {
        }
        field(12;"Distribution Full Time (%)";Decimal)
        {
        }
        field(13;"Distribution Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(14;Registered;Integer)
        {
            //todo CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
            //                                                  Stage=FIELD(Code),
            //                                                  Semester=FIELD("Semester Filter"),
            //                                                  "Registration Date"=FIELD("Date Filter"),
            //                                                  Status=FIELD(Status),
            //                                                  Reversed=CONST(false),
            //                                                  Campus=FIELD("Campus filter"),
            //                                                  "Intake Code"=FILTER("INTAKE FILTER")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(15;Paid;Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             "Total Paid1"=FILTER(>'1,000'),
                                                             Status=FIELD(Status),
                                                             Reversed=CONST(false),
                                                             Campus=FIELD("Campus filter"),
                                                             "Intake Code"=FIELD("INTAKE FILTER")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(16;"Date Filter";Date)
        {
            FieldClass = FlowFilter;
        }
        field(17;"Registered Part Time";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             "Student Type"=CONST("Part Time"),
                                                             Status=FIELD(Status),
                                                             Reversed=CONST(false),
                                                             Campus=FIELD("Campus filter"),
                                                             "Intake Code"=FIELD("INTAKE FILTER")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(18;"Paid Part Time";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             "Student Type"=FILTER("Part Time"),
                                                             Status=FIELD(Status),
                                                             Reversed=CONST(false),
                                                             Campus=FIELD("Campus filter"),
                                                             "Intake Code"=FIELD("INTAKE FILTER"),
                                                             Posted=CONST(true)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(19;"Registered Full Time";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             "Student Type"=CONST("Full Time"),
                                                             Status=FIELD(Status),
                                                             Reversed=CONST(false),
                                                             Campus=FIELD("Campus filter"),
                                                             "Intake Code"=FIELD("INTAKE FILTER")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(20;"Paid Full Time";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             "Student Type"=CONST("Full Time"),
                                                             Status=FIELD(Status),
                                                             Reversed=CONST(false),
                                                             Campus=FIELD("Campus filter"),
                                                             "Intake Code"=FIELD("INTAKE FILTER"),
                                                             Posted=CONST(true)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(21;"Distribution Part Time (%)";Decimal)
        {
        }
        field(22;"Full Time Budget";Decimal)
        {
            DecimalPlaces = 0:0;
        }
        field(23;"Part Time Budget";Decimal)
        {
            DecimalPlaces = 0:0;
        }
        field(24;Status;Option)
        {
            FieldClass = FlowFilter;
            OptionMembers = " ",Registration,Current,Alluminae,Dropped;
        }
        field(25;"Ignore No. Of Units";Boolean)
        {
        }
        field(26;"Total Income1";Decimal)
        {
            CalcFormula = Sum("Student Charges"."Amount Paid" WHERE (Programme=FIELD("Programme Code"),
                                                                     Semester=FIELD("Semester Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(27;"Campus filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(28;"Stage Filter";Code[100])
        {
            FieldClass = FlowFilter;
        }
        field(29;"Student No.";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Customer."No. of Pstd. Shipments";
        }
        field(30;"Units Taken";Integer)
        {
            CalcFormula = Count("Student Units" WHERE (Programme=FIELD("Programme Code"),
                                                       "Unit Stage"=FIELD(Code),
                                                       Taken=CONST(true),
                                                       "Student No."=FIELD("Student No."),
                                                       "Reg. Transacton ID"=FIELD("Reg. ID")));
            FieldClass = FlowField;
        }
        field(31;"Reg. ID";Code[20])
        {
            FieldClass = FlowFilter;
            //TableRelation = Table39106463.Field10;
        }
        field(32;MinimumUnits;Integer)
        {
        }
        field(33;MaximumUnits;Integer)
        {
        }
        field(34;"Min.Capacity";Integer)
        {
        }
        field(35;"Max.Capacity";Integer)
        {
        }
        field(36;"Stage Select";Boolean)
        {
            FieldClass = FlowFilter;
        }
        field(37;Budget;Integer)
        {
        }
        field(62;"Registered Weekend";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Student Type"=FILTER(Weekend),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             Status=FIELD(Status),
                                                             Reversed=CONST(false),
                                                             Campus=FIELD("Campus filter"),
                                                             Stage=FIELD("Stage Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(63;"Paid Weekend";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Student Type"=FILTER(Weekend),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             Reversed=CONST(false),
                                                             Posted=FILTER(true),
                                                             Campus=FIELD("Campus filter"),
                                                             Stage=FIELD("Stage Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(64;"Registered DL";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Student Type"=FILTER("Distance Learning"),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             Status=FIELD(Status),
                                                             Campus=FIELD("Campus filter"),
                                                             Stage=FIELD("Stage Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(65;"Paid DL";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Student Type"=FILTER("Distance Learning"),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             Reversed=CONST(false),
                                                             Posted=FILTER(true),
                                                             Campus=FIELD("Campus filter"),
                                                             Stage=FIELD("Stage Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(20003;"Intake Filter";Code[50])
        {
            FieldClass = FlowFilter;
            TableRelation = Intake.Code;
        }
        field(20004;Semester;Code[20])
        {
            TableRelation = "Programme Semesters".Semester WHERE ("Programme Code"=FIELD("Programme Code"));
        }
        field(20005;"Time Table Stage";Boolean)
        {
        }
        field(20006;"PrePaid PartTime";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             "Student Type"=CONST("Part Time"),
                                                             "Pre Paid"=CONST(true),
                                                             Status=FIELD(Status),
                                                             Reversed=CONST(false),
                                                             Campus=FIELD("Campus filter"),
                                                             "Total Paid1"=FILTER(<'1,000'),
                                                             "Intake Code"=FIELD("INTAKE FILTER")));
            FieldClass = FlowField;
        }
        field(20007;"PrePaid FullTime";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             "Student Type"=CONST("Full Time"),
                                                             "Pre Paid"=CONST(true),
                                                             Status=FIELD(Status),
                                                             Reversed=CONST(false),
                                                             Campus=FIELD("Campus filter"),
                                                             "Total Paid1"=FILTER(<'1,000'),
                                                             "Intake Code"=FIELD("INTAKE FILTER")));
            FieldClass = FlowField;
        }
        field(20008;PrePaid;Integer)
        {
            CalcFormula = Count("Course Registration" WHERE (Programme=FIELD("Programme Code"),
                                                             Stage=FIELD(Code),
                                                             Semester=FIELD("Semester Filter"),
                                                             "Registration Date"=FIELD("Date Filter"),
                                                             "Pre Paid"=CONST(true),
                                                             Status=FIELD(Status),
                                                             Reversed=CONST(false),
                                                             Campus=FIELD("Campus filter"),
                                                             "Total Paid1"=FILTER(<'1,000'),
                                                             "Intake Code"=FIELD("INTAKE FILTER")));
            FieldClass = FlowField;
        }
        field(20009;"Fees Type";Code[20])
        {
            TableRelation = "Fees Types".Code;
        }
        field(50000;"Final Stage";Boolean)
        {
        }
        field(50001;"Next Stage";Code[20])
        {
            TableRelation = "Programme Stages".Code WHERE ("Programme Code"=FIELD("Programme Code"));
        }
        field(50002;"First Year Sem 1";Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Programme Code","Code","Fees Type")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Prog: Record Programme;
}
        

