table 51523065 "Units/Subjects."
{
    DrillDownPageID = 51523250;
    LookupPageID = 51523250;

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
            TableRelation = "Programme Stages".Code WHERE ("Programme Code"=FIELD("Programme Code"));
        }
        field(3;"Code";Code[20])
        {
            NotBlank = true;
        }
        field(4;Desription;Text[150])
        {
        }
        field(5;"Credit Hours";Decimal)
        {
        }
        field(6;Amount;Decimal)
        {
        }
        field(7;"G/L Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(8;Department;Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(2));
        }
        field(9;Remarks;Text[150])
        {
        }
        field(10;"Programme Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
        }
        field(11;"Stage Filter";Code[50])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code WHERE ("Programme Code"=FIELD("Programme Filter"));
        }
        field(12;"Unit Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD("Programme Filter"),
                                                          "Stage Code"=FIELD("Stage Filter"));
        }
        field(13;"Semester Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Semesters".Semester WHERE ("Programme Code"=FIELD("Programme Filter"));
        }
        field(14;"Lecture Room Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Lecture Rooms".Code;
        }
        field(15;"Total Income";Decimal)
        {
            CalcFormula = Sum("Student Charges"."Amount Paid" WHERE (Programme=FIELD("Programme Code"),
                                                                     Stage=FIELD("Stage Code"),
                                                                     Unit=FIELD(Code),
                                                                     Semester=FIELD("Semester Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(16;"Students Registered";Integer)
        {
            CalcFormula = Count("Student Units" WHERE (Programme=FIELD("Programme Code"),
                                                       Stage=FIELD("Stage Code"),
                                                       Unit=FIELD(Code),
                                                       Semester=FIELD("Semester Filter"),
                                                       Taken=CONST(true)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(17;"Unit Type";Option)
        {
            OptionCaption = 'Core,Elective,Required';
            OptionMembers = Core,Elective,Required;
        }
        field(18;"Class Filter";Code[20])
        {
            FieldClass = FlowFilter;
            //todo TableRelation = "Class Setups".Code WHERE (Programme=FIELD("Programme Filter"),
            //                                            Stage=FIELD("Stage Filter"));
        }
        field(19;"Student Type";Option)
        {
            OptionCaption = ' ,Full Time,Part Time,Distance Learning,Weekend';
            OptionMembers = " ","Full Time","Part Time","Distance Learning",Weekend;
        }
        field(20;"Day Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Day Of Week".Day;
        }
        field(21;"Unit Class Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units Classes".Code WHERE (Programme=FIELD("Programme Code"),
                                                        Stage=FIELD("Stage Code"));
        }
        field(22;Allocation;Decimal)
        {
            CalcFormula = Sum("Time Table"."No. Of Hours" WHERE (Programme=FIELD("Programme Code"),
                                                                 Stage=FIELD("Stage Code"),
                                                                 Unit=FIELD(Code),
                                                                 "Day of Week"=FIELD("Day Filter"),
                                                                 Period=FIELD("Lesson Filter")));
            FieldClass = FlowField;
        }
        field(23;"Exam Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Exams.Code WHERE ("Programme Code"=FIELD("Programme Filter"),
                                              "Stage Code"=FIELD("Stage Filter"),
                                               Semester=FIELD("Semester Filter"));
        }
        field(24;"Exam Date";Date)
        {
            FieldClass = FlowFilter;
        }
        field(25;Tested;Boolean)
        {
        }
        field(50;Prerequisite;Code[20])
        {
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD("Programme Code"));
        }
        field(51;"Lesson Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Lessons.Code;
        }
        field(52;"Common Unit";Boolean)
        {
        }
        field(53;"No. Units";Decimal)
        {
            DecimalPlaces = 0:0;
            InitValue = 1;
        }
        field(54;"Programme Option";Code[20])
        {
            TableRelation = "Programme Options".Code WHERE ("Programme Code"=FIELD("Programme Code"),
                                                            "Stage Code"=FIELD("Stage Code"));
        }
        field(55;"Reg. ID Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Course Registration"."Reg. Transacton ID" WHERE ("Student No."=FIELD("Student No. Filter"));
        }
        field(56;"Student No. Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Customer."No.";
        }
        field(57;"Total Score";Decimal)
        {
            CalcFormula = Sum("Exam Results".Contribution WHERE ("Reg. Transaction ID"=FIELD("Reg. ID Filter"),
                                                                 "Student No."=FIELD("Student No. Filter"),
                                                                 Programme=FIELD("Programme Code"),
                                                                 Stage=FIELD("Stage Code"),
                                                                 Unit=FIELD("Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(58;"Unit Registered";Integer)
        {
            //todo CalcFormula = Count("Student Units" WHERE ("Reg. Transaction ID"=FIELD("Reg. ID Filter"),
            //                                            "Student No."=FIELD("Student No. Filter"),
            //                                            Programme=FIELD("Programme Code"),
            //                                            Stage=FIELD("Stage Code"),
            //                                            Unit=FIELD("Code"),
            //                                            Taken=CONST(true)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(59;"Re-Sit";Integer)
        {
            CalcFormula = Count("Student Units" WHERE ("Reg. Transacton ID"=FIELD("Reg. ID Filter"),
                                                       "Student No."=FIELD("Student No. Filter"),
                                                       Programme=FIELD("Programme Code"),
                                                       Stage=FIELD("Stage Code"),
                                                       Unit=FIELD(Code),
                                                       Taken=CONST(true),
                                                       "Repeat Unit"=CONST(true)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(60;Audit;Integer)
        {
            CalcFormula = Count("Student Units" WHERE ("Reg. Transacton ID"=FIELD("Reg. ID Filter"),
                                                       "Student No."=FIELD("Student No. Filter"),
                                                       Programme=FIELD("Programme Code"),
                                                       Stage=FIELD("Stage Code"),
                                                       Unit=FIELD(Code),
                                                       Taken=CONST(true),
                                                       Audit=CONST(true)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(61;Submited;Boolean)
        {
        }
        field(62;"Exam Status";Option)
        {
            OptionCaption = ' ,Setting,Moderated,Submision,Typing,Proofreading,Printing,Ready,Collected,Returns (Incidence Form/Checklist/Invigilator Report)';
            OptionMembers = " ",Setting,Moderated,Submision,Typing,Proofreading,Printing,Ready,Collected,"Returns (Incidence Form/Checklist/Invigilator Report)";

            trigger OnValidate()
            begin
                IF GETFILTER("Semester Filter") = '' THEN
                ERROR('You must specify the semester.');

                IF xRec."Exam Status" <> "Exam Status" THEN BEGIN
                StatusC.INIT;
                StatusC."Programme Code":="Programme Code";
                StatusC."Stage Code":="Stage Code";
                StatusC.Code:=Code;
                StatusC."Exam Status":="Exam Status";
                StatusC.Date:=TODAY;
                StatusC."User ID":=USERID;
                StatusC."Programme Option":="Programme Option";
                StatusC.Semester:=GETFILTER("Semester Filter");
                StatusC.Remarks:="Exam Remarks";
                StatusC.INSERT;

                END;
            end;
        }
        field(63;"Printed Copies";Integer)
        {

            trigger OnValidate()
            begin
                IF GETFILTER("Semester Filter") = '' THEN
                ERROR('You must specify the semester.');


                IF xRec."Printed Copies" <> "Printed Copies" THEN BEGIN
                StatusC.INIT;
                StatusC."Programme Code":="Programme Code";
                StatusC."Stage Code":="Stage Code";
                StatusC.Code:=Code;
                StatusC."Exam Status":="Exam Status";
                StatusC.Date:=TODAY;
                StatusC."User ID":=USERID;
                StatusC."Programme Option":="Programme Option";
                StatusC.Semester:=GETFILTER("Semester Filter");
                StatusC.Remarks:='Printed Copies: ' + FORMAT("Printed Copies");
                StatusC.INSERT;

                END;
            end;
        }
        field(64;"Issued Copies";Integer)
        {

            trigger OnValidate()
            begin
                IF GETFILTER("Semester Filter") = '' THEN
                ERROR('You must specify the semester.');

                IF "Issued Copies" > "Printed Copies" THEN
                ERROR('You can not issues more than the printed copies.');

                IF xRec."Issued Copies" <> "Issued Copies" THEN BEGIN
                StatusC.INIT;
                StatusC."Programme Code":="Programme Code";
                StatusC."Stage Code":="Stage Code";
                StatusC.Code:=Code;
                StatusC."Exam Status":="Exam Status";
                StatusC.Date:=TODAY;
                StatusC."User ID":=USERID;
                StatusC."Programme Option":="Programme Option";
                StatusC.Semester:=GETFILTER("Semester Filter");
                StatusC.Remarks:='Issued Copies: ' + FORMAT("Issued Copies");
                StatusC.INSERT;

                END;
            end;
        }
        field(65;"Returned Copies";Integer)
        {

            trigger OnValidate()
            begin
                IF GETFILTER("Semester Filter") = '' THEN
                ERROR('You must specify the semester.');

                IF "Returned Copies" > "Issued Copies" THEN
                ERROR('You can not return more than the issued copies.');

                IF xRec."Returned Copies" <> "Returned Copies" THEN BEGIN
                StatusC.INIT;
                StatusC."Programme Code":="Programme Code";
                StatusC."Stage Code":="Stage Code";
                StatusC.Code:=Code;
                StatusC."Exam Status":="Exam Status";
                StatusC.Date:=TODAY;
                StatusC."User ID":=USERID;
                StatusC."Programme Option":="Programme Option";
                StatusC.Semester:=GETFILTER("Semester Filter");
                StatusC.Remarks:='Returned Copies: ' + FORMAT("Returned Copies");
                StatusC.INSERT;

                END;
            end;
        }
        field(66;"Exam Remarks";Text[100])
        {
        }
        field(67;"Details Count";Integer)
        {
            CalcFormula = Count("Status Change History" WHERE ("Programme Code"=FIELD("Programme Code"),
                                                               "Stage Code"=FIELD("Stage Code"),
                                                               Code=FIELD(Code)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(68;"Not Allocated";Boolean)
        {
        }
        field(69;"Timetable Priority";Integer)
        {
        }
        field(70;"Normal Slots";Integer)
        {
        }
        field(71;"Lab Slots";Integer)
        {
        }
        field(72;"Slots Varience";Integer)
        {
        }
        field(73;"Time Table";Boolean)
        {
        }
        field(74;"Exam Not Allocated";Boolean)
        {
        }
        field(75;"Exam Slots Varience";Integer)
        {
        }
        field(80;Show;Boolean)
        {
        }
        field(81;"Exam Body";Code[20])
        {
        }
        field(82;Group;Code[20])
        {
        }
        field(83;"Maximum Capacity";Integer)
        {
        }
        field(84;"Minimum Capacity";Integer)
        {
        }
        field(85;"Credit Days";Integer)
        {
        }
        field(86;"Full Time Students";Integer)
        {
            CalcFormula = Count("Student Units" WHERE (Unit=FIELD(Code),
                                                       "Course Student Type"=CONST("Full Time"),
                                                       Programme=FIELD("Programme Code"),
                                                       Semester=FIELD("Semester Filter"),
                                                       Taken=CONST(true),
                                                       "Campus Code"=FIELD("Campus Filter")));
            FieldClass = FlowField;
        }
        field(87;"Part Time Students";Integer)
        {
            CalcFormula = Count("Student Units" WHERE (Unit=FIELD(Code),
                                                       "Course Student Type"=CONST("Part Time"),
                                                       Programme=FIELD("Programme Code"),
                                                       Semester=FIELD("Semester Filter"),
                                                       Taken=CONST(true),
                                                       "Campus Code"=FIELD("Campus Filter")));
            FieldClass = FlowField;
        }
        field(88;"Weekend Students";Integer)
        {
            CalcFormula = Count("Student Units" WHERE (Unit=FIELD(Code),
                                                       "Course Student Type"=CONST(Weekend),
                                                       Programme=FIELD("Programme Code"),
                                                       Semester=FIELD("Semester Filter"),
                                                       Taken=CONST(true),
                                                       "Campus Code"=FIELD("Campus Filter")));
            FieldClass = FlowField;
        }
        field(89;"Registered Students";Integer)
        {
            CalcFormula = Count("Student Units" WHERE (Unit=FIELD(Code),
                                                       Programme=FIELD("Programme Code"),
                                                       Semester=FIELD("Semester Filter"),
                                                       Taken=CONST(true),
                                                       "Campus Code"=FIELD("Campus Filter")));
            FieldClass = FlowField;
        }
        field(90;"Campus Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(91;"Student Type Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Student Types".Code;
        }
        field(92;"Student Type Filter2";Option)
        {
            FieldClass = FlowFilter;
            OptionCaption = 'Full Time,Part Time,Distance Learning,Weekend';
            OptionMembers = "Full Time","Part Time","Distance Learning",Weekend;
        }
        field(93;"Project Unit";Boolean)
        {
        }
        field(94;"Attachment Unit";Boolean)
        {
        }
        field(95;"Select Supervisor on Portal";Boolean)
        {
        }
        field(96;"Year of Study";Integer)
        {
        }
        field(97;"First Sem Unit";Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Programme Code","Stage Code","Code","Programme Option")
        {
        }
        key(Key2;"Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Code",Desription,"Programme Code","Stage Code")
        {
        }
    }

    var
        StatusC: Record "51523060";
}

