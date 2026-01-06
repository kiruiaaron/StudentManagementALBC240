

report 51523013 "Students Registered"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Students Registered.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            DataItemTableView = SORTING("Student No.")
                                WHERE(Posted = CONST(true),
                                      Reversed = CONST(false));
            RequestFilterFields = Programme, Campus, Stage, Semester, "Student Type", "Unit Filter";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(ReportTitle_; ReportTitle)
            {
            }
            column(USERID; USERID)
            {
            }
            column(SName_; SName)
            {
            }
            column(Hesabu_; Hesabu)
            {
            }
            column(GDate_; GDate)
            {
            }
            column(GDescription_; GDescription)
            {
            }
            column(RegTrans_; "Course Registration"."Reg. Transacton ID")
            {
            }
            column(Prog_; "Course Registration".Programme)
            {
            }
            column(Semester_; "Course Registration".Semester)
            {
            }
            column(StudentNo_; "Course Registration"."Student No.")
            {
            }
            column(SNames_; SName)
            {
            }
            column(Stage_; "Course Registration".Stage)
            {
            }
            column(StudentType_; "Course Registration"."Student Type")
            {
            }
            column(id; id)
            {
            }
            column(Campus_; "Course Registration".Campus)
            {
            }
            dataitem(DataItem2; "Student Units")
            {
                DataItemLink = "Student No." = FIELD("Student No.");
                DataItemTableView = SORTING(Programme, Stage, Unit, "Reg. Transacton ID", "Student No.", Semester)
                                    ORDER(Ascending)
                                    WHERE(Taken = CONST(true));
            }

            trigger OnAfterGetRecord()
            begin
                SName := '';

                Cust.RESET;
                Cust.SETRANGE(Cust."No.", "Course Registration"."Student No.");

                IF (Cust.FIND('-')) THEN BEGIN
                    SName := Cust.Name;
                    //TODO id := Cust."ID No";
                END;

                Hesabu := Hesabu + 1;
            end;

            trigger OnPreDataItem()
            begin

                Hesabu := 0;
                GDate := FORMAT(TODAY);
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
        "Code": Code[10];
        Description: Text[30];
        Campus: Text[30];
        CustBal: Decimal;
        custledger: Record "Cust. Ledger Entry";
        Studcharge: Record "Student Charges";
        GDate: Text;
        GDescription: Text;
        ProgRec: Record Programme;
        ReportTitle: Label 'Student List';
        id: Text;
}

