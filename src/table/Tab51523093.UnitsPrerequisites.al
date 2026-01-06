

table 51523093 "Units Prerequisites"
{

    fields
    {
        field(1; Semester; Code[20])
        {
            Editable = true;
            NotBlank = true;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD(Programme));
        }
        field(2; Programme; Code[20])
        {
            Editable = true;
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(3; Stage; Code[20])
        {
            Editable = true;
            NotBlank = true;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD(Programme));
        }
        field(4; Unit; Code[20])
        {
            Editable = true;
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD(Programme),
                                                          "Stage Code" = FIELD(Stage));
        }
        field(5; "Programme Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
            ValidateTableRelation = true;
        }
        field(6; "Stage Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Programme Filter"));
            ValidateTableRelation = true;
        }
        field(7; "Unit Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD("Programme Filter"),
                                                          "Stage Code" = FIELD("Stage Filter"));
            ValidateTableRelation = true;
        }
        field(8; "Semester Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(9; Prerequisite; Code[20])
        {
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD(Programme),
                                                          "Stage Code" = FIELD(Stage));
        }
        field(10; "Prerequisite Type"; Option)
        {
            OptionCaption = 'Elective,Core';
            OptionMembers = Elective,Core;
        }
    }

    keys
    {
        key(Key1; Programme, Stage, Unit, Prerequisite)
        {
        }
    }

    fieldgroups
    {
    }

    var
        FeeByStage: Record "Fee By Stage";
        FeeByUnit: Record "Fee By Unit";
        NoSeriesMgt: Codeunit "No. Series";
        StudentCharges: Record "Student Charges";
        TotalCost: Decimal;
        StageCharges: Record "Stage Charges";
        NewStudentCharges: Record "New Student Charges";
        RecFound: Boolean;
        CoursePrerequisite: Record "Course Prerequisite";
        Stages: Record "Programme Stages";
        CReg: Record "Course Registration";
        Units: Record "Units/Subjects.";
        StudUnits: Record "Student Units";
        StudUnits2: Record "Student Units";
        TTable2: Record "Time Table";
        Days: Record "Day Of Week";
        Lessons: Record Lessons;
        TTable: Record "Time Table";
        UTaken: Integer;
        UFound: Boolean;
        CourseReg: Record "Course Registration";
        Prog: Record Programme;
        CourseRegistration: Record "Course Registration";
}

