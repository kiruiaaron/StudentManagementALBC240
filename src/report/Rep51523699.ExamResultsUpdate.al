

report 51523699 "Exam Results Update"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Exam Results Update.rdlc';

    dataset
    {
        dataitem("Exam Results"; "Exam Results")
        {
            //TODO  DataItemTableView = WHERE(Semester = CONST("TRIM2 23"));
            RequestFilterFields = Programme, Unit, Semester;
            column(StudentNo_; "Exam Results"."Student No.")
            {
            }
            column(Programme_; "Exam Results".Programme)
            {
            }
            column(Unit_; "Exam Results".Unit)
            {
            }
            column(Semester_; "Exam Results".Semester)
            {
            }
            column(ExamType_; "Exam Results".ExamType)
            {
            }
            column(Cancelled_; "Exam Results".Cancelled)
            {
            }

            trigger OnAfterGetRecord()
            begin
                ExamResults.RESET;
                ExamResults.SETRANGE(Programme, Programme);
                ExamResults.SETRANGE(Semester, 'TRIM2 23');
                ExamResults.SETRANGE(Unit, Unit);
                ExamResults.SETRANGE(Cancelled, FALSE);
                ExamResults.SETFILTER(ExamType, '=%1', 'EXAM|ASS 2|ASS 1|ASS 2|CAT 1|CAT 2|PROJECT');
                IF ExamResults.FIND('-') THEN BEGIN
                    IF ExamResults.COUNT = 1 THEN CurrReport.SKIP;
                END;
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
        ExamResults: Record "Exam Results";
}

