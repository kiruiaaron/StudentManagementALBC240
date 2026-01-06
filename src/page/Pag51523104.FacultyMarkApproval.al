
page 51523104 "Faculty Mark Approval"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Student Units";
    SourceTableView = SORTING("Reg. Transacton ID", "Student No.")
                      WHERE(Taken = CONST(true),
                            "Exam Status" = CONST(Faculty));

    layout
    {
        area(content)
        {
            field(ExamCategory; ExamCategory)
            {
                Caption = 'Exam Category';
                //todo TableRelation = Table39106502.Field1;

                trigger OnValidate()
                begin
                    /*IF PassOk = FALSE THEN
                    ERROR('You must enter the right log in information for you to proceed.');*/

                    GetExamCaption(ExamCategory);
                    CurrPage.UPDATE;

                end;
            }
            field(ProgrammeFilter; ProgrammeFilter)
            {
                Caption = 'Programme Filter';
                // todo TableRelation = Table39106442.Field1;

                trigger OnValidate()
                begin
                    /*IF PassOk = FALSE THEN
                    ERROR('You must enter the right log in information for you to proceed.');*/

                    PSemester.RESET;
                    PSemester.SETRANGE(PSemester."Programme Code", ProgrammeFilter);
                    PSemester.SETRANGE(PSemester.Current, TRUE);
                    IF PSemester.FIND('-') THEN BEGIN
                        Rec.SETFILTER("Semester Filter", PSemester.Semester);
                        Rec.VALIDATE("Semester Filter");
                        Rec.SETRANGE(Semester, Rec.GETFILTER("Semester Filter"));
                    END;

                    NoStud := 0;
                    PName := '';
                    SName := '';
                    UName := '';
                    IF Prog.GET(ProgrammeFilter) THEN
                        PName := Prog.Description;

                    CurrPage.UPDATE;

                end;
            }
            field(StageFilter; StageFilter)
            {
                Caption = 'Stage Filter';
                //todo   TableRelation = Table39106348.Field2;

                trigger OnValidate()
                begin
                    //SetMatrixFilter;

                    /*SETFILTER("Unit Filter",'');
                    SETRANGE(Stage,GETFILTER("Stage Filter"));
                    NoStud:=0;*/

                end;
            }
            field(UnitFilter; UnitFilter)
            {
                Caption = 'Unit Filter';
                //todo TableRelation = Table39106448;

                trigger OnValidate()
                begin
                    //SetMatrixFilter;

                    /*IF PassOk = FALSE THEN
                     ERROR('You must enter the right log in information for you to proceed.');
                    */

                    //Check permission
                    Rec.SETRANGE(Unit, UnitFilter);

                    NoStud := 0;
                    Units.RESET;
                    Units.SETRANGE(Units."Programme Code", ProgrammeFilter);
                    Units.SETRANGE(Units."Stage Code", StageFilter);
                    Units.SETRANGE(Units.Code, UnitFilter);
                    IF Units.FIND('-') THEN BEGIN
                        Units.CALCFIELDS(Units."Students Registered");
                        NoStud := Units."Students Registered";
                    END;
                    UName := '';
                    NoStud := 0;
                    UnitsR.RESET;
                    UnitsR.SETRANGE(UnitsR."Programme Code", REC.GETFILTER("Programme Filter"));
                    UnitsR.SETRANGE(UnitsR.Code, Rec.GETFILTER("Unit Filter"));
                    IF UnitsR.FIND('-') THEN BEGIN
                        UnitsR.CALCFIELDS(UnitsR."Students Registered");
                        UName := UnitsR.Desription;
                        //NoStud:=UnitsR."Students Registered";
                    END;

                end;
            }
            field(SemesterFilter; SemesterFilter)
            {
                Caption = 'Semester Filter';
                //todo  TableRelation = Table39106357.Field2;

                trigger OnValidate()
                begin

                    REC.SETRANGE(Semester, rEC.GETFILTER("Semester Filter"));
                    //SETRANGE("Supp Taken",FALSE);
                    //TTable.SETRANGE(TTable.Semester,GETFILTER("Semester Filter"));
                    UnitsR.RESET;
                    UnitsR.SETRANGE(UnitsR."Programme Code", Rec.GETFILTER("Programme Filter"));
                    UnitsR.SETRANGE(UnitsR."Stage Code", Rec.GETFILTER("Stage Filter"));
                    UnitsR.SETRANGE(UnitsR.Code, Rec.GETFILTER("Unit Filter"));
                    UnitsR.SETFILTER(UnitsR."Semester Filter", Rec.GETFILTER("Semester Filter"));
                    IF UnitsR.FIND('-') THEN BEGIN
                        UnitsR.CALCFIELDS(UnitsR."Students Registered");
                        NoStud := UnitsR."Students Registered";
                    END;

                    Lect := '';

                    LUnits.RESET;
                    LUnits.SETRANGE(LUnits.Programme, REC.GETFILTER("Programme Filter"));
                    LUnits.SETRANGE(LUnits.Stage, Rec.GETFILTER("Stage Filter"));
                    LUnits.SETRANGE(LUnits.Unit, Rec.GETFILTER("Unit Filter"));
                    LUnits.SETRANGE(LUnits.Semester, Rec.GETFILTER("Semester Filter"));
                    IF LUnits.FIND('-') THEN BEGIN
                        IF Employee.GET(LUnits.Lecturer) THEN
                            Lect := Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name";
                    END;
                end;
            }
            field(IntakeFilter; IntakeFilter)
            {
                Caption = 'Intake Filter';
                //todo  TableRelation = Table39106357;
            }
            field(ExamPeriodFilter; ExamPeriodFilter)
            {
                Caption = 'Exam Period Filter';
                //todo TableRelation = Table39106525;
            }
            part(Marksheet; 51523100)
            {
                SubPageView = SORTING("Student No.")
                              ORDER(Ascending);
                Visible = false;
            }
            repeater(Group)
            {
                field("Student No."; Rec."Student No.")
                {
                }
                field("Student Name"; Rec."Student Name")
                {
                }
                field("Exam Marks"; Rec."Exam Marks")
                {
                    Caption = 'Exam';
                    Visible = false;
                }
                field("CAT Total Marks"; Rec."CAT Total Marks")
                {
                    Caption = 'CAT';
                    Visible = false;
                }
                field("Total Score"; Rec."Total Score")
                {
                    Editable = true;
                }
                field(Grade; Rec.Grade)
                {
                    Visible = false;
                }
                field(Unit; Rec.Unit)
                {
                    Visible = false;
                }
                field(EXAM; Sc[1])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[1];
                    Caption = 'Exam';
                    Visible = FieldVisible1;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[1], MATRIX_CaptionSet[1], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT1; Sc[2])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[2];
                    Caption = 'CAT1';
                    Visible = FieldVisible2;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[2], MATRIX_CaptionSet[2], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT2; Sc[3])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[3];
                    Caption = 'CAT2';
                    Visible = FieldVisible3;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[3], MATRIX_CaptionSet[3], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT3; Sc[4])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[4];
                    Caption = 'CAT3';
                    Visible = FieldVisible4;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[4], MATRIX_CaptionSet[4], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT4; Sc[5])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[5];
                    Caption = 'CAT4';
                    Visible = FieldVisible5;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[5], MATRIX_CaptionSet[5], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action(Submit)
                {
                    Image = PostedVendorBill;
                    Promoted = true;
                    PromotedIsBig = false;

                    trigger OnAction()
                    begin


                        UnitsR.RESET;
                        UnitsR.SETRANGE(UnitsR."Programme Code", Rec.Programme);
                        UnitsR.SETRANGE(UnitsR.Code, Rec.Unit);
                        IF UnitsR.FIND('-') THEN BEGIN
                            IF UnitsR.Submited = TRUE THEN
                                ERROR('Marks already submitted.');
                            UnitsR.Submited := TRUE;
                            UnitsR.MODIFY;
                        END;

                        StudUnits.RESET;
                        StudUnits.SETFILTER(StudUnits.Programme, Rec.GETFILTER("Programme Filter"));
                        StudUnits.SETFILTER(StudUnits."Category Filter", Rec.GETFILTER("Category Filter"));
                        StudUnits.SETFILTER(Unit, Rec.GETFILTER("Unit Filter"));
                        StudUnits.SETFILTER(Semester, Rec.GETFILTER("Semester Filter"));
                        StudUnits.SETFILTER(Stage, StudUnits.GETFILTER("Stage Filter"));
                        IF StudUnits.FIND('-') THEN BEGIN
                            REPEAT
                                StudUnits."Exam Status" := StudUnits."Exam Status"::Moderators;
                                StudUnits.MODIFY;
                            UNTIL StudUnits.NEXT = 0;
                        END;


                        MESSAGE('Marks submitted successfully.');
                    end;
                }
                action("Re-Open")
                {
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin


                        UnitsR.RESET;
                        UnitsR.SETRANGE(UnitsR."Programme Code", Rec.Programme);
                        UnitsR.SETRANGE(UnitsR.Code, Rec.Unit);
                        IF UnitsR.FIND('-') THEN BEGIN
                            IF UnitsR.Submited = FALSE THEN
                                ERROR('Marks has Not been submitted.');
                            UnitsR.Submited := FALSE;
                            UnitsR.MODIFY;
                        END;

                        MESSAGE('Marks Re opened successfully.');
                    end;
                }
            }
        }
    }

    var
        ExamHeader: Integer;
        ProgrammeFilter: Code[20];
        StageFilter: Code[20];
        SemesterFilter: Code[20];
        UnitFilter: Code[20];
        StudUnits: Record "Student Units";
        ExamCategory: Code[20];
        Prog: Record Programme;
        ExamSetup: Record "Exams Setup";
        RegisterFor: Option Stage,"Unit/Subject",Supplementary;
        UserSetup: Record "User Setup";
        "Student No. Filter": Code[20];
        "Class Filter": Code[20];
        EntryType: Option Initial,Institute,Registry;
        creg: Record "Course Registration";
        HREmployee: Record "HR Employee";
        LecturerNo: Code[30];
        StaffFilter: Code[20];
        UnitsR: Record "Units/Subjects.";
        ExamResults: Record "Exam Results";
        PassOk: Boolean;
        PSemester: Record "Programme Semesters";
        LecCode: Code[20];
        LecPass: Text[100];
        FunctEnabled: Boolean;
        NoStud: Integer;
        Lect: Text[250];
        LUnits: Record "Lecturers Units";
        Employee: Record "HR Employee";
        Units: Record "Units/Subjects.";
        Sc: array[5] of Decimal;
        ExamCat: Code[20];
        ProgRec: Record Programme;
        ExamsSetup: Record "Exams Setup";
        ExamType: Code[20];
        GenSetup: Record "General Set-Up";
        XxScore: Decimal;
        OriginalUser: Code[50];
        EntryDate: Date;
        ExamContrib: Decimal;
        MaxScore: Decimal;
        xxContrib: Decimal;
        Captions: Integer;
        MATRIX_CaptionSet: array[5] of Code[20];
        i: Integer;
        FieldVisible1: Boolean;
        FieldVisible2: Boolean;
        FieldVisible3: Boolean;
        FieldVisible4: Boolean;
        FieldVisible5: Boolean;
        SemRec: Record Semester;
        LastEntry: Integer;
        CreditHrs: Decimal;
        GradEditable: Boolean;
        PName: Text[250];
        SName: Text[250];
        UName: Text[250];
        ExamPeriod: Record "Exam Periods";
        ExamsCanceled: Record "Exams Canceled";
        LastLine: Integer;
        Students: Record Customer;
        Name: Text;
        ExamPeriodFilter: Code[20];
        IntakeFilter: Code[20];

    procedure GetExamCaption(_ExamCategory: Code[20])
    begin
        FieldVisible1 := FALSE;
        FieldVisible2 := FALSE;
        FieldVisible3 := FALSE;
        FieldVisible4 := FALSE;
        FieldVisible5 := FALSE;

        i := 0;

        ExamsSetup.RESET;
        ExamsSetup.SETRANGE(ExamsSetup.Category, _ExamCategory);
        IF ExamsSetup.FIND('-') THEN BEGIN
            REPEAT

                i := i + 1;
                IF i < 6 THEN
                    MATRIX_CaptionSet[i] := ExamsSetup.Code;
                IF i = 1 THEN
                    FieldVisible1 := TRUE;
                IF i = 2 THEN
                    FieldVisible2 := TRUE;
                IF i = 3 THEN
                    FieldVisible3 := TRUE;
                IF i = 4 THEN
                    FieldVisible4 := TRUE;
                IF i = 5 THEN
                    FieldVisible5 := TRUE;

            UNTIL ExamsSetup.NEXT = 0;
        END;
    end;

    procedure UpdateMarks(Score: Decimal; MarksType: Code[20]; ExamCategory: Code[20])
    begin
        //REAL CODE
        IF ProgrammeFilter = '' THEN
            ERROR('You must specify the Programme filter.');

        IF SemesterFilter = '' THEN
            ERROR('You must specify the Stage filter.');

        IF UnitFilter = '' THEN
            ERROR('You must specify the Unit filter.');


        IF ExamPeriodFilter = '' THEN
            ERROR('You must specify the Exam Period.');

        IF ExamPeriod.GET(ExamPeriodFilter) THEN
            IF ExamPeriod.DeadLine > TODAY THEN ERROR('Please note the Selected Exam Period is Expired!');

        UnitsR.RESET;
        UnitsR.SETRANGE(UnitsR."Programme Code", Rec.Programme);
        UnitsR.SETRANGE(UnitsR.Code, Rec.Unit);
        IF UnitsR.FIND('-') THEN BEGIN
            IF UnitsR.Submited = TRUE THEN
                ERROR('The marks have already been submited.');
        END;

        //MESSAGE(FORMAT(score));
        IF Score < 0 THEN ERROR('Marks Can Not be Less than Zero');
        ExamsSetup.RESET;
        ExamsSetup.SETRANGE(ExamsSetup.Category, ExamCategory);
        ExamsSetup.SETRANGE(ExamsSetup.Code, MarksType);
        IF ExamsSetup.FIND('-') THEN BEGIN
            IF Score > ExamsSetup."Max. Score" THEN
                ERROR('You Cant Enter Score Above The Maximum Score. The Maximum Score is ' + FORMAT(ExamsSetup."Max. Score"));
            IF ExamsSetup.Type = ExamsSetup.Type::Supplementary THEN BEGIN
                IF Rec."Allow Supplementary" = FALSE THEN
                    ERROR('Student not allowed to sit supplementary.');
            END;
        END;

        ExamsCanceled.RESET;
        ExamsCanceled.SETRANGE(ExamsCanceled.Programme, Rec.Programme);
        ExamsCanceled.SETRANGE(ExamsCanceled.Unit, Rec.Unit);
        IF ExamsCanceled.FIND('-') THEN
            ERROR('CAT/Exam Has been canceled.');

        ExamResults.RESET;
        IF ExamResults.FINDLAST() THEN
            LastLine := ExamResults."Line No" + 10;

        ExamsSetup.RESET;
        ExamsSetup.SETRANGE(ExamsSetup.Category, ExamCategory);
        ExamsSetup.SETRANGE(ExamsSetup.Code, MarksType);
        IF ExamsSetup.FIND('-') THEN BEGIN
            ExamType := FORMAT(ExamsSetup.Type);
        END;

        ExamResults.RESET;
        ExamResults.SETRANGE(ExamResults."Reg. Transaction ID", Rec."Reg. Transacton ID");
        ExamResults.SETRANGE(ExamResults."Student No.", Rec."Student No.");
        ExamResults.SETRANGE(ExamResults.Programme, Rec.Programme);
        ExamResults.SETRANGE(ExamResults.Stage, Rec.Stage);
        ExamResults.SETRANGE(ExamResults.Unit, Rec.Unit);
        ExamResults.SETRANGE(ExamResults.Semester, SemesterFilter);
        ExamResults.SETRANGE(ExamResults.ExamType, FORMAT(ExamType));
        IF ExamResults.FIND('-') THEN BEGIN
            REPEAT
                IF ExamType = 'SUPP-DEG' THEN
                    IF Score > 40 THEN
                        Score := 40;
                IF ExamType = 'SUPP-DIP' THEN
                    IF Score > 50 THEN
                        Score := 50;

                XxScore := Score;
                OriginalUser := ExamResults.UserID;
                //ExamResults.DELETE;
                ExamResults.Cancelled := TRUE;
                ExamResults."Cancelled On" := TODAY;
                ExamResults."Cancelled By" := DATABASE.USERID;
                ExamResults.MODIFY;
            UNTIL ExamResults.NEXT = 0;
        END;

        ExamResults.INIT;
        ExamResults."Reg. Transaction ID" := Rec."Reg. Transacton ID";
        ExamResults."Student No." := Rec."Student No.";
        ExamResults.Programme := Rec.Programme;
        ExamResults.Stage := Rec.Stage;
        ExamResults.Unit := Rec.Unit;
        ExamResults.Semester := Rec.GETFILTER("Semester Filter");
        ExamResults.Score := Score;
        ExamResults.Exam := ExamType;
        ExamResults.ExamType := ExamType;//CurrForm.Matrix.MatrixRec.Code;
        //ExamResults.VALIDATE(ExamResults.Score);
        ExamResults."Last Edited By" := USERID;
        ExamResults."Last Edited On" := TODAY;
        ExamResults."Original Score" := XxScore;
        ExamResults.UserID := OriginalUser;
        ExamResults."Exam Period" := Rec.GETFILTER("Exam Period Filter");
        ExamResults."Line No" := LastLine;
        ExamResults.INSERT;
    end;
}

