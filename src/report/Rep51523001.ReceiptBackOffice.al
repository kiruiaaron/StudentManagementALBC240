

report 51523001 "Receipt -BackOffice"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Receipt -BackOffice.rdlc';

    dataset
    {
        dataitem(Receipts; Receipts)
        {
            DataItemTableView = SORTING(No);
            RequestFilterFields = No;
            column(StudentNo_Receipt; Receipts.No)
            {
            }
            column(ReceiptNo_Receipt; Receipts."Document No.")
            {
            }
            column(PaymentMode_Receipt; Receipts."Pay Mode")
            {
            }
            column(Amount_Receipt; Receipts.Amount)
            {
            }
            column(BankSlipChequeNo_Receipt; Receipts."Document No.")
            {
            }
            column(Drawer_Receipt; Receipts."Received From")
            {
            }
            column(Description; Receipts.Remarks)
            {
            }
            column(Names; Receipts."Account Name")
            {
            }
            column(Number; NumberText[1])
            {
            }
            column(Balance; OBal)
            {
            }
            column(BalanceF; BalBF)
            {
            }
            column(Credit; Credit)
            {
            }
            column(Debit; Debit)
            {
            }
            column(TransactionDate_Receipt; Receipts."Date Posted")
            {
            }
            column(TransactionTime_Receipt; Receipts."Time Posted")
            {
            }

            trigger OnAfterGetRecord()
            begin


                Cust.RESET;
                Cust.SETFILTER(Cust."Date Filter", '<%1', Receipts."Date Posted");
                Cust.SETRANGE(Cust."No.", Receipts."Account No.");
                IF Cust.FIND('-') THEN BEGIN
                    Cust.CALCFIELDS(Cust."Balance (LCY)");
                    Names := Cust.Name;
                    BalBF := Cust."Balance (LCY)";
                END;

                Cust.RESET;
                Cust.SETFILTER(Cust."Date Filter", '%1', Receipts."Date Posted");
                Cust.SETRANGE(Cust."No.", Receipts."Account No.");
                IF Cust.FIND('-') THEN BEGIN
                    Cust.CALCFIELDS(Cust."Debit Amount (LCY)", Cust."Credit Amount (LCY)", Cust."Balance (LCY)");
                    Names := Cust.Name;
                    Debit := Cust."Debit Amount (LCY)";
                    Credit := Cust."Credit Amount (LCY)";
                    //IF BalBF > 0 THEN
                    //OBal:=((Debit-BalBF)-Credit)
                    //ELSE
                    OBal := ((Debit + BalBF) - Credit);
                END;


                CheckReport.InitTextVariable;
                //CheckReport.FormatNoText(NumberText,CheckAmount,GenJnlLine."Currency Code");
                CheckReport.FormatNoText(NumberText, Receipts.Amount, '');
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
        Cust: Record Customer;
        Names: Text[200];
        Debit: Decimal;
        Credit: Decimal;
        "Oustanding Bal": Decimal;
        CourseReg: Record "Course Registration";
        Course: Text[250];
        Session1: Text[50];
        GenJnlLine: Record "Gen. Journal Line";
        Vend: Record 23;
        BankAcc: Record 270;
        CompanyInfo: Record 79;
        CheckReport: Report 1401;
        FormatAddr: Codeunit "Format Address";
        CheckToAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        NumberText: array[2] of Text[80];
        CheckStatusText: Text[30];
        CheckAmount: Decimal;
        MCount: Integer;
        CDesc: Text[250];
        RItems: Record "Receipt Items";
        IBal: Decimal;
        OBal: Decimal;
        TDate: Text[50];
        DFilter: Text[150];
        DFilter2: Text[150];
        RegDate: Text[50];
        PRegDate: Text[50];
        BalBF: Decimal;
        Prog: Record Programme;
}

