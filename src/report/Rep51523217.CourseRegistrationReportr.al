

report 51523217 "Course Registration Report r"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Course Registration Report r.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            RequestFilterFields = Semester, Campus, Programme, "Registration Date";
            column(StudentNo_CourseRegistration; "Course Registration"."Student No.")
            {
            }
            column(StudentName_CourseRegistration; "Course Registration"."Student Name")
            {
            }
            column(Programme_CourseRegistration; "Course Registration".Programme)
            {
            }
            column(ProgrammeName_CourseRegistration; "Course Registration"."Programme Name")
            {
            }
            column(Campus_CourseRegistration; "Course Registration".Campus)
            {
            }
            column(Semester_CourseRegistration; "Course Registration".Semester)
            {
            }
            column(IntakeCode_CourseRegistration; "Course Registration"."Intake Code")
            {
            }
            column(UnitsTaken_CourseRegistration; "Course Registration"."Units Taken")
            {
            }
            column(TotalPaid_CourseRegistration; TotalPaid)
            {
            }
            column(TotalBilled_CourseRegistration; "Course Registration"."Total Billed")
            {
            }
            column(Balance_CourseRegistration; GBalance)
            {
            }
            column(BalanceTotal_CourseRegistration; "Course Registration".BalanceTotal)
            {
            }
            column(RegDate_CourseRegistration; "Course Registration"."Registration Date")
            {
            }
            column(GRNo_; GRNo)
            {
            }
            column(Stage_CourseRegistration; "Course Registration".Stage)
            {
            }
            column(PhoneNo; CustPhone)
            {
            }
            column(IDNo_; IDNo)
            {
            }
            column(RegistrationDate_CourseRegistration; "Course Registration"."Registration Date")
            {
            }
            column(Posted_CourseRegistration; "Course Registration".Posted)
            {
            }

            trigger OnAfterGetRecord()
            begin
                GRNo := GRNo + 1;

                GBalance := 0;

                IF Cust.GET("Course Registration"."Student No.") THEN BEGIN
                    Cust.CALCFIELDS("Balance (LCY)");
                    CustPhone := Cust."Phone No.";
                    //TODO IDNo := Cust."ID No";
                    //Gender=Cust.Gender::Female;
                    GBalance := Cust."Balance (LCY)";
                END;

                TotalPaid := 0;

                ReceiptRec.RESET;
                ReceiptRec.SETRANGE("Student No.", "Course Registration"."Student No.");
                ReceiptRec.SETRANGE(Programme, "Course Registration".Programme);
                ReceiptRec.SETRANGE(Semester, "Course Registration".Semester);
                //ReceiptRec.SETRANGE(Posted,TRUE);
                IF ReceiptRec.FIND('-') THEN BEGIN
                    REPEAT
                        TotalPaid := TotalPaid + ReceiptRec.Amount;
                    UNTIL ReceiptRec.NEXT = 0;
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

    trigger OnInitReport()
    begin
        GRNo := 0;
    end;

    var
        GRNo: Integer;
        Cust: Record Customer;
        CustPhone: Text;
        IDNo: Code[200];
        TotalPaid: Decimal;
        GBalance: Decimal;
        ReceiptRec: Record Receipt;
        Gender: Code[10];
}

