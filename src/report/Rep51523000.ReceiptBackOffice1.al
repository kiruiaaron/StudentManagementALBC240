

report 51523000 "Receipt -BackOffice1"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Receipt -BackOffice1.rdlc';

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
            column(Names; Names)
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
            column(TransactionDate_Receipt; Receipts.Date)
            {
            }
            column(TransactionTime_Receipt; Receipts."Time Posted")
            {
            }
            dataitem("Receipt Items"; "Receipt Items")
            {
                column(Description_ReceiptItems; "Receipt Items".Description)
                {
                }
                column(Amount_ReceiptItems; "Receipt Items".Amount)
                {
                }
            }

            trigger OnAfterGetRecord()
            begin

                DimValues.RESET;
                DimValues.SETRANGE(DimValues."Dimension Code", 'BRANCHES');
                DimValues.SETRANGE(DimValues.Code, Receipts."Branch Code");

                IF DimValues.FIND('-') THEN BEGIN
                    CompName := DimValues.Name;
                END
                ELSE BEGIN
                    CompName := '';
                END;

                /*
                RecPayTypes.RESET;
                RecPayTypes.SETRANGE(RecPayTypes.Type,RecPayTypes.Type::Receipt);
                RecPayTypes.SETRANGE(RecPayTypes.Code,Receipts.Type);
                IF RecPayTypes.FIND('-') THEN BEGIN
                TypeOfDoc:=RecPayTypes.Description;
                END
                ELSE BEGIN
                TypeOfDoc:='';
                END;
                */

                Banks.RESET;
                Banks.SETRANGE(Banks.Code, Receipts."Bank Code");
                IF Banks.FIND('-') THEN BEGIN
                    BankName := Banks."Student No";
                END
                ELSE BEGIN
                    BankName := '';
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
        Vend: Record Vendor;
        BankAcc: Record "Bank Account";
        CompanyInfo: Record "Company Information";
        CheckReport: Report Check;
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
        DimValues: Record "Dimension Value";
        CompName: Text[100];
        TypeOfDoc: Text[100];
        RecPayTypes: Record "Receipts and Payment Types";
        BankName: Text[100];
        Banks: Record "Students Class Allowed Period";
}

