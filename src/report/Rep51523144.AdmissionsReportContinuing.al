

report 51523144 "Admissions Report-Continuing"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Admissions Report-Continuing.rdlc';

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
                IF ContinuingStud THEN BEGIN
                    AdmittedStud.RESET;
                    AdmittedStud.SETRANGE("Continuing Student", TRUE);
                    AdmittedStud.SETRANGE("Registration No", "No.");
                    IF AdmittedStud.FINDFIRST THEN BEGIN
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
                    END ELSE
                        CurrReport.SKIP;

                END;
                IF NewStud THEN BEGIN
                    AdmittedStud.RESET;
                    AdmittedStud.SETRANGE("Continuing Student", FALSE);
                    AdmittedStud.SETRANGE("Registration No", "No.");
                    IF AdmittedStud.FINDFIRST THEN BEGIN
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
                    END ELSE
                        CurrReport.SKIP;

                END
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
            area(content)
            {
                group(Options)
                {
                    field("Continuing Students"; ContinuingStud)
                    {
                    }
                    field("New Students"; NewStud)
                    {
                    }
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
        GProgram: Code[10];
        GSem: Code[10];
        GPosted: Boolean;
        GCourseReg: Record "Course Registration";
        countRec: Integer;
        ContinuingStud: Boolean;
        NewStud: Boolean;
        AdmittedStud: Record "Admission Form Header";
}

