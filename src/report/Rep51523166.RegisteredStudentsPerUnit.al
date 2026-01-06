

report 51523166 "Registered Students Per Unit"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Registered Students Per Unit.rdlc';

    dataset
    {
        dataitem("Student Units"; "Student Units")
        {
            DataItemTableView = SORTING("Student No.", Unit, Taken);
            RequestFilterFields = Programme, Unit, Semester;
            column(Programme_; "Student Units".Programme)
            {
            }
            column(ProgDesc_; ProgDesc)
            {
            }
            column(Unit_; "Student Units".Unit)
            {
            }
            column(Semester_; "Student Units".Semester)
            {
            }
            column(UnitDesc_; UnitDesc)
            {
            }
            column(NoOfRegistered_; GNoOfRegistered)
            {
            }
            column(GRNo_; GRNo)
            {
            }

            trigger OnAfterGetRecord()
            begin
                GRNo := GRNo + 1;

                GNoOfRegistered := 1;

                StudentUnit.RESET;
                StudentUnit.SETRANGE("Programme Code", "Student Units".Programme);
                StudentUnit.SETRANGE(Code, "Student Units".Unit);
                IF StudentUnit.FIND('-') THEN BEGIN
                    UnitDesc := StudentUnit.Desription;
                END;

                IF Prog.GET("Student Units".Programme) THEN
                    ProgDesc := Prog.Description;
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
        GNoOfRegistered := 0;
    end;

    var
        GRNo: Integer;
        Cust: Record Customer;
        CustPhone: Text;
        IDNo: Code[20];
        TotalPaid: Decimal;
        GBalance: Decimal;
        ReceiptRec: Record Receipt;
        GNoOfRegistered: Integer;
        StudentUnit: Record "Units/Subjects.";
        UnitDesc: Text;
        Prog: Record Programme;
        ProgDesc: Text;
}

