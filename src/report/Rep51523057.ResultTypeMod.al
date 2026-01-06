
report 51523057 "Result Type Mod"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Result Type Mod.rdlc';

    dataset
    {
        dataitem("Exam Results"; "Exam Results")
        {
            /* DataItemTableView = SORTING("Student No.", Programme, Stage, Unit, Semester, ExamType, "Line No")
                                WHERE(Exam = FILTER(CAT 1|CAT 2|'')); *///TODO
            RequestFilterFields = Exam, UserID;
            column(ExamType_ExamResults; "Exam Results".ExamType)
            {
            }
            column(Exam_ExamResults; "Exam Results".Exam)
            {
            }
            column(Unit_ExamResults; "Exam Results".Unit)
            {
            }
            column(Stage_ExamResults; "Exam Results".Stage)
            {
            }
            column(Programme_ExamResults; "Exam Results".Programme)
            {
            }

            trigger OnAfterGetRecord()
            begin
                ExamSetup.RESET;
                ExamSetup.SETRANGE(ExamSetup.Code, "Exam Results".ExamType);
                IF ExamSetup.FIND('-') THEN BEGIN
                    "Exam Results".Exam := FORMAT(ExamSetup.Type);
                    "Exam Results".MODIFY;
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
        ExamSetup: Record "Exams Setup";
}

