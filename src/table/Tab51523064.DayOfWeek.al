
table 51523064 "Day Of Week"
{

    fields
    {
        field(1; Day; Code[20])
        {
            NotBlank = true;
        }
        field(2; "Start Time"; Time)
        {
        }
        field(3; "End Time"; Time)
        {
        }
        field(4; Remarks; Text[200])
        {
        }
        field(5; Hours; Decimal)
        {
        }
        field(6; "No."; Integer)
        {
        }
        field(7; "Programme Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
        }
        field(8; "Stage Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(9; "Unit Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units/Subjects".Code WHERE("Programme Code" = FIELD("Programme Filter"),
                                                       "Stage Code" = FIELD("Stage Filter"));
        }
        field(10; "Semester Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(11; "Lecture Room Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Lecture Rooms".Code;
        }
        field(12; "Class Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Course Classes".Code WHERE(Programme = FIELD("Programme Filter"),
                                                         Stage = FIELD("Stage Filter"));
        }
        field(13; "Student Type"; Option)
        {
            FieldClass = FlowFilter;
            OptionCaption = ' ,Full Time,Part Time,Distance Learning';
            OptionMembers = " ","Full Time","Part Time","Distance Learning";
        }
        field(14; "Lecturer Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "HR Employee"."No." WHERE(Lecturer = CONST(true));
        }
        field(15; "Unit Class Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units Classes".Code WHERE(Programme = FIELD("Programme Filter"),
                                                        Stage = FIELD("Stage Filter"),
                                                        Unit = FIELD("Unit Class Filter"));
        }
        field(16;"Exam Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Exams.Code WHERE ("Programme Code"=FIELD("Programme Filter"),
                                              "Stage Code"=FIELD("Stage Filter"),
                                              Semester=FIELD("Semester Filter"));
        }
        field(17;"Department Filter";Code[20])
        {
        }
        field(18;Exams;Boolean)
        {
        }
        field(19;"Exam No.";Integer)
        {
        }
    }

    keys
    {
        key(Key1;"No.",Day)
        {
        }
    }

    fieldgroups
    {
    }
}

