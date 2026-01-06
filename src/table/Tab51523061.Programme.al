

table 51523061 Programme
{
    DrillDownPageID = "Programmes List";
    LookupPageID = "Programmes List";

    fields
    {
        field(1; "Code"; Code[50])
        {
            Caption = 'Programme';
            NotBlank = true;
        }
        field(2; Description; Text[200])
        {
        }
        field(3; "Minimum Capacity"; Decimal)
        {
        }
        field(4; "Maximum Capacity"; Decimal)
        {
        }
        field(5; "Billing By"; Option)
        {
            OptionMembers = "By Stage",Subject,Both;
        }
        field(6; "Total Income"; Decimal)
        {
            CalcFormula = Sum("Student Charges"."Amount Paid" WHERE(Programme = FIELD("Code"))); //,Semester = FIELD("Semester Filter"), Date = FIELD("Date Filter")
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Student Registered"; Integer)
        {
            //CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code), Stage = FIELD("Stage Filter"), Semester = FIELD("Semester Filter"),"Registration Date" = FIELD("Date Filter"), Status = FIELD(Status),Reversed = CONST(false),"Stud Exist" = FILTER(<> 0)));
            Editable = false;
            //FieldClass = FlowField;
        }
        field(8; "Semester Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Semester.Code;
        }
        field(9; Registered; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Stage = FIELD("Stage Filter"),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             Status = FIELD("Status Filter"),
                                                             Campus = FIELD("Campus Filter"),
                                                             "Intake Code" = FIELD("Intake Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; Paid; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             "Total Paid1" = FILTER(> 1000),
                                                             Reversed = CONST(false),
                                                             Campus = FIELD("Campus Filter"),
                                                             Stage = FIELD("Stage Filter"),
                                                             Stage = FILTER(<> ''),
                                                             "Intake Code" = FIELD("Intake Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Registered Part Time"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Student Type" = FILTER("Part Time"),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             Status = FIELD(Status),
                                                             Campus = FIELD("Campus Filter"),
                                                             Stage = FIELD("Stage Filter"),
                                                             "Intake Code" = FIELD("Intake Filter"),
                                                             Reversed = CONST(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Paid Part Time"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Student Type" = FILTER("Part Time"),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             Reversed = CONST(false),
                                                             Posted = FILTER(true),
                                                             Campus = FIELD("Campus Filter"),
                                                             Stage = FIELD("Stage Filter"),
                                                             "Intake Code" = FIELD("Intake Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Registered Full Time"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Stage = FIELD("Stage Filter"),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Student Type" = CONST("Full Time"),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             Status = FIELD(Status),
                                                             Campus = FIELD("Campus Filter"),
                                                             "Intake Code" = FIELD("Intake Filter"),
                                                             Reversed = CONST(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Paid Full Time"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Student Type" = FILTER("Full Time"),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             Reversed = FILTER(false),
                                                             Posted = FILTER(true),
                                                             Campus = FIELD("Campus Filter"),
                                                             Stage = FIELD("Stage Filter"),
                                                             "Intake Code" = FIELD("Intake Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(16; Department; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(17; Budget; Integer)
        {
        }
        field(18; "Full Time Budget"; Decimal)
        {
            CalcFormula = Sum("Programme Stages"."Full Time Budget" WHERE("Programme Code" = FIELD(Code)));
            DecimalPlaces = 0 : 0;
            FieldClass = FlowField;
        }
        field(19; "Part Time Budget"; Decimal)
        {
            CalcFormula = Sum("Programme Stages"."Part Time Budget" WHERE("Programme Code" = FIELD(Code)));
            DecimalPlaces = 0 : 0;
            FieldClass = FlowField;
        }
        field(20; Status; Option)
        {
            FieldClass = FlowFilter;
            OptionMembers = " ",Registration,Current,Alluminae,Dropped;
        }
        field(21; "Total Income (Rcpt)"; Decimal)
        {
            CalcFormula = Sum("Receipt Items".Amount WHERE(Programme = FIELD(Code),
                                                            Date = FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(22; "Total Billing"; Decimal)
        {
            CalcFormula = Sum("Student Charges".Amount WHERE(Programme = FIELD(Code),
                                                              Semester = FIELD("Semester Filter"),
                                                              Date = FIELD("Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; Priority; Option)
        {
            OptionCaption = '1,2';
            OptionMembers = "1","2";
        }
        field(24; "Stage Filter"; Code[100])
        {
            Caption = '"Stage Filter"';
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD(Code));
        }
        field(25; Faculty; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('FACULTY'));
        }
        field(26; "Last KSPS No"; Code[20])
        {
        }
        field(27; "Mandatory Units"; Integer)
        {
        }
        field(28; "Base Date"; Date)
        {
        }
        field(29; "Grace Period"; DateFormula)
        {
        }
        field(30; "Student Type Filter"; Code[100])
        {
            FieldClass = FlowFilter;

        }
        field(31; "Min No. of Courses"; Integer)
        {
        }
        field(32; "Max No. of Courses"; Integer)
        {
        }
        field(33; Category; Option)
        {
            OptionCaption = ' ,Diploma,Certificate,Postgraduate,Course List';
            OptionMembers = " ",Diploma,Certificate,Postgraduate,"Course List";
        }
        field(34; "Unit Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD(Code),
                                                          "Stage Code" = FIELD("Stage Filter"));
        }
        field(35; "Min Pass Units"; Integer)
        {
        }
        field(36; "Time Table"; Boolean)
        {

            trigger OnValidate()
            begin
                Units.RESET;
                /* Units.SETRANGE(Units."Programme Code", Code);
                IF Units.FIND('-') THEN BEGIN
                    Units.MODIFYALL(Units."Time Table", "Time Table");

                END; *///todo
            end;
        }
        field(37; "Status Filter"; Option)
        {
            FieldClass = FlowFilter;
            OptionCaption = 'Registration,Current,Alluminae,Dropped Out,Differed,Suspended,Expulsion,Discontinued,Deferred,Deceased,Transferred';
            OptionMembers = Registration,Current,Alluminae,"Dropped Out",Differed,Suspended,Expulsion,Discontinued,Deferred,Deceased,Transferred;
        }
        field(38; "Minimum Grade"; Code[20])
        {
            TableRelation = "Application Setup Grade".Code;

            trigger OnValidate()
            begin
                IF GradeSetup.GET("Minimum Grade") THEN BEGIN
                    "Minimum Points" := GradeSetup.Points
                END;
            end;
        }
        field(39; "Minimum Points"; Decimal)
        {
        }
        field(40; "Course ID"; Code[20])
        {
        }
        field(41; "Experience Qualification"; Boolean)
        {
            Description = 'Used in determing wether the to use Work Experience or Minimum points';
        }
        field(42; "Minimum Work Experience(Years)"; Decimal)
        {
        }
        field(43; "Total Applicants"; Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE("First Choice Course" = FIELD(Code),
                                                                 Cohort = FIELD("Intake Filter"),
                                                                 "Academic Year" = FIELD("Academic Year Filter")));
            FieldClass = FlowField;
        }
        field(44; "Interview Qualified Applicants"; Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE("First Choice Course" = FIELD(Code),
                                                                "Qualify For Interview" = CONST(true),
                                                                 Cohort = FIELD("Intake Filter"),
                                                                 "Academic Year" = FIELD("Academic Year Filter")));
            FieldClass = FlowField;
        }
        field(45; "Int Not Qualified Applicants"; Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE("First Choice Course" = FIELD(Code),
                                                                 "Qualify For Interview" = CONST(false),
                                                                 Cohort = FIELD("Intake Filter"),
                                                                 "Academic Year" = FIELD("Academic Year Filter")));
            FieldClass = FlowField;
        }
        field(46; Interviewed; Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE("First Choice Course" = FIELD(Code),
                                                                 "Qualify For Interview" = CONST(true),
                                                                 "Total Interview Marks" = FILTER(<> 0),
                                                                 "Academic Year" = FIELD("Academic Year Filter"),
                                                                 Cohort = FIELD("Intake Filter")));
            FieldClass = FlowField;
        }
        field(47; "Taken Applicants"; Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE("First Choice Course" = FIELD(Code),
                                                                "Admitted Status" = CONST("Admissible Direct Entry"),
                                                                 "Academic Year" = FIELD("Academic Year Filter"),
                                                                 Cohort = FIELD("Intake Filter")));
            FieldClass = FlowField;
        }
        field(48; "Male Applicants"; Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE("First Choice Course" = FIELD(Code),
                                                                 Campus = FIELD("Campus Filter"),
                                                                 Cohort = FIELD("Intake Filter"),
                                                                 "Admitted To Stage" = FIELD("Stage Filter"),
                                                                 Gender = FILTER(Male)));
            FieldClass = FlowField;
        }
        field(49; "Female Applicants"; Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE("First Choice Course" = FIELD(Code),
                                                                 Campus = FIELD("Campus Filter"),
                                                                 Cohort = FIELD("Intake Filter"),
                                                                 "Admitted To Stage" = FIELD("Stage Filter"),
                                                                 Gender = FILTER(Female)));
            FieldClass = FlowField;
        }
        field(50; "Intake Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Intake.Code;
        }
        field(51; "Academic Year Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Academic Year".Code;
        }
        field(52; "KCAU Programme"; Boolean)
        {
        }
        field(53; "Programme Category"; Code[20])
        {
            TableRelation = "Programme Categories".Code;
        }
        field(54; LastPrefix; Code[20])
        {
        }
        field(55; "Charge Penalty"; Boolean)
        {
        }
        field(56; "Exempt Application Fee"; Boolean)
        {
        }
        field(57; "Programme Level"; Option)
        {
            NotBlank = true;
            OptionCaption = ' ,Certificate,Diploma,Advance Diploma,Degree,Masters,PHD';
            OptionMembers = " ",Certificate,Diploma,"Advance Diploma",Degree,Masters,PHD;
        }
        field(58; "Campus Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(59; "Grace Period Days"; Integer)
        {
        }
        field(60; "Programme Select"; Boolean)
        {
        }
        field(61; Progresive; Boolean)
        {
        }
        field(62; "Registered Weekend"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Student Type" = FILTER(Weekend),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             Status = FIELD(Status),
                                                             Reversed = CONST(false),
                                                             Campus = FIELD("Campus Filter"),
                                                             Stage = FIELD("Stage Filter"),
                                                             "Intake Code" = FIELD("Intake Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(63; "Paid Weekend"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Student Type" = FILTER(Weekend),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             Reversed = CONST(false),
                                                             Posted = FILTER(true),
                                                             Campus = FIELD("Campus Filter"),
                                                             Stage = FIELD("Stage Filter"),
                                                             "Intake Code" = FIELD("Intake Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(64; "Registered DL"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Student Type" = FILTER("Distance Learning"),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             Status = FIELD(Status),
                                                             Campus = FIELD("Campus Filter"),
                                                             Stage = FIELD("Stage Filter"),
                                                             "Intake Code" = FIELD("Intake Filter"),
                                                             Reversed = CONST(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(65; "Paid DL"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Student Type" = FILTER("Distance Learning"),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             Reversed = CONST(false),
                                                             Posted = FILTER(true),
                                                             Campus = FIELD("Campus Filter"),
                                                             Stage = FIELD("Stage Filter"),
                                                             "Intake Code" = FIELD("Intake Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(20006; "PrePaid PartTime"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             "Pre Paid" = CONST(true),
                                                             Reversed = CONST(false),
                                                             Campus = FIELD("Campus Filter"),
                                                             Stage = FIELD("Stage Filter"),
                                                             Stage = FILTER(<> ''),
                                                             "Student Type" = CONST("Part Time"),
                                                             "Total Paid1" = FILTER(< 1000),
                                                             "Intake Code" = FIELD("Intake Filter")));
            FieldClass = FlowField;
        }
        field(20007; "PrePaid FullTime"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             "Pre Paid" = CONST(true),
                                                             Reversed = CONST(false),
                                                             Campus = FIELD("Campus Filter"),
                                                             Stage = FIELD("Stage Filter"),
                                                             Stage = FILTER(<> ''),
                                                             "Student Type" = CONST("Full Time"),
                                                             "Total Paid1" = FILTER(< 1000),
                                                             "Intake Code" = FIELD("Intake Filter")));
            FieldClass = FlowField;
        }
        field(20008; PrePaid; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD(Code),
                                                             Semester = FIELD("Semester Filter"),
                                                             "Registration Date" = FIELD("Date Filter"),
                                                             "Pre Paid" = CONST(true),
                                                             Reversed = CONST(false),
                                                             Campus = FIELD("Campus Filter"),
                                                             Stage = FIELD("Stage Filter"),
                                                             Stage = FILTER(<> ''),
                                                             "Total Paid1" = FILTER(< 1000),
                                                             "Intake Code" = FIELD("Intake Filter")));
            FieldClass = FlowField;
        }
        field(20009; Select; Boolean)
        {
        }
        field(20010; "Student Type"; Option)
        {
            OptionCaption = 'Full Time,"Part Time",Distance Learning,Weekend';
            OptionMembers = "Full Time","Part Time","Distance Learning",Weekend;
        }
        field(20011; "Minimum Graduation Units"; Integer)
        {
        }
        field(20012; "Min. Core Units"; Integer)
        {
        }
        field(20013; "Min. Elective Units"; Integer)
        {
        }
        field(20014; "Exam Category"; Code[20])
        {
            TableRelation = "Exam Category".Code;
        }
        field(20015; "Total Applied"; Integer)
        {
            CalcFormula = Count("Application Form Header" WHERE("First Choice Course" = FIELD(Code),
            Campus = FIELD("Campus Filter"),
                                                                 Cohort = FIELD("Intake Filter"),
                                                                 "Admitted To Stage" = FIELD("Stage Filter")));
            FieldClass = FlowField;
        }
        field(20016; "Total Admitted"; Integer)
        {
            CalcFormula = Count("Admission Form Header" WHERE("Degree Admitted To" = FIELD(Code),
                                                               Campus = FIELD("Campus Filter"),
                                                               Cohorts = FIELD("Intake Filter"),
                                                               "Stage Admitted To" = FIELD("Stage Filter")));
            FieldClass = FlowField;
        }
        field(20017; "Exam Department"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('DEPARTMENT'));
        }
        field(50000; "Credit Hrs"; Integer)
        {
        }
        field(50001; "Helb Codes"; Code[20])
        {
        }
        field(50002; "Contact Hours"; Integer)
        {
        }
        field(50003; "Min No. of Courses_ERP"; Integer)
        {
        }
        field(50004; "Max No. of Courses_ERP"; Integer)
        {
        }
        field(50005; "Old Exam Category"; Code[20])
        {
            TableRelation = "Exam Category".Code;
        }
        field(50006; "Min No. of Courses_GSS"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Max No. of Courses_GSS"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Faculty Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = FILTER(4));
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Units: Record "GPA Results";
        GradeSetup: Record "Application Setup Grade";
}

