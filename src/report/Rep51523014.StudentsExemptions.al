

report 51523014 "Students Exemptions"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Students Exemptions.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            DataItemTableView = SORTING("Student No.")
                                WHERE(Reversed = CONST(false),
                                      Stage = FILTER(<> ''),
                                      "Total Exempted1" = FILTER(> 0));
            RequestFilterFields = Programme, Campus, Stage, Semester, "Student Type", "Intake Code", "Admission No.";
            column("Count"; Hesabu)
            {
            }
            column(StudentNo_CourseRegistration; "Course Registration"."Student No.")
            {
            }
            column(ExemptionCode_CourseRegistration; "Course Registration"."Exemption Code")
            {
            }
            column(Names; SName)
            {
            }
            column(TotalExempted_CourseRegistration; "Course Registration"."Total Exempted1")
            {
            }
            column(Campus_CourseRegistration; "Course Registration".GETFILTER(Campus))
            {
            }
            column(StudentType_CourseRegistration; "Course Registration".GETFILTER("Student Type"))
            {
            }
            column(IntakeCode_CourseRegistration; "Course Registration".GETFILTER("Intake Code"))
            {
            }
            column(Semester_CourseRegistration; "Course Registration".GETFILTER(Semester))
            {
            }
            column(Stage_CourseRegistration; "Course Registration".GETFILTER(Stage))
            {
            }
            column(Programme_CourseRegistration; "Course Registration".GETFILTER(Programme))
            {
            }
            dataitem(DataItem2; "Student Units")
            {
                DataItemLink = "Student No." = FIELD("Student No.");
                RequestFilterFields = "Programme Filter", "Stage Filter", "Unit Filter";

                trigger OnPreDataItem()
                begin

                    Hesabu := Hesabu + 1;
                end;
            }

            trigger OnAfterGetRecord()
            begin

                IF Cust.GET("Course Registration"."Student No.") THEN BEGIN
                    Cust.CALCFIELDS(Cust.Balance);
                    SName := Cust.Name;
                    CustBal := Cust.Balance;
                    //TODO Gender := Cust.Gender;
                END ELSE BEGIN
                    SName := '';
                END;
                "Course Registration".CALCFIELDS("Course Registration"."Total Paid1");
                "Course Registration".CALCFIELDS("Course Registration"."Total Billed");

                IF ShowPaid = TRUE THEN BEGIN
                    IF ("Course Registration"."Total Paid1" > 1000) OR ("Course Registration"."Pre Paid" = TRUE) THEN
                        Hesabu := Hesabu
                    ELSE
                        CurrReport.SKIP;
                END ELSE BEGIN
                    Hesabu := Hesabu;
                END;
            end;

            trigger OnPostDataItem()
            begin
                Campus := "Course Registration".GETFILTER("Course Registration".Campus);
                StudType := "Course Registration".GETFILTER("Course Registration"."Student Type");
            end;

            trigger OnPreDataItem()
            begin

                LastFieldNo := FIELDNO("Student Type");
                Hesabu := 1;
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
                    field("Show Paid Only"; ShowPaid)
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
        TotalIncome: Decimal;
        TotalReg: Integer;
        Cust: Record Customer;
        SName: Text[200];
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Hesabu: Integer;
        Stage: Text[30];
        StudType: Text[30];
        ProgramStages: Record "Programme Stages";
        "Code": Code[30];
        Description: Text[30];
        Campus: Text[30];
        CustBal: Decimal;
        custledger: Record "Cust. Ledger Entry";
        Studcharge: Record "Student Charges";
        Gender: Option Male,Female;
        ShowPaid: Boolean;
}

