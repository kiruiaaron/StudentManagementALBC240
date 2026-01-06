

report 51523143 "Admissions Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Admissions Report.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            //TODO RequestFilterFields = "No.", "Programme Filter", SemesterFilter, "Government Sponsered?";
            column(StudentNo_; "No.")
            {
            }
            column(StudentName_; Name)
            {
            }
            // column(StudentGender_; Gender)
            // {
            // }//TODO
            // column(IntakeCode_; "Intake Period")
            // {
            // }//TODO
            column(Prog_; GProgram)
            {
            }
            column(Sem_; GSem)
            {
            }
            column(Posted_; FORMAT(GPosted))
            {
            }
            column(Counter; countRec)
            {
            }

            trigger OnAfterGetRecord()
            begin

                GCourseReg.RESET;
                GCourseReg.SETFILTER(Programme, Customer.GETFILTER("Programme Filter"));
                GCourseReg.SETFILTER(Semester, Customer.GETFILTER(SemesterFilter));
                GCourseReg.SETRANGE("Student No.", "No.");
                IF GCourseReg.FINDFIRST THEN BEGIN
                    GProgram := GCourseReg.Programme;
                    GSem := GCourseReg.Semester;
                    GPosted := GCourseReg.Posted;
                    countRec := countRec + 1;
                END ELSE
                    CurrReport.SKIP;
            end;

            trigger OnPreDataItem()
            begin
                IF Customer.GETFILTER("Programme Filter") = '' THEN
                    ERROR('Kindly specify programme filter');
                countRec := 0;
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
        GProgram: Code[10];
        GSem: Code[10];
        GPosted: Boolean;
        GCourseReg: Record "Course Registration";
        countRec: Integer;
}

