
report 51523038 "Exam Student Signs"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Exam Student Signs.rdlc';

    dataset
    {
        dataitem("Student Units"; "Student Units")
        {
            DataItemTableView = WHERE(Taken = CONST(true));
            RequestFilterFields = Programme, Campus, Stage, Semester, Unit, "Course Student Type";
            column(Unit_StudentUnits; "Student Units".Unit)
            {
            }
            column(Programme_StudentUnits; "Student Units".Programme)
            {
            }
            column(Unit_Description; UDesc)
            {
            }
            column("Count"; RCount)
            {
            }
            column(Name; Cust.Name)
            {
            }
            column(AdminNO; AdminNo)
            {
            }
            column(Contacts; Contacts)
            {
            }
            column(ExamCardSerialNo_; ExamCardSerialNo)
            {
            }
            column(BookletSerialNo_; BookletSerialNo)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Cust.SETFILTER("No.", "Student Units"."Student No.");
                IF Cust.FIND('-') THEN
                    Contacts := Cust."Phone No.";

                ExamCardSerialNo := '';

                CReg.RESET;
                CReg.SETFILTER(CReg.Programme, "Student Units".Programme);
                CReg.SETFILTER(CReg.Stage, "Student Units".Stage);
                CReg.SETFILTER(CReg.Campus, "Student Units".Campus);
                CReg.SETFILTER(CReg."Student No.", "Student Units"."Student No.");
                IF CReg.FIND('-') THEN BEGIN
                    IF CReg."Exam Serial No." <> '' THEN
                        ExamCardSerialNo := CReg."Exam Serial No.";
                    AdminNo := CReg."Admission No.";
                    // IF FORMAT(CReg."Student Type") <>  "Student Units".GETFILTER("Student Type") THEN
                    //     CurrReport.SKIP;
                END;
                RCount := RCount + 1;

                Remarks := '';

                UDesc := '';
                Units.RESET;
                Units.SETRANGE(Units."Programme Code", "Student Units".Programme);
                Units.SETRANGE(Units.Code, Unit);
                IF Units.FIND('-') THEN
                    UDesc := Units.Desription;

                IF "Student Units".Taken = TRUE THEN BEGIN
                    IF "Student Units"."Total Score" > 0 THEN BEGIN
                        Remarks := 'Done';
                    END;


                END ELSE BEGIN
                    Grade := '';
                    Remarks := ' **Exempted**';


                END;



                //

                ExamsCanceled.RESET;
                ExamsCanceled.SETRANGE(ExamsCanceled.Programme, Programme);
                ExamsCanceled.SETRANGE(ExamsCanceled.Unit, Unit);
                IF ExamsCanceled.FIND('-') THEN
                    Remarks := Remarks + ' CAT/Exam Canceled.';

                /*
                ExamsSetup.RESET;
                ExamsSetup.SETRANGE(ExamsSetup.Category,GETFILTER(Category));
                ExamsSetup.SETRANGE(ExamsSetup.Code,CurrForm.Matrix.MatrixRec.Code);
                IF ExamsSetup.FIND('-') THEN BEGIN
                IF ExamsSetup.Type = ExamsSetup.Type::"Final Exam" THEN BEGIN
                */
                //Check Fee Bal
                IF Cust.GET("Student No.") THEN BEGIN
                    Cust.CALCFIELDS(Cust."Balance (LCY)");
                    IF Cust."Balance (LCY)" > 0 THEN
                        Remarks := Remarks + ' Fee Balance.';

                    ExamNotDone := FALSE;

                    //Check if CAT done
                    Exams.RESET;
                    Exams.SETRANGE(Exams.Category, 'DEFAULT');
                    Exams.SETRANGE(Exams.Type, Exams.Type::CAT);
                    IF Exams.FIND('-') THEN BEGIN
                        REPEAT
                            IF ExamNotDone = FALSE THEN BEGIN
                                EResults.RESET;
                                EResults.SETRANGE(EResults."Student No.", "Student No.");
                                EResults.SETRANGE(EResults.Programme, Programme);
                                EResults.SETRANGE(EResults.Unit, Unit);
                                //EResults.SETRANGE(EResults.Semester,GETFILTER("Semester Filter"));
                                EResults.SETRANGE(EResults.Exam, Exams.Code);
                                EResults.SETFILTER(EResults.Score, '>0');
                                IF EResults.FIND('-') = FALSE THEN BEGIN
                                    Remarks := Remarks + ' CAT Not done.';
                                    ExamNotDone := TRUE
                                END;
                            END;

                        UNTIL Exams.NEXT = 0;
                    END;


                END;
                IF GenSetUp.GET() THEN
                    GenSetUp.TESTFIELD(GenSetUp."Minimum Attendance Perc.(%)");

                UnitsR.RESET;
                UnitsR.SETRANGE(UnitsR."Programme Code", Programme);
                UnitsR.SETRANGE(UnitsR.Code, Unit);
                IF UnitsR.FIND('-') THEN BEGIN
                    IF UnitsR."Credit Days" > 0 THEN BEGIN
                        IF Attendance < (GenSetUp."Minimum Attendance Perc.(%)" * UnitsR."Credit Days") THEN
                            Remarks := Remarks + ' Attendance Not Meet.';
                    END;
                END;

                IF Remarks = '' THEN
                    Remarks := 'Ok';

            end;

            trigger OnPostDataItem()
            begin
                IF Remarks <> '' THEN CurrReport.SKIP();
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

    var
        AdminNo: Code[50];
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
        RCount: Integer;
        ExamsSetup: Record "Exams Setup";
        Exams: Record "Exams Setup";
        EResults: Record "Exam Results";
        ExamsCanceled: Record "Exams Canceled";
        UnitsR: Record "Units/Subjects.";
        ExamNotDone: Boolean;
        StudentUnits: Record "Student Units";
        GenSetUp: Record "General Set-Up";
        Contacts: Code[50];
        ExamCardSerialNo: Code[30];
        BookletSerialNo: Code[30];
}

