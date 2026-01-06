

table 51523090 "Student Units"
{
    DrillDownPageID = 51523028;
    LookupPageID = 51523028;

    fields
    {
        field(1; "Reg. Transacton ID"; Code[20])
        {
            Editable = false;
        }
        field(2; "Student No."; Code[20])
        {
            Editable = false;
            NotBlank = false;
            TableRelation = Customer."No." WHERE("Customer Type" = FILTER(Student));
        }
        field(3; Semester; Code[20])
        {
            Editable = true;
            NotBlank = false;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD(Programme));
        }
        field(4; Programme; Code[20])
        {
            Editable = true;
            TableRelation = Programme.Code;

            trigger OnValidate()
            begin
                CReg.RESET;
                CReg.SETRANGE(CReg."Student No.", "Student No.");
                IF CReg.FIND('+') THEN BEGIN
                    //"Reg. Transacton ID":=CReg."Reg. Transacton ID"; //commented 8/28/2018
                    //Programme:=CReg.Programme;
                    //Stage:=CReg.Stage;
                    Semester := CReg.Semester;


                END;
            end;
        }
        field(5; "Register for"; Option)
        {
            Editable = false;
            NotBlank = false;
            OptionCaption = 'Stage,Unit/Subject';
            OptionMembers = Stage,"Unit/Subject";
        }
        field(6; Stage; Code[20])
        {
            Editable = true;
            NotBlank = false;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD(Programme));
        }
        field(7; Unit; Code[20])
        {
            Editable = true;
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD(Programme),
                                                          "Stage Code" = FIELD(Stage));

            trigger OnValidate()
            begin

                UnitsS.RESET;
                UnitsS.SETRANGE(UnitsS."Programme Code", Programme);
                UnitsS.SETRANGE(UnitsS.Code, Unit);
                IF UnitsS.FIND('-') THEN BEGIN
                    "Unit CF" := UnitsS."No. Units";
                    /*
                    CReg.RESET;
                    CReg.SETRANGE(CReg."Reg. Transacton ID","Reg. Transacton ID");
                    IF CReg.FIND('-') THEN BEGIN
                    IF CReg.Programme <> Programme THEN BEGIN
                    IF UnitsS."Common Unit" = FALSE THEN
                    ERROR('You cannot select a unit from another programme with is not a common unit.')
                    END;
                    END;
                    */

                    "Unit Stage" := UnitsS."Stage Code";
                END;

                StudUnits.RESET;
                StudUnits.SETRANGE(StudUnits."Student No.", "Student No.");
                StudUnits.SETRANGE(StudUnits.Semester, Semester);
                StudUnits.SETRANGE(StudUnits.Unit, Unit);
                StudUnits.SETRANGE(StudUnits.Failed, FALSE);
                IF StudUnits.COUNT > 1 THEN ERROR('Please note that you cannot register for the same unit twice unless one is marked as failed!');

                StudExempt.RESET;
                StudExempt.SETRANGE(StudExempt.Programme, Programme);
                StudExempt.SETRANGE(StudExempt.Unit, Unit);
                StudExempt.SETRANGE(StudExempt."Student No.", "Student No.");
                IF StudExempt.FIND('-') THEN ERROR('Please note that the selected unit has been exempted');

            end;
        }
        field(8; "Programme Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
        }
        field(9; "Stage Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(10; "Unit Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD("Programme Filter"),
                                                          "Stage Code" = FIELD("Stage Filter"));
        }
        field(11; "Semester Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(12; "Unit Type"; Option)
        {
            Editable = false;
            OptionCaption = 'Mandatory,Optional';
            OptionMembers = Mandatory,Optional;
        }
        field(13; Taken; Boolean)
        {

            trigger OnValidate()
            begin
                IF Taken = FALSE THEN BEGIN
                    IF UserRec.GET(USERID) THEN BEGIN
                        //TODO IF UserRec."Allow adding/dropping of Units" = FALSE THEN
                        //ERROR('You dont have the right to drop the unit');
                    END;
                END;


                Cust.GET("Student No.");
                Cust.TESTFIELD(Cust."Global Dimension 1 Code");
                TESTFIELD(Programme);


                UTaken := 0;
                UFound := FALSE;

                //Check no of units
                CourseReg.RESET;
                CourseReg.SETRANGE(CourseReg."Reg. Transacton ID", "Reg. Transacton ID");
                IF CourseReg.FIND('-') THEN BEGIN
                    CourseReg.CALCFIELDS(CourseReg."Units Taken");
                    IF Prog.GET(CourseReg.Programme) THEN BEGIN


                        IF NOT (USERID IN ['KCAU\Portal']) THEN BEGIN
                            IF Prog."Max No. of Courses_ERP" > 0 THEN BEGIN
                                //IF "Units Taken" > Programmes."Max No. of Courses_ERP" THEN
                                IF CourseReg."Units Taken" > (Prog."Max No. of Courses_ERP" - 1) THEN
                                    ERROR('Student must register for a maximum of %1 course.', Prog."Max No. of Courses_ERP")
                            END;
                        END;


                        IF (USERID IN ['KCAU\Portal']) THEN BEGIN
                            IF Prog."Max No. of Courses" > 0 THEN BEGIN
                                IF CourseReg."Units Taken" > (Prog."Max No. of Courses" - 1) THEN
                                    ERROR('You cannot register for more than %1 units', Prog."Max No. of Courses");
                            END;
                        END;

                        //JK

                    END;
                END;
                // Reversing/Billing the Units
                //IF Taken=FALSE THEN BEGIN
                CourseReg.RESET;
                CourseReg.SETRANGE(CourseReg."Student No.", "Student No.");
                CourseReg.SETRANGE(CourseReg."Reg. Transacton ID", "Reg. Transacton ID");
                IF CourseReg.FIND('-') THEN BEGIN
                    IF CourseReg.Posted = TRUE THEN BEGIN
                        IF UserRec.GET(USERID) THEN
                            IF UserRec."User ID" <> 'KCAU\PORTAL' THEN BEGIN
                                IF CONFIRM('Do you want to Bill/Reverse the Billing for the Selected Unit?') THEN BEGIN
                                    ;

                                    FeeByStage.RESET;
                                    FeeByStage.SETRANGE(FeeByStage."Programme Code", Programme);
                                    FeeByStage.SETRANGE(FeeByStage."Stage Code", Stage);
                                    FeeByStage.SETRANGE(FeeByStage."Settlemet Type", CourseReg."Settlement Type");
                                    FeeByStage.SETRANGE(FeeByStage.Semester, Semester);
                                    FeeByStage.SETRANGE(FeeByStage."Student Type", CourseReg."Student Type");
                                    IF FeeByStage.FIND('-') THEN BEGIN

                                        GenJnl.RESET;
                                        GenJnl.SETRANGE("Journal Template Name", 'SALES');
                                        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                                        GenJnl.DELETEALL;

                                        GenSetup.GET();
                                        GenJnl.INIT;
                                        GenJnl."Line No." := GenJnl."Line No." + 10000;
                                        GenJnl."Posting Date" := TODAY;
                                        GenJnl."Document No." := "Reg. Transacton ID";
                                        //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                                        GenJnl.VALIDATE(GenJnl."Document No.");
                                        GenJnl."Journal Template Name" := 'SALES';
                                        GenJnl."Journal Batch Name" := 'STUD PAY';
                                        IF Taken = FALSE THEN BEGIN
                                            GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                                            GenJnl."Account No." := GenSetup."Pre-Payment Account";
                                            GenJnl.Amount := FeeByStage."Break Down"; // Drop Unit
                                            GenJnl.Description := 'Unit Dropping';
                                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::Customer;
                                            GenJnl."Bal. Account No." := "Student No.";

                                        END ELSE BEGIN
                                            GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                                            GenJnl."Account No." := "Student No.";
                                            GenJnl.Amount := FeeByStage."Break Down"; // Add Unit
                                            GenJnl.Description := 'Unit Addition Fees';
                                            GenJnl."Bal. Account No." := GenSetup."Pre-Payment Account";
                                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                                        END;
                                        //GenJnl.VALIDATE(GenJnl."Account No.");
                                        GenJnl.VALIDATE(GenJnl.Amount);

                                        //TODOGenJnl."Reg. ID" := "Reg. Transacton ID";
                                        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                                        IF Cust.GET("Student No.") THEN
                                            GenJnl."Shortcut Dimension 1 Code" := Cust."Global Dimension 1 Code";
                                        GenJnl."Shortcut Dimension 2 Code" := Programme;
                                        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                                        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");

                                        GenJnl.INSERT;

                                        GenJnl.SETRANGE("Journal Template Name", 'SALES');
                                        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                                        IF GenJnl.FIND('-') THEN BEGIN
                                            //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl)
                                            REPEAT
                                                GLPosting.RUN(GenJnl);
                                            UNTIL GenJnl.NEXT = 0;
                                        END;

                                    END ELSE BEGIN
                                        ERROR('There is No Fees Stracture for ' + Programme + ' ' + Stage)
                                    END;

                                END;
                            END;
                    END;
                END;


                //Check no of units


                //BKK
                Unitpreq.SETRANGE(Unitpreq.Programme, Programme);
                Unitpreq.SETRANGE(Unitpreq.Stage, Stage);
                Unitpreq.SETRANGE(Unitpreq.Unit, Unit);
                Unitpreq.SETRANGE(Unitpreq.Prerequisite, Unit);
                Unitpreq.SETRANGE(Unitpreq."Prerequisite Type", Unitpreq."Prerequisite Type"::Core);
                IF Unitpreq.FIND('-') THEN BEGIN
                    StudUnits.RESET;
                    StudUnits.SETRANGE(StudUnits."Student No.", "Student No.");
                    StudUnits.SETRANGE(StudUnits.Unit, Unitpreq.Prerequisite);
                    StudUnits.SETRANGE(StudUnits.Taken, TRUE);
                    IF StudUnits.FIND('-') = FALSE THEN
                        ERROR('Student must do the prerequisite unit %1.', UnitsS.Prerequisite);

                END;
                //END;

                //Check if timetabled.
                EXIT;
                /////////////////////
                UTaken := 0;
                UFound := FALSE;
                TTable.RESET;
                TTable.SETRANGE(TTable.Programme, Programme);
                //TTable.SETRANGE(TTable.Stage,Stage);
                TTable.SETRANGE(TTable.Unit, Unit);
                TTable.SETRANGE(TTable.Semester, Semester);
                IF TTable.FIND('-') THEN BEGIN
                    //Check TT Conflict

                    Days.RESET;
                    IF Days.FIND('-') THEN BEGIN
                        REPEAT

                            Lessons.RESET;
                            IF Lessons.FIND('-') THEN BEGIN
                                REPEAT

                                    TTable2.RESET;
                                    TTable2.SETRANGE(TTable2.Released, FALSE);
                                    TTable2.SETRANGE(TTable2.Programme, Programme);
                                    //TTable2.SETRANGE(TTable2.Stage,Stage);
                                    TTable2.SETRANGE(TTable2.Semester, Semester);
                                    TTable2.SETRANGE(TTable2."Day of Week", Days.Day);
                                    TTable2.SETRANGE(TTable2.Period, Lessons.Code);
                                    IF TTable2.FIND('-') THEN BEGIN
                                        //MESSAGE('%1',TTable2.COUNT);
                                        IF TTable2.COUNT > 1 THEN BEGIN
                                            REPEAT
                                                StudUnits.RESET;
                                                StudUnits.SETRANGE(StudUnits."Student No.", "Student No.");
                                                StudUnits.SETRANGE(StudUnits.Taken, TRUE);
                                                StudUnits.SETRANGE(StudUnits."Reg. Transacton ID", "Reg. Transacton ID");
                                                StudUnits.SETRANGE(StudUnits.Unit, TTable2.Unit);
                                                IF StudUnits.FIND('-') THEN BEGIN
                                                    UTaken := UTaken + 1;

                                                END;


                                                IF TTable2.Unit = Unit THEN
                                                    UFound := TRUE;

                                            UNTIL TTable2.NEXT = 0;

                                            IF (UFound = TRUE) AND (UTaken > 0) THEN
                                                ERROR('This will cause a student time table conflict on %1 - %2', Days.Day, Lessons.Code);

                                        END;
                                    END;
                                UNTIL Lessons.NEXT = 0;
                            END;


                        UNTIL Days.NEXT = 0;
                    END;

                    Remarks := '';
                END ELSE
                    Remarks := 'Not timetabled.';
            end;
        }
        field(14; "Student Type Filter"; Option)
        {
            FieldClass = FlowFilter;
            OptionCaption = ' ,FULL TIME,PART TIME';
            OptionMembers = " ","FULL TIME","PART TIME";
            TableRelation = "Course Registration"."Student Type";
        }
        field(15; "Category Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Exam Category".Code;

            trigger OnValidate()
            begin
                IF ExamSetup.GET("Category Filter") THEN
                    IF ExamSetup.FIND('-') THEN
                        "Programme Level" := ExamSetup."Programme Level";
            end;
        }
        field(16; UnitCount; Integer)
        {
            CalcFormula = Count("Student Units" WHERE(Programme = FIELD(Programme),
                                                       Stage = FIELD(Stage),
                                                       Semester = FIELD(Semester),
                                                       Unit = FIELD(Unit)));
            FieldClass = FlowField;
        }
        field(17; "Total Score"; Decimal)
        {
            CalcFormula = Sum("Exam Results".Score WHERE("Student No." = FIELD("Student No."),
                                                          Unit = FIELD(Unit),
                                                          Programme = FIELD(Programme),
                                                          Semester = FIELD(Semester),
                                                          Cancelled = CONST(false)));
            DecimalPlaces = 2 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(18; Exempted; Boolean)
        {

            trigger OnValidate()
            begin
                Taken := FALSE;
            end;
        }
        field(19; Attendance; Decimal)
        {
        }
        field(20; "Allow Supplementary"; Boolean)
        {

            trigger OnValidate()
            begin
                IF "Allow Supplementary" = TRUE THEN BEGIN
                    CALCFIELDS("CAT Total Marks");
                    IF "CAT Total Marks" = 0 THEN ERROR('Please Note that this option is not allowed when CATs results is Zero');
                END;
            end;
        }
        field(21; "Sat Supplementary"; Boolean)
        {
        }
        field(22; "Repeat Unit"; Boolean)
        {

            trigger OnValidate()
            begin
                IF "Repeat Unit" = TRUE THEN
                    Taken := TRUE
                ELSE
                    Taken := FALSE;
            end;
        }
        field(50; Remarks; Text[200])
        {
        }
        field(51; "Unit Stage"; Code[20])
        {
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD(Programme));
        }
        field(52; Failed; Boolean)
        {
        }
        field(55; "Course Type"; Option)
        {
            OptionCaption = 'Core,Elective,Required';
            OptionMembers = Core,Elective,Required;
        }
        field(56; Audit; Boolean)
        {
        }
        field(57; Status; Option)
        {
            OptionCaption = '  ,Proposal,Senate (Proposal),Research,Senate (Research),Examiners,Defence';
            OptionMembers = "  ",Proposal,"Senate (Proposal)",Research,"Senate (Research)",Examiners,Defence;

            trigger OnValidate()
            begin
                IF xRec.Status <> Status THEN BEGIN
                    StatusC.INIT;
                    StatusC."Student No" := "Student No.";
                    StatusC."Programme Code" := Programme;
                    StatusC."Stage Code" := Stage;
                    StatusC.Code := Unit;
                    StatusC.Status := Status;
                    StatusC.Date := TODAY;
                    StatusC."User ID" := "User ID";
                    StatusC.Semester := GETFILTER("Semester Filter");
                    StatusC.Remarks := Remarks;
                    StatusC.INSERT;

                END;
            end;
        }
        field(58; "Details Count"; Integer)
        {
            CalcFormula = Count("Post Grad Change History" WHERE("Student No" = FIELD("Student No."),
                                                                  "Programme Code" = FIELD(Programme),
                                                                  "Stage Code" = FIELD(Stage),
                                                                  Code = FIELD(Unit)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(59; "No. Of Units"; Integer)
        {
            InitValue = 1;
        }
        field(60; "Project Status"; Option)
        {
            OptionCaption = '  ,Proposal,Faculty/School Approval,Research,Exam';
            OptionMembers = "  ",Proposal,"Faculty/School Approval",Research,Exam;
        }
        field(61; "Final Score"; Decimal)
        {
            Description = '//To be reviwed how it is updated by CBSL';
        }
        field(62; PreRegistered; Boolean)
        {
        }
        field(63; "Exam Period"; Code[20])
        {
            TableRelation = "Exam Periods".Code;

            trigger OnValidate()
            begin
                IF ExamPeriod.GET("Exam Period") THEN
                    IF ExamPeriod.DeadLine < TODAY THEN ERROR('Please Note That you can Not Enter Marks for Expired Exams');
                // MESSAGE("Exam Period") ;
            end;
        }
        field(64; "Exam Status"; Option)
        {
            OptionCaption = 'Lecturer,Faculty,Moderators';
            OptionMembers = Lecturer,Faculty,Moderators;
        }
        field(65; "Programme Level"; Option)
        {
            NotBlank = false;
            OptionCaption = ' ,Certificate,Diploma,Advance Diploma,Degree,Masters,PHD';
            OptionMembers = " ",Certificate,Diploma,"Advance Diploma",Degree,Masters,PHD;
        }
        field(66; "Core Units"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE(Programme = FIELD(Programme),
                                                       Stage = FIELD(Stage),
                                                       "Unit Type" = CONST(Mandatory),
                                                       Taken = CONST(true)));
            FieldClass = FlowField;
        }
        field(67; Elective; Integer)
        {
            CalcFormula = Count("Units/Subjects." WHERE("Unit Type" = CONST(Elective),
                                                         "Programme Code" = FIELD(Programme)));
            FieldClass = FlowField;
        }
        field(68; "General Units"; Integer)
        {
            CalcFormula = Count("Units/Subjects." WHERE("Unit Type" = CONST(Required),
                                                         "Programme Code" = FIELD(Programme)));
            FieldClass = FlowField;
        }
        field(69; "Units Done Passed GU"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE("Student No." = FIELD("Student No."),
                                                       Programme = FIELD(Programme),
                                                       "Repeat Unit" = CONST(false),
                                                       //TODO"Unit Type" = CONST(5),
                                                       "Total Score2" = FILTER(> 39)));
            FieldClass = FlowField;
        }
        field(70; "Units Registerd GU"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE(Programme = FIELD(Programme),
                                                       "Student No." = FIELD("Student No."),
                                                       Taken = CONST(true)
                                                       //TODO"Unit Type" = CONST(2)
                                                       ));
            FieldClass = FlowField;
        }
        field(71; "Units Done Passed CU"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE("Student No." = FIELD("Student No."),
                                                       Programme = FIELD(Programme),
                                                       "Repeat Unit" = CONST(false),
                                                       "Unit Type" = CONST(Mandatory),
                                                       "Total Score2" = FILTER(> 39)));
            FieldClass = FlowField;
        }
        field(72; "Units Registerd CU"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE(Programme = FIELD(Programme),
                                                       "Student No." = FIELD("Student No."),
                                                       "Unit Type" = CONST(Mandatory),
                                                       Semester = FIELD(Semester),
                                                       Taken = CONST(true)));
            FieldClass = FlowField;
        }
        field(73; "Units Done Passed EU"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE("Total Score2" = FILTER(> 39),
                                                       "Student No." = FIELD("Student No."),
                                                       Programme = FIELD(Programme),
                                                       "Repeat Unit" = CONST(false),
                                                       "Unit Type" = CONST(Optional)));
            FieldClass = FlowField;
        }
        field(74; "Units Registerd EU"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE(Programme = FIELD(Programme),
                                                       "Student No." = FIELD("Student No."),
                                                       Taken = CONST(true),
                                                       "Unit Type" = CONST(Optional),
                                                       Semester = FIELD(Semester)));
            FieldClass = FlowField;
        }
        field(75; "Course Student Type"; Option)
        {
            CalcFormula = Lookup("Course Registration"."Student Type" WHERE("Student No." = FIELD("Student No.")));
            FieldClass = FlowField;
            OptionCaption = ' ,Full Time,Part Time,Distance Learning,Weekend';
            OptionMembers = " ","Full Time","Part Time","Distance Learning",Weekend;
        }
        field(76; "Ass Total Marks"; Decimal)
        {
            CalcFormula = Sum("Exam Results".Score WHERE(Exam = CONST('ASSIGNMENT'),
                                                          Programme = FIELD(Programme),
                                                          "Student No." = FIELD("Student No."),
                                                          Unit = FIELD(Unit),
                                                          Semester = FIELD(Semester),
                                                          Cancelled = CONST(false)));
            FieldClass = FlowField;
        }
        field(77; "CAT Total Marks"; Decimal)
        {
            CalcFormula = Sum("Exam Results".Score WHERE(Exam = FILTER('CAT'),
                                                          Programme = FIELD(Programme),
                                                         "Student No." = FIELD("Student No."),
                                                          Unit = FIELD(Unit),
                                                          Semester = FIELD(Semester),
                                                          Cancelled = CONST(false)));
            FieldClass = FlowField;
        }
        field(78; "Exam Marks"; Decimal)
        {
            //TODO CalcFormula = Sum("Exam Results".Score WHERE(Exam = FILTER("FINAL EXAM|EXAM"),
            //                                               Programme = FIELD(Programme),
            //                                              "Student No." = FIELD("Student No."),
            //                                               Unit = FIELD(Unit),
            //                                               Semester = FIELD(Semester),
            //                                               Cancelled = CONST(false),
            //                                               ExamType = FIELD("Exam Type")));
            // FieldClass = FlowField;
        }
        field(79; "Unit Grade"; Code[20])
        {
        }
        field(80; Exam; Code[20])
        {
            TableRelation = "Exams Setup".Code WHERE(Category = FIELD(Category));
        }
        field(81; "Exam Type"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Exams Setup".Code WHERE(Category = FIELD(Category));
        }
        field(82; Lecturer; Code[20])
        {
            CalcFormula = Lookup("Lecturers Units".Lecturer WHERE(Programme = FIELD(Programme),
                                                                   Stage = FIELD(Stage),
                                                                   Unit = FIELD(Unit),
                                                                   Semester = FIELD(Semester)));
            FieldClass = FlowField;
        }
        field(83; "Staff Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "HR Employee"."No." WHERE(Lecturer = CONST(true));
        }
        field(84; "Admission No."; Code[50])
        {
        }
        field(20000; CATTots; Decimal)
        {
        }
        field(20001; AssgnTots; Decimal)
        {
        }
        field(20002; ExamTots; Decimal)
        {
        }
        field(20003; FinalRes; Decimal)
        {
        }
        field(20004; GrandTotal; Integer)
        {
        }
        field(20005; WExamIE; Decimal)
        {
        }
        field(20006; WExamEE; Decimal)
        {
        }
        field(20007; MarksIE; Decimal)
        {
        }
        field(20008; Grade; Text[30])
        {
        }
        field(20009; SN; Integer)
        {
        }
        field(20010; "Entry No"; Integer)
        {
        }
        field(20011; Campus; Code[20])
        {
            CalcFormula = Lookup(Customer."Global Dimension 1 Code" WHERE("No." = FIELD("Student No.")));
            FieldClass = FlowField;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(20012; "Class Stream"; Code[20])
        {
            TableRelation = "Lecture Rooms".Code;
        }
        field(20013; "Student Type"; Option)
        {
            OptionCaption = ' ,Full Time,Part Time,Distance Learning,Weekend';
            OptionMembers = " ","Full Time","Part Time","Distance Learning",Weekend;
        }
        field(20014; "Total Score2"; Decimal)
        {
            CalcFormula = Sum("Exam Results".Score WHERE("Student No." = FIELD("Student No."),
                                                          Unit = FIELD(Unit),
                                                          Programme = FIELD(Programme),
                                                          Cancelled = CONST(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(20015; "Marks Status"; Option)
        {
            OptionCaption = ' ,Y,S,I,F,NDP';
            OptionMembers = " ",Y,S,I,F,NDP;
        }
        field(20016; "Student Name"; Text[100])
        {
            CalcFormula = Lookup(Customer.Name WHERE("No." = FIELD("Student No.")));
            FieldClass = FlowField;
        }
        field(20017; "Exam Score"; Decimal)
        {
            CalcFormula = Sum("Exam Results".Score WHERE("Student No." = FIELD("Student No."),
                                                          Unit = FIELD(Unit),
                                                          Exam = CONST('EXAM')));
            Editable = false;
            FieldClass = FlowField;
        }
        field(20018; "User ID"; Code[20])
        {
            TableRelation = "User Setup";
        }
        field(20019; "Valid Unit Count"; Integer)
        {
            CalcFormula = Count("Units/Subjects." WHERE("Programme Code" = FIELD(Programme),
                                                         Code = FIELD(Unit)));
            FieldClass = FlowField;
        }
        field(50000; Category; Code[20])
        {
            TableRelation = "Exams Setup".Category;
        }
        field(50001; Irregularity; Boolean)
        {
        }
        field(50002; "Irregularity Comment"; Text[100])
        {
        }
        field(50003; "Result Status"; Code[20])
        {
        }
        field(50004; "Registration Status"; Option)
        {
            OptionMembers = " ";
        }
        field(50005; "Supp Taken"; Boolean)
        {
        }
        field(50006; "Main Programme"; Code[20])
        {
            CalcFormula = Lookup("Course Registration".Programme WHERE("Reg. Transacton ID" = FIELD("Reg. Transacton ID"),
                                                                        "Student No." = FIELD("Student No.")));
            FieldClass = FlowField;
        }
        field(50007; "Intake Code"; Code[20])
        {
            CalcFormula = Lookup("Course Registration"."Intake Code" WHERE("Student No." = FIELD("Student No."),
                                                                            "Reg. Transacton ID" = FIELD("Reg. Transacton ID")));
            FieldClass = FlowField;
            TableRelation = Intake.Code;
        }
        field(50008; "Exam Period Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Exam Periods".Code;
        }
        field(50009; "Project Unit"; Boolean)
        {
            CalcFormula = Lookup("Units/Subjects."."Project Unit" WHERE("Programme Code" = FIELD(Programme),
                                                                         Code = FIELD(Unit)));
            FieldClass = FlowField;
        }
        field(50010; "Exempted Count"; Integer)
        {
            CalcFormula = Count("Student Units Exemptions" WHERE("Student No." = FIELD("Student No."),
                                                                  Programme = FIELD(Programme),
                                                                  Unit = FIELD(Unit)));
            FieldClass = FlowField;
        }
        field(50012; "Attachment Unit"; Boolean)
        {
            CalcFormula = Lookup("Units/Subjects."."Attachment Unit" WHERE("Programme Code" = FIELD(Programme),
                                                                            Code = FIELD(Unit)));
            FieldClass = FlowField;
        }
        field(50013; "No of Units LK"; Decimal)
        {
            CalcFormula = Lookup("Units/Subjects"."No. Units" WHERE("Programme Code" = FIELD(Programme),
                                                                   Code = FIELD(Unit)));
            FieldClass = FlowField;
        }
        field(50014; "Unit CF"; Decimal)
        {

            trigger OnValidate()
            begin
                IF "Unit CF" > 0 THEN
                    "Unit CF" := 1 / "Unit CF";
            end;
        }
        field(50015; "Actual CF"; Decimal)
        {
        }
        field(50016; "Units Description"; Text[100])
        {
            CalcFormula = Lookup("Units/Subjects".Desription WHERE("Programme Code" = FIELD(Programme),
                                                                  "Stage Code" = FIELD(Stage),
                                                                  Code = FIELD(Unit)));
            FieldClass = FlowField;
        }
        field(50017; "Class Lecturer"; Code[20])
        {
        }
        field(50018; Class; Code[100])
        {
        }
        field(50019; "Student Balance"; Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE("Customer No." = FIELD("Student No.")));
            FieldClass = FlowField;
        }
        field(50020; "Campus Code"; Code[20])
        {
        }
        field(50021; "Exists in Creg"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE("Student No." = FIELD("Student No."),
                                                             Semester = FIELD(Semester)));
            FieldClass = FlowField;
        }
        field(50022; "Final Score2"; Decimal)
        {
        }
        field(50023; "Programme Category"; Option)
        {
            CalcFormula = Lookup(Programme.Category WHERE(Code = FIELD(Programme)));
            FieldClass = FlowField;
            OptionCaption = ' ,Diploma,Certificate,Postgraduate,Course List';
            OptionMembers = " ",Diploma,Certificate,Postgraduate,"Course List";
        }
        field(50024; "Graduation Total Score"; Decimal)
        {
            Description = '// To replace the Final Score updated by CBSL';
        }
        field(50025; "Year Option"; Option)
        {
            OptionCaption = 'Year 1,Year 2,Year 3,Year 4';
            OptionMembers = "Year 1","Year 2","Year 3","Year 4";
        }
        field(50027; Claimed; Boolean)
        {
        }
        field(50028; "Claimed By"; Code[20])
        {
            TableRelation = "HR Employee";

            trigger OnValidate()
            begin
                IF EmployeeRec.GET("Claimed By") THEN
                    "Claiment By Name" := EmployeeRec.FullName;
            end;
        }
        field(50029; "Claiment By Name"; Text[50])
        {
            Editable = false;
        }
        field(50030; "Project Marks"; Decimal)
        {
            CalcFormula = Sum("Exam Results".Score WHERE(Exam = CONST('PROJECT'),
                                                          Programme = FIELD(Programme),
                                                          "Student No." = FIELD("Student No."),
                                                          Unit = FIELD(Unit),
                                                          Semester = FIELD(Semester),
                                                          Cancelled = CONST(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50031; "Special Registration"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50032; "Special Taken"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; Programme, Stage, Unit, "Reg. Transacton ID", "Student No.", Semester)
        {
            SumIndexFields = "Unit CF";
        }
        key(Key2; "Student No.", Unit, Taken)
        {
            SumIndexFields = "Unit CF";
        }
        key(Key3; "Student No.", Programme, Stage, Unit, Semester, "Reg. Transacton ID")
        {
        }
        key(Key4; "Reg. Transacton ID", "Student No.", Programme, Stage, Unit, Semester)
        {
        }
        key(Key5; "Student No.", "Final Score")
        {
            SumIndexFields = "Unit CF";
        }
        key(Key6; "Admission No.", "Student No.")
        {
        }
        key(Key7; Programme, Stage, Unit, Semester, "Reg. Transacton ID", "Student No.", "Final Score")
        {
            SumIndexFields = "Final Score", "Final Score2";
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "User ID" := "User ID";
    end;

    trigger OnModify()
    begin
        IF Prog.GET(Programme) THEN BEGIN
            IF Prog."Base Date" <> 0D THEN BEGIN
                IF TODAY > CALCDATE(Prog."Grace Period", Prog."Base Date") THEN BEGIN
                    StudentCharges.RESET;
                    StudentCharges.SETRANGE(StudentCharges."Student No.", "Student No.");
                    StudentCharges.SETRANGE(StudentCharges.Code, 'CHANGE');
                    StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
                    IF StudentCharges.FIND('-') = FALSE THEN
                        ERROR('Changing of units after grace period not allowed.');


                END;
            END;
        END;
    end;

    var
        FeeByStage: Record "Fee By Stage";
        FeeByUnit: Record "Fee By Unit";
        NoSeriesMgt: Codeunit "No. Series";
        GenSetup: Record "General Set-Up";
        StudentCharges: Record "Student Charges";
        TotalCost: Decimal;
        StageCharges: Record "Stage Charges";
        NewStudentCharges: Record "New Student Charges";
        RecFound: Boolean;
        CoursePrerequisite: Record "Course Prerequisite";
        Stages: Record "Programme Stages";
        CReg: Record "Course Registration";
        Unitpreq: Record "Units Prerequisites";
        UnitsS: Record "Units/Subjects.";
        StudUnits: Record "Student Units";
        StudUnits2: Record "Student Units";
        TTable2: Record "Time Table";
        Days: Record "Day Of Week";
        Lessons: Record Lessons;
        TTable: Record "Time Table";
        Cust: Record Customer;
        UTaken: Integer;
        UFound: Boolean;
        CourseReg: Record "Course Registration";
        Prog: Record Programme;
        StatusC: Record "Post Grad Change History";
        ExamPeriod: Record "Exam Periods";
        GenJnl: Record "Gen. Journal Line";
        window: Dialog;
        GLPosting: Codeunit 12;
        ExamSetup: Record "Exams Setup";
        StudExempt: Record "Student Units Exemptions";
        UserRec: Record "User Setup";
        EmployeeRec: Record "HR Employee";
}

