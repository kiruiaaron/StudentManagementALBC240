

report 51523163 "Graduation Award Validation"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Graduation Award Validation.rdlc';

    dataset
    {
        dataitem( "Course Registration"; "Course Registration")
        {
            RequestFilterFields = "Student No.", Programme;
            column(StudentNo; "Student No.")
            {
            }
            column(Programme_; Programme)
            {
            }
            column(ProgAverage_; "Programme Average")
            {
            }
            column(ProgrammeUnitsDone_; "Programe Units Done")
            {
            }
            column(AverageScore_; AverageScore)
            {
            }

            trigger OnAfterGetRecord()
            begin
                AverageScore := 0;

                IF GradPeriod <> '' THEN BEGIN

                    Cust.RESET;
                    Cust.SETRANGE("No.", "Course Registration"."Student No.");
                    Cust.SETRANGE("Graduation Period", GradPeriod);
                    Cust.SETRANGE("Cleared Programme", "Course Registration".Programme);//;GETFILTER("Programme Filter"));
                    IF NOT Cust.FIND('-') THEN
                        CurrReport.SKIP;

                    GStudentCount := GStudentCount + 1;

                    "Course Registration".CALCFIELDS("Programme Average", "Programe Units Done");
                    AverageScore := "Programme Average" / "Programe Units Done";

                END;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Graduation Period"; GradPeriod)
                {
                    TableRelation = "Exam Periods";
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        GradPeriod: Code[20];
        Cust: Record Customer;
        GStudentCount: Integer;
        AverageScore: Decimal;
}

