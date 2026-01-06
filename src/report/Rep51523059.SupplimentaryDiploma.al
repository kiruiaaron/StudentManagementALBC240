

report 51523059 "Supplimentary-Diploma"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Supplimentary-Diploma.rdlc';

    dataset
    {
        dataitem("Student Units"; "Student Units")
        {
            DataItemTableView = SORTING(Programme, Stage, Unit, "Reg. Transacton ID", "Student No.", Semester);
            RequestFilterFields = Programme, Semester, Stage;
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(Rcount_; Rcount)
            {
            }
            column(StudentNo_; "Student Units"."Student No.")
            {
            }
            column(Semester_; "Student Units".Semester)
            {
            }
            column(Prog_; "Student Units".Programme)
            {
            }
            column(Campus_; "Student Units".Campus)
            {
            }
            column(Stage_; "Student Units".Stage)
            {
            }
            column(StudentType_; "Student Units"."Student Type")
            {
            }
            column(Unit_; "Student Units".Unit)
            {
            }
            column(TotalScore_; "Student Units"."Total Score")
            {
            }

            trigger OnAfterGetRecord()
            begin


                "Student Units".CALCFIELDS("Programme Category");
                "Student Units".CALCFIELDS("Project Unit");
                IF "Student Units"."Programme Category" <> "Student Units"."Programme Category"::Postgraduate THEN BEGIN
                    IF "Student Units"."Project Unit" = FALSE THEN BEGIN
                        IF "Student Units"."Repeat Unit" = FALSE THEN BEGIN
                            IF (COPYSTR("Student Units".Semester, 7, 2)) > '14' THEN BEGIN
                                "Student Units".CALCFIELDS("Student Units"."CAT Total Marks");
                                "Student Units".CALCFIELDS("Student Units"."Exam Marks");
                                "Student Units".CALCFIELDS("Student Units"."Ass Total Marks");
                                IF ("Student Units"."CAT Total Marks" = 0) OR ("Student Units"."Exam Marks" = 0) OR ("Student Units"."Ass Total Marks" = 0) THEN BEGIN
                                    ExStatus := 'INC';
                                    // "Student Units".Remarks:='INCOMPLETE';
                                    CurrReport.SKIP;
                                END;
                            END;
                        END;
                    END;
                END;



                IF Prog.GET("Student Units".Programme) THEN
                    Prog.TESTFIELD(Prog."Exam Category");

                IF "Student Units"."Total Score" > 0 THEN BEGIN
                    Gradings.RESET;
                    Gradings.SETRANGE(Gradings.Category, Prog."Exam Category");

                    ExStatus := '';

                    IF Gradings.FIND('-') THEN BEGIN
                        ExitDo := FALSE;
                        REPEAT
                            IF "Student Units"."Total Score" < LastScore THEN BEGIN
                                IF ExitDo = FALSE THEN BEGIN
                                    ExitDo := TRUE;
                                    Grade := LastGrade;
                                    Remarks := ExStatus;
                                END;
                            END;
                            LastGrade := Gradings.Grade;
                            LastScore := Gradings."Up to";
                            IF Gradings.Failed = TRUE THEN
                                ExStatus := 'Supps'
                            ELSE
                                ExStatus := Gradings.Remarks;

                        UNTIL Gradings.NEXT = 0;

                        IF ExitDo = FALSE THEN BEGIN
                            Gradings2.RESET;
                            Gradings2.SETRANGE(Gradings2.Category, Prog."Exam Category");
                            IF Gradings2.FIND('+') THEN BEGIN
                                Grade := Gradings2.Grade;
                                Remarks := Gradings2.Remarks;
                            END;
                        END;

                    END;
                END;

                IF ("Student Units"."Total Score" > 0) AND ("Student Units"."Total Score" < 50) THEN
                    ExStatus := 'SUPP' ELSE BEGIN
                    IF "Student Units"."Total Score" >= 50 THEN
                        ExStatus := 'PASS' ELSE
                        ExStatus := 'NOT DONE'
                END;


                IF ("Student Units"."Total Score" >= 50) OR ("Student Units"."Total Score" = 0) THEN
                    CurrReport.SKIP;

                /*IF "Student Units"."Total Score"=0 THEN BEGIN
                //ColumnV[i] :="Student Units".Unit;
                //ColumnK[i] :='-';
                ExStatus:='INC';
                CurrReport.SKIP;
                END;
                 */
                Rcount := Rcount + 1;

            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        Rcount := 0;
    end;

    var
        Rcount: Integer;
        ExStatus: Code[20];
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Cust: Record Customer;
        Prog: Record Programme;
        Stages: Record "Programme Stages";
        RFound: Boolean;
        UDesc: Text[200];
        Units: Record "Units/Subjects.";
        Result: Decimal;
        Grade: Text[150];
        Remarks: Text[150];
        Gradings: Record "Grading System Setup";
        Gradings2: Record "Grading System Setup";
        TotalScore: Decimal;
        LastGrade: Code[20];
        LastScore: Decimal;
        ExitDo: Boolean;
        Desc: Text[200];
        OScore: Decimal;
        OUnits: Integer;
        MeanScore: Decimal;
        MeanGrade: Code[20];
        LastRemark: Text[200];
        CReg: Record "Course Registration";
        tDone: Integer;
        tExempt: Integer;
        StudExempt: Record "Student Units Exemptions";
}

