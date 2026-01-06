table 51523085 "Lecturers Units"
{

    fields
    {
        field(1;Lecturer;Code[30])
        {
            NotBlank = true;
            TableRelation = "HR Employee"."No.";
        }
        field(2;Programme;Code[20])
        {
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(3;Stage;Code[20])
        {
            NotBlank = true;
            TableRelation = "Programme Stages".Code WHERE ("Programme Code"=FIELD(Programme));
        }
        field(4;Unit;Code[20])
        {
            NotBlank = true;
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD(Programme),
                                                          "Stage Code"=FIELD(Stage));
        }
        field(5;Semester;Code[20])
        {
            NotBlank = true;
            TableRelation = Semester;
        }
        field(6;Remarks;Text[200])
        {
        }
        field(7;"No. Of Hours";Decimal)
        {
            CalcFormula = Sum("Actual Time Table".Hours WHERE (Programme=FIELD(Programme),
                                                               Stage=FIELD(Stage),
                                                               Unit=FIELD(Unit),
                                                               Semester=FIELD(Semester),
                                                               Done=CONST(true)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(8;"No. Of Hours Contracted";Decimal)
        {
        }
        field(9;"Available From";Time)
        {
        }
        field(10;"Available To";Time)
        {
        }
        field(11;"Time Table Hours";Decimal)
        {
            CalcFormula = Sum("Time Table"."No. Of Hours" WHERE (Programme=FIELD(Programme),
                                                                 Stage=FIELD(Stage),
                                                                 Unit=FIELD(Unit),
                                                                 Semester=FIELD(Semester)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(12;"Minimum Contracted";Decimal)
        {
        }
        field(13;Class;Code[20])
        {
           //todo TableRelation = "Class Setups".Code WHERE (Programme=FIELD(Programme),
                                          //             Stage=FIELD(Stage));
        }
        field(14;"Unit Class";Code[20])
        {
        }
        field(15;"Full Time/Part Time";Option)
        {
            OptionCaption = 'Full Time,Part Time,Weekend,Distance Learning';
            OptionMembers = "Full Time","Part Time",Weekend,"Distance Learning";
        }
        field(16;Allocation;Decimal)
        {
            CalcFormula = Sum("Time Table"."No. Of Hours" WHERE (Programme=FIELD(Programme),
                                                                 Stage=FIELD(Stage),
                                                                 Unit=FIELD(Unit),
                                                                 Semester=FIELD(Semester),
                                                                 "Unit Class"=FIELD("Unit Class")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50000;"Results Count";Integer)
        {
            CalcFormula = Count("Exam Results" WHERE (Programme=FIELD(Programme),
                                                      Stage=FIELD(Stage),
                                                      Unit=FIELD(Unit),
                                                      Semester=FIELD(Semester),
                                                      ExamType=FIELD("Exam Type Filter"),
                                                      UserID=FIELD(Lecturer)));
            FieldClass = FlowField;
        }
        field(50001;"Students Count";Integer)
        {
            CalcFormula = Count("Student Units" WHERE (Programme=FIELD(Programme),
                                                       Semester=FIELD(Semester),
                                                       Unit=FIELD(Unit),
                                                       Stage=FIELD(Stage)));
            FieldClass = FlowField;
        }
        field(50002;"Exam Type Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Exams Setup".Code;
        }
        field(50003;"Unit Name";Text[100])
        {
            CalcFormula = Lookup("Units/Subjects".Desription WHERE ("Programme Code"=FIELD(Programme),
                                                                  "Stage Code"=FIELD(Stage),
                                                                  Code=FIELD(Unit)));
            FieldClass = FlowField;
        }
        field(50004;"Lecturer Name";Text[100])
        {
            CalcFormula = Lookup("HR Employee"."First Name" WHERE ("No."=FIELD(Lecturer)));
            FieldClass = FlowField;
        }
        field(50005;"Can Edit";Boolean)
        {
        }
        field(50006;Supplimentary;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;Programme,Stage,Unit,Semester,Lecturer)
        {
        }
        key(Key2;Lecturer)
        {
        }
    }

    fieldgroups
    {
    }
}

