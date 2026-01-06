report 51523736 "Extract Exam Verification Data"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;Integer)
        {

            trigger OnAfterGetRecord()
            var
                StudentUnitsPrev: Record "Student Units";
            begin
             //todo   ExamVerificationManagement.BulkExtractExamVerificationStudents;
                COMMIT;
              //todo  ExamVerificationManagement.BulkExtractExamVerificationCourses;
                COMMIT;
            end;

            trigger OnPreDataItem()
            begin
                SETRANGE(Number,1);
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
        Error000: Label 'Semester cannot be blank';
      //todo  ExamVerificationManagement: Codeunit "Units/Subjects.";
}

