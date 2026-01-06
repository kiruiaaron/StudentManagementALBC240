
report 51523020 "Cashier Executive Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Cashier Executive Summary.rdlc';

    dataset
    {
        dataitem(Receipt; Receipt)
        {
            DataItemTableView = SORTING("Bank Code", "Payment Mode", Date)
                                WHERE("Bank Reversed" = CONST(false));
            RequestFilterFields = "Bank Code", "Payment Mode", Date, "Receipt No.", "Student No.", "Campus Code", "User ID", Reversed, Programme;
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(USERID; USERID)
            {
            }
            column(Campus_; ThisCampus)
            {
            }
            column(BankCode_; Receipt."Bank Code")
            {
            }
            column(Paymode_; Receipt."Payment Mode")
            {
            }
            column(ReceiptNo_; Receipt."Receipt No.")
            {
            }
            column(StudentNo_; Receipt."Student No.")
            {
            }
            column(Names_; Names)
            {
            }
            column(Date_; Receipt.Date)
            {
            }
            column(SlipDate_; Receipt."Bank Slip Date")
            {
            }
            column(DName_; Receipt."Drawers Name")
            {
            }
            column(RefNo_; Receipt."Bank Slip/Cheque No")
            {
            }
            column(Amnt_; Receipt.Amount)
            {
            }
            column(ReportTitle_; ReportTitle)
            {
            }
            column(ReportTitleSub_; ReportTitleSub)
            {
            }
            column(TitleLbl_; TitleLbl)
            {
            }
            column(InstitutionNameLbl_; InstitutionNameLbl)
            {
            }

            trigger OnAfterGetRecord()
            begin

                Receipt.CALCFIELDS(Receipt."Doc Exits in GL");
                Receipt.CALCFIELDS(Receipt."Stud No. Exist in GL");
                IF (Receipt."Doc Exits in GL" = 0) THEN
                    CurrReport.SKIP;

                // Check for Reversed Receipts

                AccountLedger.RESET;
                AccountLedger.SETRANGE(AccountLedger."Document No.", Receipt."Receipt No.");
                AccountLedger.SETRANGE(AccountLedger.Reversed, TRUE);
                IF AccountLedger.FIND('-') THEN BEGIN
                    Receipt.Reversed := TRUE;
                    Receipt."Auto Reversed" := TRUE;
                    Receipt.MODIFY;
                END;

                // Check for UserID for Applications
                AccountLedger.RESET;
                AccountLedger.SETRANGE(AccountLedger."Document No.", Receipt."Receipt No.");
                IF AccountLedger.FIND('-') THEN BEGIN
                    Receipt."User ID" := AccountLedger."User ID";
                    Receipt.MODIFY;
                END;



                /*
                if Receipt."Bank Code"='' then begin
                Receipt."Bank Code":='10';
                Receipt.modify;
                end;
                */

                IF Receipt."Campus Code" = '' THEN BEGIN
                    IF Cust.GET(Receipt."Student No.") THEN BEGIN
                        Receipt."Campus Code" := Cust."Global Dimension 1 Code";
                        Receipt.MODIFY;
                    END;
                END;

                // Check if the receipt was reversed in G/L Entries
                AccountLedger.RESET;
                AccountLedger.SETRANGE(AccountLedger."Posting Date", Receipt.Date);
                AccountLedger.SETRANGE(AccountLedger."Document No.", Receipt."Student No.");
                AccountLedger.SETRANGE(AccountLedger.Reversed, TRUE);
                IF AccountLedger.FIND('-') THEN BEGIN
                    Receipt.Reversed := TRUE;
                    Receipt.MODIFY;
                END;

                IF Cust.GET(Receipt."Student No.") THEN
                    Names := Cust.Name
                ELSE
                    Names := Receipt."Student Name";

                /*
                IF Receipt.GETFILTER(Receipt."Campus Filter")<> '' THEN BEGIN
                 IF Receipt."Campus Code" = '' THEN BEGIN
                   IF Cust."Global Dimension 1 Code" <> Receipt.GETFILTER("Campus Filter") THEN
                   CurrReport.SKIP;
                 END
                 ELSE BEGIN
                   IF Receipt."Campus Code" <> Receipt.GETFILTER("Campus Filter") THEN
                   CurrReport.SKIP;
                 END
                
                END
                */

            end;

            trigger OnPreDataItem()
            begin

                LastFieldNo := FIELDNO("Bank Code");

                ThisCampus := Receipt.GETFILTER(Receipt."Campus Filter");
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

    trigger OnPreReport()
    begin

        BackOffice.RESET;
        BackOffice.SETRANGE(BackOffice.Posted, TRUE);
        IF BackOffice.FIND('-') THEN BEGIN
            REPEAT
                IF ExecRec.GET(BackOffice.No) THEN BEGIN
                END ELSE BEGIN
                    ExecRec.INIT;
                    ExecRec."Receipt No." := BackOffice.No;
                    ExecRec."Student No." := BackOffice."Account No.";
                    ExecRec.Date := BackOffice.Date;

                    IF BackOffice."Pay Mode" = 'Bankslip' THEN
                        ExecRec."Payment Mode" := ExecRec."Payment Mode"::"Bank Slip";

                    IF BackOffice."Pay Mode" = 'cash' THEN
                        ExecRec."Payment Mode" := ExecRec."Payment Mode"::Cash;

                    IF BackOffice."Pay Mode" = 'cheque' THEN ExecRec."Payment Mode" := ExecRec."Payment Mode"::Cheque;

                    // ExecRec."Payment Mode":=BackOffice."Pay Mode";
                    ExecRec.Amount := BackOffice.Amount;
                    ExecRec."No. Series" := 'RCPT';
                    ExecRec."User ID" := BackOffice.Cashier;
                    ExecRec."Transaction Date" := BackOffice."Date Posted";
                    ExecRec."Transaction Time" := BackOffice."Time Posted";
                    ExecRec."Student Name" := BackOffice."Account Name";
                    ExecRec.Posted := BackOffice.Posted;
                    ExecRec."Auto Receipt" := TRUE;
                    ExecRec."Auto  Receipt Date" := TODAY;
                    ExecRec."Bank Slip Date" := BackOffice."Cheque Date";
                    ExecRec."Bank Code" := BackOffice."Bank Code";
                    ExecRec."Bank Slip/Cheque No" := BackOffice."Cheque No";
                    ExecRec."Campus Code" := BackOffice."Global Dimension 1 Code";
                    ExecRec."Report Type" := 'Back Office';
                    ExecRec.INSERT;
                END;
            UNTIL BackOffice.NEXT = 0;
        END;
    end;

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        ThisCampus: Text[150];
        Cust: Record Customer;
        Names: Text[250];
        Creg: Record "Course Registration";
        BackOffice: Record Receipts;
        ExecRec: Record Receipt;
        AccountLedger: Record "Bank Account Ledger Entry";
        Rept: Record Receipt;
        TotalFor: Label 'Total for ';
        ReportTitle: Label 'DAIL RECEIPTS EXECUTIVE SUMMARY';
        ReportTitleSub: Label 'Income Analysis Cashier Register';
        InstitutionNameLbl: Label 'KCA UNIVERSITY';
        TitleLbl: Label 'Receipt';
        PageCaptionLbl: Label 'Page';
}

