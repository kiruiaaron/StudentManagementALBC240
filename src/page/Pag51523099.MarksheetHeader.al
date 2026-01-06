
page 51523099 "Marksheet Header"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Student Units";
    SourceTableView = SORTING(Programme, Stage, Unit, "Reg. Transacton ID", "Student No.", Semester);

    layout
    {
        area(content)
        {
            group("Log in")
            {
                Caption = 'Log in';
                /*       field(StaffFilter; Rec.StaffFilter)
                      {
                          Caption = 'Lecturer No.';
                          TableRelation = "HR Employee" WHERE(Lecturer = FILTER(true));

                          trigger OnValidate()
                          begin
                              LecCode := StaffFilter;
                              IF HREmployee.GET(LecCode) THEN Lect := HREmployee."First Name" + ' ' + HREmployee."Middle Name" + ' ' + HREmployee."Last Name";
                          end;
                      } *///todo
                          /* field(LecPass; Rec.LecPass)
                          {
                              Caption = 'Password';
                              ExtendedDatatype = Masked;

                              trigger OnValidate()
                              begin
                                  PassOk := FALSE;

                                  IF HREmployee.GET(LecCode) THEN BEGIN
                                      IF LecPass <> HREmployee."Lecturer Password" THEN BEGIN
                                          FunctEnabled := FALSE;
                                          ERROR('Incorrect password. Please ensure the caps lock is not on by mistake.');
                                      END ELSE BEGIN
                                          PassOk := TRUE;
                                          FunctEnabled := TRUE;
                                          MESSAGE(FORMAT('Logged in successfully!'));
                                      END;
                                  END;
                              end;
                          } *///todo
            }
            group("Exam Filters")
            {
                Caption = 'Exam Filters';
                field(ExamCategory; ExamCategory)
                {
                    Caption = 'Exam Category';
                    TableRelation = "Exam Category".Code;

                    trigger OnValidate()
                    begin
                        IF PassOk = FALSE THEN
                            ERROR('You must enter the right log in information for you to proceed.');
                        ExamCategory1 := ExamCategory;
                        GetExamCaption(ExamCategory);
                        CurrPage.UPDATE;
                    end;
                }
                field(ProgrammeFilter; ProgrammeFilter)
                {
                    Caption = 'Programme Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ExamCat1.RESET;
                        IF ExamCat1.GET(ExamCategory) THEN BEGIN
                            ProgRec.RESET;
                            ProgRec.SETRANGE(ProgRec."Exam Category", ExamCategory);
                            IF PAGE.RUNMODAL(51523049, ProgRec) = ACTION::LookupOK THEN BEGIN
                                //changed to 51523049 from 50049
                                ProgrammeFilter := ProgRec.Code;
                                ProgrammeValidate;
                                Rec.SETRANGE(Programme, ProgrammeFilter);
                            END;
                        END;
                    end;

                    trigger OnValidate()
                    begin
                        IF PassOk = FALSE THEN
                            ERROR('You must enter the right log in information for you to proceed.');

                        Rec.SETRANGE(Programme, ProgrammeFilter);

                        PSemester.RESET;
                        PSemester.SETRANGE(PSemester."Programme Code", ProgrammeFilter);
                        PSemester.SETRANGE(PSemester.Current, TRUE);
                        IF PSemester.FIND('-') THEN BEGIN
                            Rec.SETFILTER("Semester Filter", PSemester.Semester);
                            Rec.VALIDATE("Semester Filter");
                            //SETRANGE(Semester,SemesterFilter);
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

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ProgRec.RESET;
                        IF ProgRec.GET(ProgrammeFilter) THEN BEGIN
                            ProgStage.RESET;
                            ProgStage.SETRANGE(ProgStage."Programme Code", ProgrammeFilter);
                            IF PAGE.RUNMODAL(51523080, ProgStage) = ACTION::LookupOK THEN BEGIN
                                //changed from 50180 to 51523080
                                StageFilter := ProgStage.Code;
                                Rec.SETRANGE(Stage, StageFilter);
                            END;
                        END;
                    end;

                    trigger OnValidate()
                    begin
                        NoStud := 0;
                        Rec.SETRANGE(Stage, StageFilter);
                    end;
                }
                field(UnitFilter; UnitFilter)
                {
                    Caption = 'Unit Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        PUnits.RESET;
                        PUnits.SETRANGE(PUnits."Programme Code", ProgrammeFilter);
                        PUnits.SETRANGE(PUnits."Stage Code", StageFilter);
                        IF PAGE.RUNMODAL(51523095, PUnits) = ACTION::LookupOK THEN BEGIN
                            //changed to 50095 51523095
                            UnitFilter := PUnits.Code;
                            Rec.SETRANGE(Unit, UnitFilter);
                            UnitFilterValidate;
                        END;

                        CurrPage.UPDATE;
                    end;

                    trigger OnValidate()
                    begin
                        IF PassOk = FALSE THEN
                            ERROR('You must enter the right log in information for you to proceed.');

                        Rec.SETRANGE(Unit, UnitFilter);
                        CurrPage.UPDATE;


                        NoStud := 0;
                        Units.RESET;
                        Units.SETRANGE(Units."Programme Code", ProgrammeFilter);
                        Units.SETRANGE(Units."Stage Code", StageFilter);
                        Units.SETRANGE(Units.Code, UnitFilter);
                        IF Units.FIND('-') THEN BEGIN
                            Units.CALCFIELDS(Units."Students Registered");
                            NoStud := Units."Students Registered";
                        END;
                        //UName:='';
                        NoStud := 0;
                        UnitsR.RESET;
                        UnitsR.SETRANGE(UnitsR."Programme Code", ProgrammeFilter);
                        UnitsR.SETRANGE(UnitsR.Code, UnitFilter);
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

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ProgRec.RESET;
                        IF ProgRec.GET(ProgrammeFilter) THEN BEGIN
                            PSemester.RESET;
                            PSemester.SETRANGE(PSemester."Programme Code", ProgrammeFilter);
                            IF PAGE.RUNMODAL(51523079, PSemester) = ACTION::LookupOK THEN BEGIN
                                //changed to 50179
                                SemesterFilter := PSemester.Semester;
                                SemesterFilterValidate;
                                Rec.SETRANGE(Semester, SemesterFilter);
                            END;
                        END;
                    end;

                    trigger OnValidate()
                    begin
                        IF SemesterFilter <> '' THEN
                            Rec."Semester Filter" := SemesterFilter;

                        Rec.SETRANGE(Semester, SemesterFilter);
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
                        LUnits.SETRANGE(LUnits.Programme, Rec.GETFILTER("Programme Filter"));
                        LUnits.SETRANGE(LUnits.Stage, Rec.GETFILTER("Stage Filter"));
                        LUnits.SETRANGE(LUnits.Unit, Rec.GETFILTER("Unit Filter"));
                        LUnits.SETRANGE(LUnits.Semester, Rec.GETFILTER("Semester Filter"));
                        IF LUnits.FIND('-') THEN BEGIN
                            IF Employee.GET(LUnits.Lecturer) THEN
                                Lect := Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name";
                        END;
                    end;
                }
                field("Exam Period Filter"; ExamPeriodFilter)
                {
                    TableRelation = "Exam Periods".Code;
                }
                field("Exam Type1"; ExamType1)
                {
                    TableRelation = "Exam Results".ExamType WHERE(Programme = FIELD(Programme),
                                                                   Unit = FIELD(Unit),
                                                                   "Reg. Transaction ID" = FIELD("Reg. Transacton ID"),
                                                                   Semester = FIELD(Semester));

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ExamsSetup.RESET;
                        ExamsSetup.SETRANGE(ExamsSetup.Category, ExamCategory);
                        IF PAGE.RUNMODAL(51523103, ExamsSetup) = ACTION::LookupOK THEN BEGIN
                            //change from 50103 to 51523103
                            ExamType1 := ExamsSetup.Code;
                            Rec.SETRANGE("Exam Type", ExamType1);
                        END;
                    end;

                    trigger OnValidate()
                    begin
                        rEC.SETRANGE("Exam Type", ExamType1);
                    end;
                }
                field("Exam Status"; Rec."Exam Status")
                {
                }
            }
            repeater(Group)
            {
                field("Student No."; Rec."Student No.")
                {
                }
                field("Student Name"; Rec."Student Name")
                {
                }
                field(Programme; Rec.Programme)
                {
                    Editable = false;
                }
                field(Stage; Rec.Stage)
                {
                    Editable = false;
                }
                field(Unit; Rec.Unit)
                {
                    Editable = false;
                }
                field(Semester; Rec.Semester)
                {
                    Editable = false;
                }
                field("Exam Period"; Rec."Exam Period")
                {
                    Editable = false;
                }
                field("Exam Type"; Rec."Exam Type")
                {
                }
                field("Ass Total Marks"; rEC."Ass Total Marks")
                {
                    Editable = false;
                }
                field("CAT Total Marks"; Rec."CAT Total Marks")
                {
                    Caption = 'CAT';
                    Editable = false;
                }
                field("Exam Marks"; Rec."Exam Marks")
                {
                    Caption = 'Exam';
                    Editable = false;
                }
                field("Unit Grade"; Rec."Unit Grade")
                {
                    Editable = false;
                }
                field("Marks Status"; Rec."Marks Status")
                {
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
                field(CAT5; Sc[6])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[6];
                    Caption = 'CAT5';
                    Visible = FieldVisible6;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[6], MATRIX_CaptionSet[6], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT6; Sc[7])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[7];
                    Caption = 'CAT6';
                    Visible = FieldVisible7;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[7], MATRIX_CaptionSet[7], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT7; Sc[8])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[8];
                    Caption = 'CAT7';
                    Visible = FieldVisible8;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[8], MATRIX_CaptionSet[8], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT8; Sc[9])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[9];
                    Caption = 'CAT8';
                    Visible = FieldVisible9;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[9], MATRIX_CaptionSet[9], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT9; Sc[10])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[10];
                    Caption = 'CAT9';
                    Visible = FieldVisible10;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[10], MATRIX_CaptionSet[10], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT10; Sc[11])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[11];
                    Caption = 'CAT10';
                    Visible = FieldVisible11;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[11], MATRIX_CaptionSet[11], ExamCat);
                        REc.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT11; Sc[12])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[12];
                    Caption = 'CAT11';
                    Visible = FieldVisible12;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[12], MATRIX_CaptionSet[12], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        REc.VALIDATE("Total Score");
                    end;
                }
                field(CAT12; Sc[13])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[13];
                    Caption = 'CAT12';
                    Visible = FieldVisible13;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[13], MATRIX_CaptionSet[13], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT13; Sc[14])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[14];
                    Caption = 'CAT13';
                    Visible = FieldVisible14;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[14], MATRIX_CaptionSet[14], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT14; Sc[15])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[15];
                    Caption = 'CAT14';
                    Visible = FieldVisible15;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[15], MATRIX_CaptionSet[15], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        REc.VALIDATE("Total Score");
                    end;
                }
                field(CAT15; Sc[16])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[16];
                    Caption = 'CAT15';
                    Visible = FieldVisible16;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[16], MATRIX_CaptionSet[16], ExamCat);
                        Rec.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT16; Sc[17])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[17];
                    Caption = 'CAT16';
                    Visible = FieldVisible17;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[17], MATRIX_CaptionSet[17], ExamCat);
                        REc.CALCFIELDS("Total Score");
                        Rec.VALIDATE("Total Score");
                    end;
                }
                field(CAT17; Sc[18])
                {
                    CaptionClass = '3,' + MATRIX_CaptionSet[18];
                    Caption = 'CAT17';
                    Visible = FieldVisible18;

                    trigger OnValidate()
                    begin
                        UpdateMarks(Sc[18], MATRIX_CaptionSet[18], ExamCat);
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
                action("Import Results")
                {
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin

                        IF Rec.GETFILTER("Programme Filter") = '' THEN
                            //ERROR('You must specify the Programme filter.');

                            IF (StageFilter) = '' THEN
                                ERROR('You must specify the Stage filter.');

                        IF (UnitFilter) = '' THEN
                            ERROR('You must specify the Unit filter.');



                        IF (SemesterFilter) = '' THEN
                            ERROR('You must specify the semester filter.');

                        UnitsR.RESET;
                        UnitsR.SETFILTER(UnitsR."Programme Code", REC.Programme);
                        UnitsR.SETFILTER(UnitsR.Code, Rec.Unit);
                        IF UnitsR.FIND('-') THEN BEGIN
                            IF UnitsR.Submited = TRUE THEN
                                ERROR('The marks have already been submited.');
                        END;





                        GenSetup.GET;
                        GenSetup."Impt. Programme" := ProgrammeFilter;
                        GenSetup."Impt. Unit" := UnitFilter;
                        GenSetup."Impt. Category" := ExamType1;
                        GenSetup."Impt. Staff" := LecCode;
                        GenSetup."Impt. Semester" := SemesterFilter;
                        GenSetup."Impt. Stage" := StageFilter;
                        GenSetup."Impt. RegID" := Rec."Reg. Transacton ID";
                        GenSetup.MODIFY;
                        COMMIT;
                        XMLPORT.RUN(50012);
                    end;
                }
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
                                StudUnits."Exam Status" := StudUnits."Exam Status"::Faculty;
                                StudUnits.MODIFY;
                            UNTIL StudUnits.NEXT = 0;
                        END;

                        ExamResults.RESET;
                        ExamResults.SETRANGE(ExamResults.Programme, Rec.Programme);
                        ExamResults.SETRANGE(ExamResults.Stage, REC.Stage);
                        ExamResults.SETRANGE(ExamResults.Unit, Rec.Unit);
                        ExamResults.SETRANGE(ExamResults.Semester, Rec.GETFILTER("Semester Filter"));
                        IF ExamResults.FIND('-') THEN BEGIN
                            REPEAT
                                ExamResults.Submitted := TRUE;
                            UNTIL ExamResults.NEXT = 0;
                        END;

                        MESSAGE('Marks submitted successfully.');
                    end;
                }
            }
            action("Change Password")
            {
                Caption = 'Change Password';
                Enabled = FunctEnabled;
                Image = Log;
                Promoted = true;
            }
        }
    }

    trigger OnOpenPage()
    begin
        PassOk := FALSE;
    end;

    var
        ExamHeader: Integer;
        ProgrammeFilter: Code[20];
        StageFilter: Code[20];
        SemesterFilter: Code[20];
        UnitFilter: Code[20];
        StudUnits: Record "Student Units";
        ExamCategory: Code[20];
        ExamCategory1: Code[20];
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
        Sc: array[20] of Decimal;
        ExamCat: Code[20];
        ProgRec: Record Programme;
        ExamsSetup: Record "Exams Setup";
        ExamType: Code[10];
        GenSetup: Record "General Set-Up";
        XxScore: Decimal;
        OriginalUser: Code[50];
        EntryDate: Date;
        ExamContrib: Decimal;
        MaxScore: Decimal;
        xxContrib: Decimal;
        Captions: Integer;
        MATRIX_CaptionSet: array[20] of Code[20];
        i: Integer;
        FieldVisible1: Boolean;
        FieldVisible2: Boolean;
        FieldVisible3: Boolean;
        FieldVisible4: Boolean;
        FieldVisible5: Boolean;
        FieldVisible6: Boolean;
        FieldVisible7: Boolean;
        FieldVisible8: Boolean;
        FieldVisible9: Boolean;
        FieldVisible10: Boolean;
        FieldVisible11: Boolean;
        FieldVisible12: Boolean;
        FieldVisible13: Boolean;
        FieldVisible14: Boolean;
        FieldVisible15: Boolean;
        FieldVisible16: Boolean;
        FieldVisible17: Boolean;
        FieldVisible18: Boolean;
        SemRec: Record Semester;
        LastEntry: Integer;
        CreditHrs: Decimal;
        PName: Text[250];
        SName: Text[250];
        UName: Text[250];
        ExamPeriod: Record "Exam Periods";
        ExamsCanceled: Record "Exams Canceled";
        LastLine: Integer;
        Students: Record Customer;
        Name: Text;
        GradEditable: Boolean;
        ExamPeriodFilter: Code[20];
        IntakeFilter: Code[20];
        ExamType1: Code[20];
        ExamCat1: Record "Exam Category";
        ProgStage: Record "Programme Stages";
        PUnits: Record "Units/Subjects.";

    procedure GetExamCaption(_ExamCategory: Code[20])
    begin
        FieldVisible1 := FALSE;
        FieldVisible2 := FALSE;
        FieldVisible3 := FALSE;
        FieldVisible4 := FALSE;
        FieldVisible5 := FALSE;
        FieldVisible6 := FALSE;
        FieldVisible7 := FALSE;
        FieldVisible8 := FALSE;
        FieldVisible9 := FALSE;
        FieldVisible10 := FALSE;
        FieldVisible11 := FALSE;
        FieldVisible12 := FALSE;
        FieldVisible13 := FALSE;
        FieldVisible14 := FALSE;
        FieldVisible15 := FALSE;
        FieldVisible16 := FALSE;
        FieldVisible17 := FALSE;
        FieldVisible18 := FALSE;
        i := 0;

        ExamsSetup.RESET;
        ExamsSetup.SETRANGE(ExamsSetup.Category, _ExamCategory);
        IF ExamsSetup.FIND('-') THEN BEGIN
            REPEAT

                i := i + 1;
                IF i < 20 THEN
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
                IF i = 6 THEN
                    FieldVisible6 := TRUE;
                IF i = 7 THEN
                    FieldVisible7 := TRUE;
                IF i = 8 THEN
                    FieldVisible8 := TRUE;
                IF i = 9 THEN
                    FieldVisible9 := TRUE;
                IF i = 10 THEN
                    FieldVisible10 := TRUE;
                IF i = 11 THEN
                    FieldVisible11 := TRUE;
                IF i = 12 THEN
                    FieldVisible12 := TRUE;
                IF i = 13 THEN
                    FieldVisible13 := TRUE;
                IF i = 14 THEN
                    FieldVisible14 := TRUE;
                IF i = 15 THEN
                    FieldVisible15 := TRUE;
                IF i = 16 THEN
                    FieldVisible16 := TRUE;
                IF i = 17 THEN
                    FieldVisible17 := TRUE;
                IF i = 18 THEN
                    FieldVisible18 := TRUE;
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

        IF ExamCategory1 = '' THEN
            ERROR('You must specify the Exam Category');

        IF StageFilter = '' THEN
            ERROR('You must specify the Stage filter');

        //IF ExamPeriod.GET(GETFILTER("Exam Period Filter")) THEN JK
        IF ExamPeriod.GET(ExamPeriodFilter) THEN
            IF ExamPeriod.DeadLine > TODAY THEN ERROR('Please note the Selected Exam Period is Expired!');

        UnitsR.RESET;
        UnitsR.SETRANGE(UnitsR."Programme Code", rEC.Programme);
        UnitsR.SETRANGE(UnitsR.Code, Rec.Unit);
        IF UnitsR.FIND('-') THEN BEGIN
            IF UnitsR.Submited = TRUE THEN
                ERROR('The marks have already been submited.');
        END;

        //MESSAGE(FORMAT(score));
        IF Score < 0 THEN ERROR('Marks Can Not be Less than Zero');
        ExamsSetup.RESET;
        ExamsSetup.SETRANGE(ExamsSetup.Category, ExamCategory1);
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

        /*ExamResults.RESET;
        IF ExamResults.FIND('-') THEN BEGIN
        LastLine:=ExamResults."Line No"+10;
        MESSAGE(FORMAT(ExamResults."Line No"));
        MESSAGE(FORMAT(ExamResults));
        END;
        //MESSAGE('Exam Category %1 MArksType %2',ExamCategory,MarksType);
        MESSAGE(FORMAT(LastLine));*/

        ExamsSetup.RESET;
        ExamsSetup.SETRANGE(ExamsSetup.Category, ExamCategory1);
        ExamsSetup.SETRANGE(ExamsSetup.Code, MarksType);
        IF ExamsSetup.FIND('-') THEN BEGIN
            ExamType := FORMAT(ExamsSetup.Type);
        END;

        ExamResults.RESET;
        ExamResults.SETRANGE(ExamResults."Reg. Transaction ID", Rec."Reg. Transacton ID");
        ExamResults.SETRANGE(ExamResults."Student No.", Rec."Student No.");
        ExamResults.SETRANGE(ExamResults.Programme, ProgrammeFilter);
        ExamResults.SETRANGE(ExamResults.Stage, StageFilter);
        ExamResults.SETRANGE(ExamResults.Unit, UnitFilter);
        ExamResults.SETRANGE(ExamResults.Semester, SemesterFilter);
        ExamResults.SETRANGE(ExamResults.ExamType, ExamType1);
        ExamResults.SETRANGE(Cancelled, FALSE);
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

        //Student No.,Programme,Stage,Unit,Semester,ExamType,Line No
        //MESSAGE(FORMAT(ExamType));
        ExamResults.INIT;
        ExamResults."Reg. Transaction ID" := Rec."Reg. Transacton ID";
        ExamResults."Student No." := Rec."Student No.";
        ExamResults.Programme := Rec.Programme;
        ExamResults.Stage := Rec.Stage;
        ExamResults.Unit := REC.Unit;
        ExamResults.Semester := SemesterFilter;
        ExamResults.Score := Score;
        ExamResults.Exam := ExamType;
        ExamResults.ExamType := ExamType1;//CurrForm.Matrix.MatrixRec.Code;
        //ExamResults.VALIDATE(ExamResults.Score);
        ExamResults."Last Edited By" := USERID;
        ExamResults."Last Edited On" := TODAY;
        ExamResults."Original Score" := XxScore;
        ExamResults.UserID := OriginalUser;
        ExamResults."Exam Period" := ExamPeriodFilter;
        ExamResults."Line No" := LastLine;
        ExamResults.INSERT;

    end;

    local procedure ProgrammeValidate()
    begin
        IF PassOk = FALSE THEN
            ERROR('You must enter the right log in information for you to proceed.');

        PSemester.RESET;
        PSemester.SETRANGE(PSemester."Programme Code", ProgrammeFilter);
        PSemester.SETRANGE(PSemester.Current, TRUE);
        IF PSemester.FIND('-') THEN BEGIN
            Rec.SETFILTER("Semester Filter", PSemester.Semester);
            Rec.VALIDATE("Semester Filter");
            //SETRANGE(Semester,GETFILTER("Semester Filter"));
        END;

        NoStud := 0;
        PName := '';
        SName := '';
        UName := '';
        IF Prog.GET(ProgrammeFilter) THEN
            PName := Prog.Description;

        CurrPage.UPDATE;
    end;

    local procedure UnitFilterValidate()
    begin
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
        //UName:='';
        NoStud := 0;
        UnitsR.RESET;
        UnitsR.SETRANGE(UnitsR."Programme Code", ProgrammeFilter);
        UnitsR.SETRANGE(UnitsR.Code, UnitFilter);
        IF UnitsR.FIND('-') THEN BEGIN
            UnitsR.CALCFIELDS(UnitsR."Students Registered");
            //UName:=UnitsR.Desription;
            //NoStud:=UnitsR."Students Registered";
        END;
    end;

    local procedure SemesterFilterValidate()
    begin
        IF SemesterFilter <> '' THEN
            REC."Semester Filter" := SemesterFilter;

        Rec.SETRANGE(Semester, SemesterFilter);

        UnitsR.RESET;
        UnitsR.SETRANGE(UnitsR."Programme Code", ProgrammeFilter);
        UnitsR.SETRANGE(UnitsR."Stage Code", StageFilter);
        UnitsR.SETRANGE(UnitsR.Code, UnitFilter);
        UnitsR.SETFILTER(UnitsR."Semester Filter", SemesterFilter);
        IF UnitsR.FIND('-') THEN BEGIN
            UnitsR.CALCFIELDS(UnitsR."Students Registered");
            NoStud := UnitsR."Students Registered";
        END;

        Lect := '';

        LUnits.RESET;
        LUnits.SETRANGE(LUnits.Programme, ProgrammeFilter);
        LUnits.SETRANGE(LUnits.Stage, StaffFilter);
        LUnits.SETRANGE(LUnits.Unit, UnitFilter);
        LUnits.SETRANGE(LUnits.Semester, SemesterFilter);
        IF LUnits.FIND('-') THEN BEGIN
            IF Employee.GET(LUnits.Lecturer) THEN
                Lect := Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name";
        END;
    end;
}

