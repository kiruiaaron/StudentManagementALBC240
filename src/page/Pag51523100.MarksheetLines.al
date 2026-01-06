page 51523100 "Marksheet Lines"
{
    DeleteAllowed = false;
    PageType = ListPart;
    SourceTable = "Student Units";
    SourceTableView = SORTING("Reg. Transacton ID", "Student No.")
                      WHERE(Taken = CONST(true),
                            "Exam Status" = CONST(Lecturer));

    layout
    {
        area(content)
        {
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
    }

    trigger OnAfterGetRecord()
    begin
        // GetExamCaption;
        Rec.RESET;

        // SETFILTER(Programme,ProgrammeFilter);
        // SETFILTER(Stage,StageFilter);
        Rec.SETFILTER(Semester, SemesterFilter);
        Rec.SETFILTER(Unit, UnitFilter);
        REc.SETFILTER("Student No.", "Student No Filter");
        //SETFILTER("Unit Class",ClassFilter);
        REc.CALCFIELDS("Exam Marks");
        //CALCFIELDS("CAT-1");
        //CALCFIELDS("CAT-2");
        /*
          FOR i:=1 TO 5 DO BEGIN
          IF MATRIX_CaptionSet[i]='EXAM' THEN
          Sc[i]:="Exam Marks";
          IF MATRIX_CaptionSet[i]='CAT' THEN
          Sc[i]:="CAT Total Marks";
        
          IF MATRIX_CaptionSet[i]='CAT1' THEN
          Sc[i]:="CAT-1";
          IF MATRIX_CaptionSet[i]='CAT2' THEN
          Sc[i]:="CAT-2";
        
          END;
          i:=0;
        */

    end;

    trigger OnInit()
    begin
        GradEditable := TRUE;
    end;

    trigger OnOpenPage()
    begin
        GradEditable := TRUE;
    end;

    var
        Sc: array[5] of Decimal;
        ProgrammeFilter: Code[20];
        StageFilter: Code[20];
        SemesterFilter: Code[20];
        UnitFilter: Code[20];
        ExamCat: Code[20];
        "Student No Filter": Code[20];
        ClassFilter: Code[20];
        Creg: Record "Course Registration";
        StudUnits: Record "Student Units";
        UnitsR: Record "Units/Subjects";
        ExamResults: Record "Exam Results";
        ProgRec: Record Programme;
        ExamsSetup: Record "Exams Setup";
        ExamType: Option Assignment,CAT,"Final Exam",Supplementary,Special;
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
        RegisterFor: Option Stage,"Unit/Subject",Supplementary;
        CreditHrs: Decimal;
        GradEditable: Boolean;

    procedure Load(_ProgrammeFilter: Code[20]; _StageFilter: Code[20]; _SemesterFilter: Code[20]; _UnitFilter: Code[20]; _ExamCategory: Code[20]; _RegisterFor: Option Stage,"Unit/Subject",Supplementary; "_Student No": Code[20]; _ClassFilter: Code[20])
    begin
        ProgrammeFilter := _ProgrammeFilter;
        StageFilter := _StageFilter;
        SemesterFilter := _SemesterFilter;
        UnitFilter := _UnitFilter;
        ExamCat := _ExamCategory;
        RegisterFor := _RegisterFor;
        "Student No Filter" := "_Student No";
        ClassFilter := _ClassFilter;
        Rec.RESET;
    end;

    procedure GetExamCaption(_ExamCategory: Code[20])
    begin
        FieldVisible1 := FALSE;
        FieldVisible2 := FALSE;
        FieldVisible3 := FALSE;
        FieldVisible4 := FALSE;
        FieldVisible5 := FALSE;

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
        /*
         ExamCategory:=ExamCat;
        
        IF ExamCategory= '' THEN
        ERROR('You must specify the Exam category filter.');
        
        IF UnitFilter = '' THEN
        ERROR('You must specify the Unit filter.');
        
        CreditHrs:=0;
        
        IF SemesterFilter = '' THEN
        ERROR('You must specify the semester filter.');
        
        SemRec.GET(SemesterFilter);
        {IF MarksType='EXAM' THEN
        IF SemRec."Lock CAT Editting"=TRUE THEN ERROR('Please note that editting of Exam Marks for the selected period has been locked')
        ELSE
        IF SemRec."Lock CAT Editting"=TRUE THEN ERROR('Please note that editting of CAT Marks for the selected period has been locked');
        }
        //IF PeriodCode='' THEN
        //ERROR('You must specify the Exam Period.');
        
        UnitsR.RESET;
        UnitsR.SETRANGE(UnitsR."Programme Code",ProgrammeFilter);
        UnitsR.SETRANGE(UnitsR.Code,UnitFilter);
        IF UnitsR.FIND('-') THEN BEGIN
        IF UnitsR.Submited =TRUE THEN
        ERROR('The marks have already been submited.');
        END;
        
        //MESSAGE(FORMAT(score));
        IF Score<0 THEN ERROR('Marks Can Not be Less than Zero');
        ExamsSetup.RESET;
        ExamsSetup.SETFILTER(ExamsSetup.Category,ExamCategory);
        ExamsSetup.SETRANGE(ExamsSetup.Code,MarksType);
        IF ExamsSetup.FIND('-') THEN BEGIN
        IF Score > ExamsSetup."Max. Score" THEN
        ERROR('You Cant Enter Score Above The Maximum Score. The Maximum Score is '+FORMAT(ExamsSetup."Max. Score"));
        IF ExamsSetup.Type = ExamsSetup.Type::"3" THEN BEGIN
        IF "Allow Supplementary" = FALSE THEN
        ERROR('Student not allowed to sit supplementary.');
        END;
        END;
        
        
        
        
        
        {/////////////Comment checks
        
        ExamsSetup.RESET;
        ExamsSetup.SETRANGE(ExamsSetup.Category,ExamCategory);
        ExamsSetup.SETRANGE(ExamsSetup.Code,CurrForm.Matrix.MatrixRec.Code);
        IF ExamsSetup.FIND('-') THEN BEGIN
        IF ExamsSetup.Type = ExamsSetup.Type::"Final Exam" THEN BEGIN
        //Check Fee Bal
        IF Cust.GET("Student No.") THEN BEGIN
        Cust.CALCFIELDS(Cust."Balance (LCY)");
        IF Cust."Balance (LCY)" > 0 THEN
        ERROR('Student has a fee balance.');
        
        //Check if CAT done
        Exams.RESET;
        Exams.SETRANGE(Exams.Category,ExamCategory);
        Exams.SETRANGE(Exams.Type,Exams.Type::CAT);
        IF Exams.FIND('-') THEN BEGIN
        REPEAT
        EResults.RESET;
        EResults.SETRANGE(EResults."Student No.","Student No.");
        EResults.SETRANGE(EResults.Programme,Programme);
        EResults.SETRANGE(EResults.Unit,Unit);
        EResults.SETRANGE(EResults.Semester,GETFILTER("Semester Filter"));
        EResults.SETRANGE(EResults.Exam,Exams.Code);
        EResults.SETFILTER(EResults.Score,'>0');
        IF EResults.FIND('-') = FALSE THEN
        ERROR('%1 not done.',Exams.Desription);
        
        
        UNTIL Exams.NEXT = 0;
        END;
        
        
        END;
        
        UnitsR.RESET;
        UnitsR.SETRANGE(UnitsR."Programme Code",Programme);
        UnitsR.SETRANGE(UnitsR.Code,Unit);
        IF UnitsR.FIND('-') THEN BEGIN
        IF UnitsR."Credit Hours" > 0 THEN BEGIN
        IF Attendance < (0.75*UnitsR."Credit Hours") THEN
        ERROR('Student attendance less than the minimum required (75 Percent).');
        END;
        END;
        END;
        
        IF Score > ExamsSetup."Max. Score" THEN
        ERROR('You cant enter score above the maximum score.');
        IF ExamsSetup.Type = ExamsSetup.Type::Supplementary THEN BEGIN
        IF "Allow Supplementary" = FALSE THEN
        ERROR('Student not allowed to sit supplementary.');
        END;
        END;
        
        
        
        IF (GETFILTER("Exam Type") ='SPECIAL') OR (GETFILTER("Exam Type") ='SUPPLEMENTARY') THEN
        IF CurrForm.Matrix.MatrixRec.Code<> 'EXAM' THEN
        ERROR('Please note that CAT is not allowed for SPECIAL and SUPPLEMENTARY Exams ');
        }
        ProgRec.GET(Programme);
        //ProgRec.TESTFIELD(ProgRec."Exam Category");
        ExamsSetup.RESET;
        ExamsSetup.SETFILTER(ExamsSetup.Category,ExamCategory);
        ExamsSetup.SETRANGE(ExamsSetup.Code,MarksType);
        IF ExamsSetup.FIND('-') THEN BEGIN
        ExamType:=ExamsSetup.Type;
        MaxScore:=ExamsSetup."Max. Score";
        ExamContrib:=ExamsSetup."% Contrib. Final Score";
        END;
        
        
        OriginalUser:=USERID;
        
        ExamsSetup.RESET;
        ExamsSetup.SETFILTER(ExamsSetup.Category,ExamCategory);
        ExamsSetup.SETRANGE(ExamsSetup.Code,MarksType);
        IF ExamsSetup.FIND('-') THEN BEGIN
        
        
              ExamResults.RESET;
              //ExamResults.SETRANGE(ExamResults."Reg. Transaction ID","Reg. Transacton ID");
              //ExamResults.SETRANGE(ExamResults."Posting Group","Student No.");
              ExamResults.SETRANGE(ExamResults."Document Type",Programme);
              ExamResults.SETRANGE(ExamResults."Buy-from Vendor No.",Stage);
              ExamResults.SETRANGE(ExamResults."Document No.",Unit);
              ExamResults.SETRANGE(ExamResults."Line No.",SemesterFilter);
              //ExamResults.SETRANGE(ExamResults.ExamType,MarksType);
              IF ExamResults.FIND('-') THEN BEGIN
        
              REPEAT
              XxScore:=ExamResults.Type;
              xxContrib:=(XxScore*ExamContrib)/MaxScore;
              OriginalUser:=ExamResults.UserID;
              ExamResults.Cancelled:=TRUE;
              ExamResults."Cancelled By":=USERID;
              ExamResults."Cancelled Date":=TODAY;
              ExamResults.MODIFY;
              UNTIL ExamResults.NEXT=0;
              END;
          END ELSE BEGIN
              ExamResults.RESET;
              //ExamResults.SETRANGE(ExamResults."Reg. Transaction ID","Reg. Transacton ID");
              ExamResults.SETRANGE(ExamResults."Posting Group","Student No.");
              ExamResults.SETRANGE(ExamResults."Document Type",Programme);
              ExamResults.SETRANGE(ExamResults."Buy-from Vendor No.",Stage);
              ExamResults.SETRANGE(ExamResults."Document No.",Unit);
              ExamResults.SETRANGE(ExamResults."Line No.",SemesterFilter);
              ExamResults.SETRANGE(ExamResults.ExamType,MarksType);
              IF ExamResults.FIND('-') THEN BEGIN
        
              REPEAT
              XxScore:=ExamResults.Type;
              xxContrib:=(XxScore*ExamContrib)/MaxScore;
              OriginalUser:=ExamResults.UserID;
              ExamResults.Cancelled:=TRUE;
              ExamResults."Cancelled By":=USERID;
              ExamResults."Cancelled Date":=TODAY;
              ExamResults.MODIFY;
              UNTIL ExamResults.NEXT=0;
              END;
          END;
        
        END;
        
        //Get Credit Hours
        UnitsR.RESET;
        UnitsR.SETRANGE(UnitsR."Line No.",Programme);
        UnitsR.SETRANGE(UnitsR."Teller Name",Unit);
        IF UnitsR.FIND('-') THEN
        CreditHrs:=UnitsR."Account Name";
        
        
        ExamResults.RESET;
        IF ExamResults.FIND('-') THEN
        LastEntry:=ExamResults.COUNT;
        
        CALCFIELDS("Total Score");
        //IF ("Total Score" > 0)  THEN BEGIN
        
        ExamResults.INIT;
        ExamResults."Location Code":="Reg. Transacton ID";
        ExamResults."Posting Group":="Student No.";
        ExamResults."Document Type":=Programme;
        ExamResults."Buy-from Vendor No.":=Stage;
        ExamResults."Document No.":=Unit;
        ExamResults."Credit Hours":=CreditHrs;
        ExamResults."Line No.":=SemesterFilter;
        ExamResults.Type:=Score;
        ExamResults."No.":=FORMAT(MarksType);
        ExamResults.ExamType:=MarksType;
        ExamResults.Category:=ExamCategory;
        ExamResults."Grading Key":="Grading Key";
        //ExamResults.VALIDATE(ExamResults.Score);
        ExamResults.Description:=(Score*ExamContrib)/MaxScore;
        ExamResults.UserID:=OriginalUser;
        ExamResults."Last Edited By":=USERID;
        ExamResults."Last Edited On":=TODAY;
        ExamResults."Original Score":=XxScore;
        ExamResults."Original Contribution":=xxContrib;
        ExamResults."Entry No":=LastEntry+1;
        ExamResults.INSERT;
        //END;*/

    end;

    procedure UpdateGradeKey(MarksType: Code[20]; ExamCategory: Code[20])
    begin
        /*ExamCategory:=ExamCat;
        
        IF ExamCategory= '' THEN
        ERROR('You must specify the Exam category filter.');
        
        IF UnitFilter = '' THEN
        ERROR('You must specify the Unit filter.');
        
        CreditHrs:=0;
        
        IF SemesterFilter = '' THEN
        ERROR('You must specify the semester filter.');
        
        SemRec.GET(SemesterFilter);
        IF MarksType='EXAM' THEN
        IF SemRec."Lock CAT Editting"=TRUE THEN ERROR('Please note that editting of Exam Marks for the selected period has been locked')
        ELSE
        IF SemRec."Lock CAT Editting"=TRUE THEN ERROR('Please note that editting of CAT Marks for the selected period has been locked');
        
        
        UnitsR.RESET;
        UnitsR.SETRANGE(UnitsR."Line No.",ProgrammeFilter);
        UnitsR.SETRANGE(UnitsR."Teller Name",UnitFilter);
        IF UnitsR.FIND('-') THEN BEGIN
        IF UnitsR.Submited =TRUE THEN
        ERROR('The marks have already been submited.');
        END;
        
        //MESSAGE(FORMAT(score));
        //IF Score<0 THEN ERROR('Marks Can Not be Less than Zero');
        ExamsSetup.RESET;
        ExamsSetup.SETFILTER(ExamsSetup.Category,ExamCategory);
        ExamsSetup.SETRANGE(ExamsSetup.Code,MarksType);
        IF ExamsSetup.FIND('-') THEN BEGIN
        //IF Score > ExamsSetup."Max. Score" THEN
        //ERROR('You Cant Enter Score Above The Maximum Score. The Maximum Score is '+FORMAT(ExamsSetup."Max. Score"));
        IF ExamsSetup.Type = ExamsSetup.Type::"3" THEN BEGIN
        IF "Allow Supplementary" = FALSE THEN
        ERROR('Student not allowed to sit supplementary.');
        END;
        END;
        
        
        
        
        
        ProgRec.GET(Programme);
        //ProgRec.TESTFIELD(ProgRec."Exam Category");
        ExamsSetup.RESET;
        ExamsSetup.SETFILTER(ExamsSetup.Category,ExamCategory);
        ExamsSetup.SETRANGE(ExamsSetup.Code,MarksType);
        IF ExamsSetup.FIND('-') THEN BEGIN
        ExamType:=ExamsSetup.Type;
        MaxScore:=ExamsSetup."Max. Score";
        ExamContrib:=ExamsSetup."% Contrib. Final Score";
        END;
        
        
        OriginalUser:=USERID;
        
        //Message ('Cate %1 MarksType %2',ExamCategory,MarksType);
        
        ExamsSetup.RESET;
        ExamsSetup.SETFILTER(ExamsSetup.Category,ExamCategory);
        ExamsSetup.SETRANGE(ExamsSetup.Code,'EXAM');
        IF ExamsSetup.FIND('-') THEN BEGIN
        //Message (format(ExamsSetup.Code));
          IF ExamsSetup."Final Mark" THEN BEGIN
              ExamResults.RESET;
              //ExamResults.SETRANGE(ExamResults."Reg. Transaction ID","Reg. Transacton ID");
              ExamResults.SETRANGE(ExamResults."Posting Group","Student No.");
              ExamResults.SETRANGE(ExamResults."Document Type",Programme);
              ExamResults.SETRANGE(ExamResults."Buy-from Vendor No.",Stage);
              ExamResults.SETRANGE(ExamResults."Document No.",Unit);
              ExamResults.SETRANGE(ExamResults."Line No.",SemesterFilter);
              ExamResults.SETRANGE(ExamResults.ExamType,'EXAM');
              IF ExamResults.FIND('-') THEN BEGIN
        
              REPEAT
              XxScore:=ExamResults.Type;
              xxContrib:=(XxScore*ExamContrib)/MaxScore;
              OriginalUser:=ExamResults.UserID;
              ExamResults.Cancelled:=TRUE;
              ExamResults."Cancelled By":=USERID;
              ExamResults."Cancelled Date":=TODAY;
              ExamResults.MODIFY;
              UNTIL ExamResults.NEXT=0;
              END;
          END ELSE BEGIN
              ExamResults.RESET;
              //ExamResults.SETRANGE(ExamResults."Reg. Transaction ID","Reg. Transacton ID");
              ExamResults.SETRANGE(ExamResults."Posting Group","Student No.");
              ExamResults.SETRANGE(ExamResults."Document Type",Programme);
              ExamResults.SETRANGE(ExamResults."Buy-from Vendor No.",Stage);
              ExamResults.SETRANGE(ExamResults."Document No.",Unit);
              ExamResults.SETRANGE(ExamResults."Line No.",SemesterFilter);
              ExamResults.SETRANGE(ExamResults.ExamType,'EXAM');
              IF ExamResults.FIND('-') THEN BEGIN
        
              REPEAT
              XxScore:=ExamResults.Type;
              xxContrib:=0;//(XxScore*ExamContrib)/MaxScore;
              OriginalUser:=ExamResults.UserID;
              ExamResults.Cancelled:=TRUE;
              ExamResults."Cancelled By":=USERID;
              ExamResults."Cancelled Date":=TODAY;
              ExamResults.MODIFY;
              UNTIL ExamResults.NEXT=0;
              END;
          END;
        
        END;
        
        //Get Credit Hours
        UnitsR.RESET;
        UnitsR.SETRANGE(UnitsR."Line No.",Programme);
        UnitsR.SETRANGE(UnitsR."Teller Name",Unit);
        IF UnitsR.FIND('-') THEN
        CreditHrs:=UnitsR."Account Name";
        
        ExamResults.RESET;
        IF ExamResults.FIND('-') THEN
        LastEntry:=ExamResults.COUNT;
        
        CALCFIELDS("Total Score");
        IF (("Total Score" = 0) AND ("Grading Key" <> '')) THEN BEGIN
        ExamResults.INIT;
        ExamResults."Location Code":="Reg. Transacton ID";
        ExamResults."Posting Group":="Student No.";
        ExamResults."Document Type":=Programme;
        ExamResults."Buy-from Vendor No.":=Stage;
        ExamResults."Document No.":=Unit;
        ExamResults."Credit Hours":=CreditHrs;
        ExamResults."Line No.":=SemesterFilter;
        ExamResults.Type:=0;
        ExamResults."No.":=FORMAT(MarksType);
        ExamResults.ExamType:=MarksType;
        ExamResults.Category:=ExamCategory;
        ExamResults."Grading Key":="Grading Key";
        //ExamResults.VALIDATE(ExamResults.Score);
        ExamResults.Description:=0;//(Score*ExamContrib)/MaxScore;
        ExamResults.UserID:=OriginalUser;
        ExamResults."Last Edited By":=USERID;
        ExamResults."Last Edited On":=TODAY;
        ExamResults."Original Score":=XxScore;
        ExamResults."Original Contribution":=xxContrib;
        ExamResults."Entry No":=LastEntry+1;
        ExamResults.INSERT;
        END;
        */

    end;
}

