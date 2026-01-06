

report 51523058 "Supplimentary-Degree"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Supplimentary-Degree.rdlc';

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
                IF ("Student Units"."Total Score" > 0) AND ("Student Units"."Total Score" < 40) THEN
                    ExStatus := 'SUPP' ELSE BEGIN
                    IF "Student Units"."Total Score" >= 40 THEN
                        ExStatus := 'PASS' ELSE
                        ExStatus := 'NOT DONE'
                END;


                IF ("Student Units"."Total Score" >= 40) OR ("Student Units"."Total Score" = 0) THEN
                    CurrReport.SKIP;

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

