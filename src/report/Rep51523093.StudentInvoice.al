

report 51523093 "Student Invoice"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Student Invoice.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            RequestFilterFields = "Student No.", "Reg. Transacton ID";
            column(StudName; StudName)
            {
            }
            column(Semester_CourseRegistration; "Course Registration".Semester)
            {
            }
            column(Programme_CourseRegistration; "Course Registration".Programme)
            {
            }
            column(StudentType_StudentUnits; "Course Registration"."Student Type")
            {
            }
            column(StudentNo_CourseRegistration; "Course Registration"."Student No.")
            {
            }
            column(Balance; CustBal)
            {
            }
            column(Total; Total)
            {
            }
            dataitem("Student Charges"; "Student Charges")
            {
                DataItemLink = "Student No." = FIELD("Student No."),
                               "Reg. Transacton ID" = FIELD("Reg. Transacton ID");
                column(Amount_StudentCharges; "Student Charges".Amount)
                {
                }
                column(Description_StudentCharges; "Student Charges".Description)
                {
                }
                column(Code_StudentCharges; "Student Charges".Code)
                {
                }
            }
            dataitem("Student Units"; "Student Units")
            {
                DataItemLink = "Reg. Transacton ID" = FIELD("Reg. Transacton ID");
                column(Unit_StudentUnits; "Student Units".Unit)
                {
                }
                column(UnitDesc; UnitDesc)
                {
                }
                column(UnitType_StudentUnits; "Student Units"."Unit Type")
                {
                }
                column(UnitNo; UnitNo)
                {
                }

                trigger OnAfterGetRecord()
                begin

                    Units.RESET;
                    Units.SETRANGE(Units."Programme Code", "Student Units".Programme);
                    Units.SETRANGE(Units."Stage Code", "Student Units".Stage);
                    Units.SETRANGE(Units.Code, "Student Units".Unit);
                    IF Units.FIND('-') THEN BEGIN
                        UnitDesc := Units.Desription;
                    END;
                end;
            }

            trigger OnAfterGetRecord()
            begin

                IF Cust.GET("Course Registration"."Student No.") THEN BEGIN
                    StudName := Cust.Name;
                    Cust.CALCFIELDS(Cust.Balance);
                    CustBal := Cust.Balance;
                END;
                UnitNo := '1';
                Total := CustBal;

                StudCharge.RESET;
                StudCharge.SETRANGE("Student No.", "Student No.");
                StudCharge.SETRANGE("Reg. Transacton ID", "Reg. Transacton ID");
                IF StudCharge.FINDFIRST THEN BEGIN
                    REPEAT
                        Total := Total + StudCharge.Amount;
                    UNTIL StudCharge.NEXT = 0;
                END;
            end;

            trigger OnPreDataItem()
            begin

                Total := 0;
                CompInf.GET;
                CompInf.CALCFIELDS(CompInf.Picture);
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
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        StudName: Text[100];
        Cust: Record Customer;
        UnitDesc: Text[100];
        Units: Record "Units/Subjects.";
        UnitNo: Code[100];
        CustBal: Decimal;
        Total: Decimal;
        CompInf: Record 79;
        StudCharge: Record "Student Charges";
}

