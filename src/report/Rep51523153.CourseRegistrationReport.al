report 51523153 "Course Registration Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Course Registration Report.rdlc';

    dataset
    {
        dataitem(DataItem1000000000;"Course Registration")
        {
            //TODO DataItemTableView = WHERE(Stage=FILTER(<>SUPPLEMENTARY),
                     //                 Stage=FILTER(<>SPECIAL));
            RequestFilterFields = Semester,Campus,Programme,"Registration Date";
            column(StudentNo_CourseRegistration;"Student No.")
            {
            }
            column(StudentName_CourseRegistration;"Student Name")
            {
            }
            column(Programme_CourseRegistration;Programme)
            {
            }
            column(ProgrammeName_CourseRegistration;"Programme Name")
            {
            }
            column(Campus_CourseRegistration;Campus)
            {
            }
            column(Semester_CourseRegistration;Semester)
            {
            }
            column(IntakeCode_CourseRegistration;"Intake Code")
            {
            }
            column(UnitsTaken_CourseRegistration;"Units Taken")
            {
            }
            column(TotalPaid_CourseRegistration;TotalPaid)
            {
            }
            column(TotalBilled_CourseRegistration;"Total Billed")
            {
            }
            column(Balance_CourseRegistration;GBalance)
            {
            }
            column(BalanceTotal_CourseRegistration;BalanceTotal)
            {
            }
            column(RegDate_CourseRegistration;"Registration Date")
            {
            }
            column(GRNo_;GRNo)
            {
            }
            column(Stage_CourseRegistration;Stage)
            {
            }
            column(PhoneNo;CustPhone)
            {
            }
            column(IDNo_;IDNo)
            {
            }
            column(Email;Email)
            {
            }
            column(Student_Type;"Student Type")
            {
            }

            trigger OnAfterGetRecord()
            begin
                GRNo:=GRNo+1;

                GBalance:=0;

                IF Cust.GET("Student No.") THEN BEGIN
                  Cust.CALCFIELDS("Balance (LCY)");
                  CustPhone:=Cust."Phone No.";
                  IDNo:=Cust."ID No.";
                  Email:=Cust."KCA Email";
                  //Gender=Cust.Gender::Female;
                  GBalance:=Cust."Balance (LCY)";
                END;

                TotalPaid:=0;

                ReceiptRec.RESET;
                ReceiptRec.SETRANGE("Student No.","Student No.");
                ReceiptRec.SETRANGE(Programme,Programme);
                ReceiptRec.SETRANGE(Semester,Semester);
                //ReceiptRec.SETRANGE(Posted,TRUE);
                IF ReceiptRec.FIND('-') THEN BEGIN
                  REPEAT
                    TotalPaid:=TotalPaid+ReceiptRec.Amount;
                  UNTIL ReceiptRec.NEXT =0;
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
        GRNo:=0;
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
        Email: Text;
}

