

report 51523081 "Receipt - Application2"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Receipt - Application2.rdlc';

    dataset
    {
        dataitem("Application Receipt"; "Application Receipt")
        {
            DataItemTableView = SORTING("Receipt No.");
            RequestFilterFields = "Receipt No.";
            column(ReceiptNo_ApplicationReceipt; "Application Receipt"."Receipt No.")
            {
                IncludeCaption = true;
            }
            column(Application_ApplicationReceipt; "Application Receipt".Application)
            {
            }
            column(Surname_ApplicationReceipt; "Application Receipt".Surname)
            {
            }
            column(ApplicantName_ApplicationReceipt; "Application Receipt"."Applicant Name")
            {
            }
            column(PaymentMode_ApplicationReceipt; "Application Receipt"."Payment Mode")
            {
            }
            column(TotalCharges_ApplicationReceipt; "Application Receipt"."Total Charges")
            {
            }
            column(ReceiptDate_ApplicationReceipt; "Application Receipt"."Receipt Date")
            {
            }
            column(Course; ProgDesc)
            {
            }
            column(Amount_In_Words; NumberText[1])
            {
            }
            column(Balance_B_F; BalBF)
            {
            }
            column(OustandingBal; OBal)
            {
            }
            column(PaymentRef_; "Application Receipt"."Payment Document No.")
            {
            }
            dataitem("Application Receipt Lines"; "Application Receipt Lines")
            {
                DataItemLink = "No." = FIELD("Receipt No.");
                column(Description_ApplicationReceiptLines; "Application Receipt Lines".Description)
                {
                }
                column(Amount_ApplicationReceiptLines; "Application Receipt Lines".Amount)
                {
                }
            }

            trigger OnAfterGetRecord()
            begin

                "Application Receipt".CALCFIELDS("Application Receipt"."Total Charges");

                TDate := FORMAT("Application Receipt"."Receipt Date");
                DFilter := '01/01/01..01/01/01';
                CDesc := '';

                RItems.RESET;
                RItems.SETRANGE(RItems."Receipt No", "Application Receipt"."Receipt No.");
                IF RItems.FIND('-') THEN BEGIN
                    CDesc := '';
                    CourseReg.RESET;
                    CourseReg.SETRANGE(CourseReg."Student No.", "Application Receipt".Application);
                    CourseReg.SETRANGE(CourseReg."Reg. Transacton ID", RItems."Reg. No");
                    IF CourseReg.FIND('-') THEN BEGIN
                        IF CourseReg."Student Type" = CourseReg."Student Type"::" " THEN
                            Session1 := 'FULL TIME'
                        ELSE
                            Session1 := 'Part TIME';
                        IF CourseReg."Registration Date" <> 0D THEN BEGIN
                            CDesc := FORMAT(CourseReg.Programme + ', ' + CourseReg.Stage + ', ' + CourseReg.Semester + ', ' + Session1);
                            RegDate := FORMAT(CourseReg."Registration Date");
                            PRegDate := FORMAT(CALCDATE('-1D', CourseReg."Registration Date"));
                            IF "Application Receipt"."Receipt Date" < CourseReg."Registration Date" THEN BEGIN
                                DFilter2 := '01/01/05..' + '31/12/08';
                                DFilter := '01/01/01..01/01/01';
                            END ELSE BEGIN
                                DFilter2 := RegDate + '..' + TDate;
                                DFilter := '01/01/05..' + PRegDate;
                            END;
                        END;
                    END;
                END;

                IF CDesc = '' THEN BEGIN
                    RItems.RESET;
                    RItems.SETRANGE(RItems."Receipt No", "Application Receipt"."Receipt No.");
                    IF RItems.FIND('+') THEN BEGIN
                        CDesc := '';
                        CourseReg.RESET;
                        CourseReg.SETRANGE(CourseReg."Student No.", "Application Receipt".Application);
                        CourseReg.SETRANGE(CourseReg."Reg. Transacton ID", RItems."Reg. No");
                        IF CourseReg.FIND('-') THEN BEGIN
                            IF CourseReg."Student Type" = CourseReg."Student Type"::" " THEN
                                Session1 := 'Full Time'
                            ELSE
                                Session1 := 'Part Time';
                            IF CourseReg."Registration Date" <> 0D THEN BEGIN
                                CDesc := FORMAT(CourseReg.Programme + ', ' + CourseReg.Stage + ', ' + CourseReg.Semester + ', ' + Session1);
                                RegDate := FORMAT(CourseReg."Registration Date");
                                PRegDate := FORMAT(CALCDATE('-1D', CourseReg."Registration Date"));
                                IF "Application Receipt"."Receipt Date" < CourseReg."Registration Date" THEN BEGIN
                                    DFilter2 := '01/01/05..' + '31/12/08';
                                    DFilter := '01/01/01..01/01/01';
                                END ELSE BEGIN
                                    DFilter2 := RegDate + '..' + TDate;
                                    DFilter := '01/01/05..' + PRegDate;
                                END;
                            END;
                        END;
                    END;
                END;


                RItems.RESET;
                RItems.SETRANGE(RItems."Receipt No", "Application Receipt"."Receipt No.");
                IF RItems.FIND('+') THEN BEGIN
                    CDesc := '';
                    CourseReg.RESET;
                    CourseReg.SETRANGE(CourseReg."Student No.", "Application Receipt".Application);
                    CourseReg.SETRANGE(CourseReg."Reg. Transacton ID", RItems."Reg. No");
                    IF CourseReg.FIND('-') THEN BEGIN
                        IF CourseReg."Student Type" = CourseReg."Student Type"::" " THEN
                            Session1 := 'Full Time'
                        ELSE
                            Session1 := 'Part Time';

                        CDesc := FORMAT(CourseReg.Programme + ', ' + CourseReg.Stage + ', ' + CourseReg.Semester + ', ' + Session1);
                    END;
                END;


                CourseReg.RESET;
                CourseReg.SETRANGE(CourseReg."Reg. Transacton ID", RItems."Reg. No");
                IF CourseReg.FIND('-') = FALSE THEN
                    DFilter := '01/01/01..01/01/01';


                Cust.RESET;
                Cust.SETFILTER(Cust."Date Filter", DFilter);
                Cust.SETRANGE(Cust."No.", "Application Receipt".Application);
                IF Cust.FIND('-') THEN BEGIN
                    Cust.CALCFIELDS(Cust."Balance (LCY)");
                    Names := Cust.Name;
                    BalBF := Cust."Balance (LCY)";
                END;

                Cust.RESET;
                Cust.SETFILTER(Cust."Date Filter", DFilter2);
                Cust.SETRANGE(Cust."No.", "Application Receipt".Application);
                IF Cust.FIND('-') THEN BEGIN
                    Cust.CALCFIELDS(Cust."Debit Amount (LCY)", Cust."Credit Amount (LCY)", Cust."Balance (LCY)");
                    Names := Cust.Name;
                    Debit := Cust."Debit Amount (LCY)";
                    Credit := Cust."Credit Amount (LCY)";
                    OBal := ((Debit + BalBF) - Credit);
                END;


                Cust.RESET;
                IF Cust.FIND('-') THEN BEGIN
                    Cust.SETRANGE(Cust."No.", Application);
                    //"Application Receipt"."Auto  Receipt Date" := Cust."Global Dimension 1 Code";
                    "Application Receipt".MODIFY;
                END;


                //PKK
                EqHeader.RESET;
                EqHeader.SETRANGE(EqHeader."Enquiry No.", "Application Receipt".Application);
                IF EqHeader.FIND('-') THEN
                    Names := EqHeader."Name(Surname First)";
                //PKK

                //
                App.RESET;
                App.SETRANGE(App.Application, "Application Receipt".Application);
                IF App.FIND('-') THEN
                    Prog := App.Programme;
                IF Prog <> '' THEN
                    IF Progs.GET(Prog) THEN
                        ProgDesc := Progs.Description;


                //


                CheckReport.InitTextVariable;
                //CheckReport.FormatNoText(NumberText,CheckAmount,GenJnlLine."Currency Code");
                CheckReport.FormatNoText(NumberText, "Application Receipt"."Total Charges", '');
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
        ProgDesc: Text[250];
        Progs: Record Programme;
        Prog: Code[50];
        App: Record "Application Receipt";
        Cust: Record Customer;
        Names: Text[200];
        Debit: Decimal;
        Credit: Decimal;
        "Oustanding Bal": Decimal;
        CourseReg: Record "Course Registration";
        Course: Text[250];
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
        EqHeader: Record "Enquiry Header";
        Session1: Text[50];
}

