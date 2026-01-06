

report 51523213 "Receipt - StudentPortal"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Receipt - StudentPortal.rdlc';

    dataset
    {
        dataitem(Receipt; Receipt)
        {
            DataItemTableView = SORTING("Receipt No.")
                                WHERE(Reversed = FILTER(false));
            RequestFilterFields = "Receipt No.";
            column(StudentNo_Receipt; Receipt."Student No.")
            {
            }
            column(ReceiptNo_Receipt; Receipt."Receipt No.")
            {
            }
            column(PaymentMode_Receipt; Receipt."Payment Mode")
            {
            }
            column(Amount_Receipt; Receipt.Amount)
            {
            }
            column(BankSlipChequeNo_Receipt; Receipt."Bank Slip/Cheque No")
            {
            }
            column(Drawer_Receipt; Receipt.Drawer)
            {
            }
            column(Description; CDesc)
            {
            }
            column(Names; Names)
            {
            }
            column(Number; NumberText[1])
            {
            }
            column(Balance; BalBF)
            {
            }
            column(BalanceF; 0)
            {
            }
            column(Credit; Credit)
            {
            }
            column(Debit; Debit)
            {
            }
            column(TransactionDate_Receipt; Receipt."Transaction Date")
            {
            }
            column(TransactionTime_Receipt; Receipt."Transaction Time")
            {
            }
            dataitem("Receipt Items"; "Receipt Items")
            {
                DataItemLink = "Receipt No" = FIELD("Receipt No.");
                column(Description_ReceiptItems; "Receipt Items".Description)
                {
                }
                column(Amount_ReceiptItems; "Receipt Items".Amount)
                {
                }
            }

            trigger OnAfterGetRecord()
            begin

                TDate := FORMAT(Receipt.Date);
                DFilter := '01/01/01..01/01/01';
                CDesc := '';

                RItems.RESET;
                RItems.SETRANGE(RItems."Receipt No", Receipt."Receipt No.");
                IF RItems.FIND('-') THEN BEGIN

                    CDesc := '';
                    CourseReg.RESET;
                    CourseReg.SETRANGE(CourseReg."Student No.", Receipt."Student No.");
                    CourseReg.SETRANGE(CourseReg."Reg. Transacton ID", RItems."Reg. No");
                    IF CourseReg.FIND('-') THEN BEGIN

                        /*CourseReg.CALCFIELDS(BalanceTotal);
                        Bal:=CourseReg.BalanceTotal;
                        //MESSAGE(FORMAT(BAL));JK*/

                        IF CourseReg."Student Type" = CourseReg."Student Type"::" " THEN
                            Session1 := 'Full Time'
                        ELSE
                            Session1 := 'Part Time';
                        IF CourseReg."Registration Date" <> 0D THEN BEGIN
                            IF Prog.GET(CourseReg.Programme) THEN
                                IF (Prog.Code = 'KCABSCIT') OR (Prog.Code = 'KCABCOM') THEN
                                    CDesc := CourseReg.Programme + ', ' + CourseReg.Semester + ', ' + FORMAT(CourseReg."Student Type")
                                ELSE
                                    CDesc := CourseReg.Programme + ', ' + CourseReg.Stage + ', ' + CourseReg.Semester + ', ' + FORMAT(CourseReg."Student Type");

                            RegDate := FORMAT(CourseReg."Registration Date");
                            PRegDate := FORMAT(CALCDATE('-1D', CourseReg."Registration Date"));
                            /*IF Receipt.Date < CourseReg."Registration Date" THEN BEGIN
                            DFilter2:='01/01/05..'+'01/01/09';
                            DFilter:='01/01/01..01/01/01';
                            END ELSE BEGIN
                            DFilter2:=RegDate +'..'+TDate;
                            DFilter:='01/01/05..'+PRegDate;
                            END;*/

                            ///***********JK


                            IF Receipt.Date < CourseReg."Registration Date" THEN BEGIN
                                DFilter2 := '01/01/05..' + RegDate;
                                DFilter := '01/01/01..01/01/01';

                            END;
                            IF Receipt.Date > CourseReg."Registration Date" THEN BEGIN
                                DFilter2 := RegDate + '..' + TDate;
                                DFilter := '01/01/05..' + TDate;
                            END;
                            IF Receipt.Date = CourseReg."Registration Date" THEN BEGIN
                                DFilter2 := TDate + '..' + TDate;
                                DFilter := '01/01/05..' + FORMAT(Receipt.Date);
                            END;

                            //************JK
                        END;
                    END;
                END;

                IF CDesc = '' THEN BEGIN
                    RItems.RESET;
                    RItems.SETRANGE(RItems."Receipt No", Receipt."Receipt No.");
                    IF RItems.FIND('+') THEN BEGIN
                        CDesc := '';
                        CourseReg.RESET;
                        CourseReg.SETRANGE(CourseReg."Student No.", Receipt."Student No.");
                        CourseReg.SETRANGE(CourseReg."Reg. Transacton ID", RItems."Reg. No");
                        IF CourseReg.FIND('-') THEN BEGIN
                            IF CourseReg."Student Type" = CourseReg."Student Type"::" " THEN
                                Session1 := 'Full Time'
                            ELSE
                                Session1 := 'Part Time';
                            IF CourseReg."Registration Date" <> 0D THEN BEGIN
                                CDesc := CourseReg.Programme + ', ' + CourseReg.Stage + ', ' + CourseReg.Semester + ', ' + FORMAT(CourseReg."Student Type");
                                RegDate := FORMAT(CourseReg."Registration Date");
                                PRegDate := FORMAT(CALCDATE('-1D', CourseReg."Registration Date"));
                                /*IF Receipt.Date < CourseReg."Registration Date" THEN BEGIN
                                DFilter2:='01/01/05..'+'01/01/09';
                                DFilter:='01/01/01..01/01/01';
                                END ELSE BEGIN
                                DFilter2:=RegDate +'..'+TDate;
                                DFilter:='01/01/05..'+PRegDate;
                                END;*/

                                ///***********JK
                                IF Receipt.Date < CourseReg."Registration Date" THEN BEGIN
                                    DFilter2 := '01/01/05..' + RegDate;
                                    DFilter := '01/01/01..01/01/01';

                                END;
                                IF Receipt.Date > CourseReg."Registration Date" THEN BEGIN
                                    DFilter2 := RegDate + '..' + TDate;
                                    DFilter := '01/01/05..' + TDate;
                                END;
                                IF Receipt.Date = CourseReg."Registration Date" THEN BEGIN
                                    DFilter2 := TDate + '..' + TDate;
                                    DFilter := '01/01/05..' + FORMAT(Receipt.Date);
                                END;

                                //************JK

                            END;
                        END;
                    END;
                END;


                RItems.RESET;
                RItems.SETRANGE(RItems."Receipt No", Receipt."Receipt No.");
                IF RItems.FIND('+') THEN BEGIN
                    CDesc := '';
                    CourseReg.RESET;
                    CourseReg.SETRANGE(CourseReg."Student No.", Receipt."Student No.");
                    CourseReg.SETRANGE(CourseReg."Reg. Transacton ID", RItems."Reg. No");
                    IF CourseReg.FIND('-') THEN BEGIN
                        IF CourseReg."Student Type" = CourseReg."Student Type"::" " THEN
                            Session1 := 'Full Time'
                        ELSE
                            Session1 := 'Part Time';
                        IF Prog.GET(CourseReg.Programme) THEN
                            IF (Prog.Code = 'KCABSCIT') OR (Prog.Code = 'KCABCOM') THEN
                                CDesc := CourseReg.Programme + ', ' + CourseReg.Semester + ', ' + FORMAT(CourseReg."Student Type")
                            ELSE
                                CDesc := CourseReg.Programme + ', ' + CourseReg.Stage + ', ' + CourseReg.Semester + ', ' + FORMAT(CourseReg."Student Type");
                    END;
                END;


                CourseReg.RESET;
                CourseReg.SETRANGE(CourseReg."Reg. Transacton ID", RItems."Reg. No");
                IF CourseReg.FIND('-') = FALSE THEN
                    DFilter := '01/01/01..01/01/01';



                Cust.RESET;
                //Cust.SETFILTER(Cust."Date Filter",DFilter) JK Not necessary
                Cust.SETRANGE(Cust."No.", Receipt."Student No.");
                IF Cust.FIND('-') THEN BEGIN
                    Cust.CALCFIELDS(Cust."Student Balance2"); //Balance (LCY)
                    Names := Cust.Name;
                    BalBF := Cust."Student Balance2";// Cust."Balance (LCY)";
                END;



                Cust.RESET;
                Cust.SETFILTER(Cust."Date Filter", DFilter2);
                Cust.SETRANGE(Cust."No.", Receipt."Student No.");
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

                Cust.RESET;
                IF Cust.FIND('-') THEN BEGIN
                    Cust.SETRANGE(Cust."No.", "Student No.");
                    Receipt."Campus Code" := Cust."Global Dimension 1 Code";
                    Receipt.MODIFY;
                END;




                CheckReport.InitTextVariable;
                //CheckReport.FormatNoText(NumberText,CheckAmount,GenJnlLine."Currency Code");
                CheckReport.FormatNoText(NumberText, Receipt.Amount, '');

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
        CLEAR(RegDate);
        CLEAR(PRegDate);
        CLEAR(DFilter2);
        CLEAR(DFilter);
        CLEAR(BalBF);
    end;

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
        Bal: Decimal;
}

