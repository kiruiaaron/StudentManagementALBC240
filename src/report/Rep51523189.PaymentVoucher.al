

report 51523189 "Payment Voucher"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Payment Voucher.rdlc';

    dataset
    {
        dataitem("Payments Header"; "Payments Header")
        {
            DataItemTableView = SORTING("On Behalf Of");
            RequestFilterFields = "On Behalf Of";
            column(DOCNAME; DOCNAME)
            {
            }
            column(Payments_Header__No__; "No.")
            {
            }
            column(PayeeName_PaymentHeader; "Payments Header".Payee)
            {
            }
            column(Payee_PaymentsHeader; "Payments Header".Payee)
            {
            }
            column(CurrCode; CurrCode)
            {
            }
            column(StrCopyText; StrCopyText)
            {
            }
            column(Payments_Header__Cheque_No__; "Reference No.")
            {
            }
            column(Payments_Header_Payee; PayeeNamesII)
            {
            }
            column(RefferenceNew; RefferenceNew)
            {
            }
            column(Payments_Header__Payments_Header__Date; "Payments Header".Date)
            {
            }
            column(Date_PaymentsHeader; "Payments Header".Date)
            {
            }
            column(Payments_Header__Global_Dimension_1_Code_; "Global Dimension 1 Code")
            {
            }
            column(Payments_Header__Shortcut_Dimension_2_Code_; "Payments Header"."Shortcut Dimension 2 Code")
            {
            }
            column(ShortcutDimension2Code_PaymentsHeader; "Payments Header"."Shortcut Dimension 2 Code")
            {
            }
            column(USERID; USERID)
            {
            }
            column(NumberText_1_; NumberText[1])
            {
            }
            column(TTotal; TTotal)
            {
            }
            column(TIME_PRINTED_____FORMAT_TIME_; 'TIME PRINTED:' + FORMAT(TIME))
            {
                AutoFormatType = 1;
            }
            column(DATE_PRINTED_____FORMAT_TODAY_0_4_; 'DATE PRINTED:' + FORMAT(TODAY, 0, 4))
            {
                AutoFormatType = 1;
            }
            column(CurrCode_Control1102756010; CurrCode)
            {
            }
            column(CurrCode_Control1102756012; CurrCode)
            {
            }
            column(Approved_; 'Approved')
            {
                AutoFormatType = 1;
            }
            column(Approval_Status_____; 'Approval Status' + ':')
            {
                AutoFormatType = 1;
            }
            column(TIME_PRINTED_____FORMAT_TIME__Control1102755003; 'TIME PRINTED:' + FORMAT(TIME))
            {
                AutoFormatType = 1;
            }
            column(DATE_PRINTED_____FORMAT_TODAY_0_4__Control1102755004; 'DATE PRINTED:' + FORMAT(TODAY, 0, 4))
            {
                AutoFormatType = 1;
            }
            column(USERID_Control1102755012; USERID)
            {
            }
            column(NumberText_1__Control1102755016; NumberText[1])
            {
            }
            column(TTotal_Control1102755034; TTotal)
            {
            }
            column(CurrCode_Control1102755035; CurrCode)
            {
            }
            column(CurrCode_Control1102755037; CurrCode)
            {
            }
            column(VATCaption; VATCaptionLbl)
            {
            }
            column(PAYMENT_DETAILSCaption; PAYMENT_DETAILSCaptionLbl)
            {
            }
            column(AMOUNTCaption; AMOUNTCaptionLbl)
            {
            }
            column(NET_AMOUNTCaption; NET_AMOUNTCaptionLbl)
            {
            }
            column(W_TAXCaption; W_TAXCaptionLbl)
            {
            }
            column(Document_No___Caption; Document_No___CaptionLbl)
            {
            }
            column(Currency_Caption; Currency_CaptionLbl)
            {
            }
            column(Payment_To_Caption; Payment_To_CaptionLbl)
            {
            }
            column(Document_Date_Caption; Document_Date_CaptionLbl)
            {
            }
            column(Cheque_No__Caption; Cheque_No__CaptionLbl)
            {
            }
            column(Payments_Header__Global_Dimension_1_Code_Caption; FIELDCAPTION("Global Dimension 1 Code"))
            {
            }
            column(Payments_Header__Shortcut_Dimension_2_Code_Caption; FIELDCAPTION("Shortcut Dimension 2 Code"))
            {
            }
            column(R_CENTERCaption; R_CENTERCaptionLbl)
            {
            }
            column(PROJECTCaption; PROJECTCaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(Printed_By_Caption; Printed_By_CaptionLbl)
            {
            }
            column(Amount_in_wordsCaption; Amount_in_wordsCaptionLbl)
            {
            }
            column(EmptyStringCaption; EmptyStringCaptionLbl)
            {
            }
            column(EmptyStringCaption_Control1102755013; EmptyStringCaption_Control1102755013Lbl)
            {
            }
            column(Amount_in_wordsCaption_Control1102755021; Amount_in_wordsCaption_Control1102755021Lbl)
            {
            }
            column(Printed_By_Caption_Control1102755026; Printed_By_Caption_Control1102755026Lbl)
            {
            }
            column(TotalCaption_Control1102755033; TotalCaption_Control1102755033Lbl)
            {
            }
            column(Signature_Caption; Signature_CaptionLbl)
            {
            }
            column(Date_Caption; Date_CaptionLbl)
            {
            }
            column(Name_Caption; Name_CaptionLbl)
            {
            }
            column(RecipientCaption; RecipientCaptionLbl)
            {
            }
            column(CompanyInfoName; CompanyInfo.Name)
            {
            }
            column(CompanyInfoAddress; CompanyInfo.Address)
            {
            }
            column(CompanyInfoAddress2; CompanyInfo."Address 2")
            {
            }
            column(CompanyInfoPic; CompanyInfo.Picture)
            {
            }
            column(Bank; "Payments Header"."Paying Bank Account")
            {
                IncludeCaption = true;
            }
            column(BankName; "Payments Header"."Bank Name")
            {
                IncludeCaption = true;
            }
            column(BankName_PaymentsHeader; "Payments Header"."Bank Name")
            {
            }
            column(PayingBankAccount_PaymentsHeader; "Payments Header"."Paying Bank Account")
            {
            }
            column(PayMode; "Payments Header"."Pay Mode")
            {
                IncludeCaption = true;
            }
            column(PayMode_PaymentsHeader; "Payments Header"."Pay Mode")
            {
            }
            column(PreparedBy; "Payments Header"."Bank Name")
            {
            }
            column(CheckedBy; "Payments Header"."Bank Name")
            {
            }
            column(ApprovedBy; "Payments Header"."Bank Name")
            {
            }
            column(AllowanceDoc; "Payments Header"."Paying Bank Account")
            {
            }
            column(DocNo; "Payments Header"."Paying Bank Account")
            {
            }
            column(PayeeType_PaymentHeader; "Payments Header".Payee)
            {
            }
            column(PayeeNo_PaymentHeader; "Payments Header".Payee)
            {
            }
            column(Approver1; "1stApprover")
            {
            }
            column(Approver2; "2ndApprover")
            {
            }
            column(approverDate1; "1stapproverDate")
            {
            }
            column(approverdate2; "2ndapproverdate")
            {
            }
            column(Approver3; "3rdApprover")
            {
            }
            column(Approverdate3; "3rdApproverdate")
            {
            }
            column(Approver4; "4thApprover")
            {
            }
            column(Approverdate4; "4thApproverdate")
            {
            }
            column(Approver5; "5thApprover")
            {
            }
            column(Approverdate5; "5thApproverdate")
            {
            }
            column(TenantMedia1_Content; TenantMedia1.Content)
            {
            }
            column(TenantMedia2_Content; TenantMedia2.Content)
            {
            }
            column(TenantMedia3_Content; TenantMedia3.Content)
            {
            }
            column(TenantMedia4_Content; TenantMedia4.Content)
            {
            }
            column(TenantMedia5_Content; TenantMedia5.Content)
            {
            }
            column(TenantMedia6_Content; TenantMedia6.Content)
            {
            }
            column(TenantMedia7_Content; TenantMedia7.Content)
            {
            }
            column(TenantMedia8_Content; TenantMedia8.Content)
            {
            }
            dataitem("Payment Line"; "Payment Line")
            {
                DataItemLink = No = FIELD("No.");
                column(Payment_Line__Net_Amount__; "Net Amount")
                {
                }
                column(Payment_Line_Amount; "Payment Line".Amount)
                {
                }
                column(Transaction_Name_______Account_No________Account_Name_____; "Payment Line"."Account Name")
                {
                }
                column(AccountNo_PaymentLine; "Account No.")
                {
                }
                column(AccountName_PaymentLine; "Account Name")
                {
                }
                column(Payment_remarks; "Payment Line"."Transaction Name")
                {
                }
                column(TransactionName_PaymentLine; "Payment Line"."Transaction Name")
                {
                }
                column(Payment_Line__Withholding_Tax_Amount_; "Payment Line"."Withholding Tax Amount")
                {
                }
                column(Payment_Line__VAT_Amount_; "Payment Line"."VAT Amount")
                {
                }
                column(VATAmount_PaymentLine; "Payment Line"."VAT Amount")
                {
                }
                column(Payment_Line__Global_Dimension_1_Code_; "Global Dimension 1 Code")
                {
                }
                column(Payment_Line__Shortcut_Dimension_2_Code_; "Payment Line"."Shortcut Dimension 2 Code")
                {
                }
                column(ShortcutDimension2Code_PaymentLine; "Payment Line"."Shortcut Dimension 2 Code")
                {
                }
                column(Payment_Line_Line_No_; "Payment Line"."Line No.")
                {
                }
                column(Payment_Line_No; "Payment Line".No)
                {
                }
                column(No_PaymentLine; "Payment Line".No)
                {
                }
                column(Payment_Line_Type; "Payment Line".Type)
                {
                }
                column(Type_PaymentLine; "Payment Line".Type)
                {
                }

                trigger OnAfterGetRecord()
                begin


                    TTotal := TTotal + "Net Amount";
                end;
            }
            dataitem(Total; Integer)
            {
                DataItemTableView = SORTING(Number)
                                    ORDER(Ascending)
                                    WHERE(Number = CONST(1));
            }
            dataitem(DataItem5444; Integer)
            {
                DataItemTableView = SORTING(Number)
                                    ORDER(Ascending)
                                    WHERE(Number = CONST(1));
            }

            trigger OnAfterGetRecord()
            begin
                StrCopyText := '';
                IF "No. Printed" >= 1 THEN BEGIN
                    StrCopyText := DUPLICATE;
                END;
                TTotal := 0;

                DOCNAME := CHEQUEVOUCHER;

                CALCFIELDS("Payments Header"."Total Payment Amount", "Payments Header"."Total Net Amount", "Payments Header"."Total Witholding Tax Amount");
                CheckReport.InitTextVariable();
                CheckReport.FormatNoText(NumberText, ("Payments Header"."Total Net Amount"), '');


                /*IF "Payment Header"."Payee Type"="Payment Header"."Payee Type"::Meeting THEN BEGIN
                  IF "Payment Header"."Board Individual Payment"=FALSE THEN BEGIN
                    PayeeNamesII:="Payment Header"."Bank Account Name";
                  END ELSE BEGIN
                    PayeeNamesII:="Payment Header"."Payee Name";
                  END;
                END;
                
                IF "Payment Header"."Payee Type"<>"Payment Header"."Payee Type"::Meeting THEN BEGIN
                      PayeeNamesII:="Payment Header"."Payee Name";
                 END;
                
                
                
                IF "Payment Header"."Payment Mode"="Payment Header"."Payment Mode"::Cheque THEN BEGIN
                  RefferenceNew:="Payment Header"."Cheque No.";
                  END ELSE BEGIN
                  RefferenceNew:="Payment Header"."Reference No.";
                  END;
                  */

                //Get Signatures from the UserSetup Table****Start
                //IF ApprovalEntries.GET("Payment Header"."No.") THEN BEGIN
                ApprovalEntries.SETRANGE("Document No.", "Payments Header"."No.");
                IF ApprovalEntries.FIND('-') THEN BEGIN


                    ApprovalEntries.RESET;
                    //ApprovalEntries.SETRANGE(ApprovalEntries."Table ID",50002);
                    ApprovalEntries.SETRANGE(ApprovalEntries."Document No.", "Payments Header"."No.");
                    ApprovalEntries.SETRANGE(ApprovalEntries.Status, ApprovalEntries.Status::Approved);
                    IF ApprovalEntries.FIND('-') THEN //BEGIN
                    BEGIN
                        i := 0;
                        REPEAT
                            i := i + 1;
                            IF i = 1 THEN BEGIN
                                "1stApprover" := ApprovalEntries."Sender ID";
                                "2ndApprover" := ApprovalEntries."Approver ID";
                                "1stapproverDate" := ApprovalEntries."Date-Time Sent for Approval";
                                "2ndapproverdate" := ApprovalEntries."Last Date-Time Modified";
                                IF UserRecApp1.GET("1stApprover") THEN
                                    //TODO UserRecApp1.CALCFIELDS(UserRecApp1.Picture);

                                    /*  IF HREmployee.GET(UserRecApp1."Employee ID") THEN BEGIN
                                         IF TenantMedia1.GET(HREmployee.Signature.MEDIAID) THEN
                                             TenantMedia1.CALCFIELDS(Content);
                                     END; *///TODO
                                    IF UserRecApp2.GET("2ndApprover") THEN;
                                /* IF HREmployee.GET(UserRecApp2."Employee ID") THEN BEGIN
                                    IF TenantMedia2.GET(HREmployee.Signature.MEDIAID) THEN
                                        TenantMedia2.CALCFIELDS(Content);
                                END; *///TODO

                            END;





                            //MESSAGE("1stApprover");

                            //MESSAGE("2ndApprover");

                            // IF i=2 THEN BEGIN
                            // "2ndApprover":=ApprovalEntries."Approver ID";
                            // "2ndapproverdate":=ApprovalEntries."Last Date-Time Modified";
                            // IF UserRecApp2.GET("2ndApprover") THEN
                            // UserRecApp2.CALCFIELDS(UserRecApp2.Picture);
                            // END;

                            //MESSAGE("2ndApprover");
                            IF i = 2 THEN BEGIN
                                "3rdApprover" := ApprovalEntries."Approver ID";
                                "3rdApproverdate" := ApprovalEntries."Last Date-Time Modified";
                                IF UserRecApp3.GET("3rdApprover") THEN;
                                //TODO UserRecApp3.CALCFIELDS(UserRecApp3.Picture);

                                /* IF HREmployee.GET(UserRecApp3."Employee ID") THEN BEGIN
                                    IF TenantMedia3.GET(HREmployee.Signature.MEDIAID) THEN
                                        TenantMedia3.CALCFIELDS(Content);
                                END; *///TODO

                            END;

                            IF i = 3 THEN BEGIN
                                "4thApprover" := ApprovalEntries."Approver ID";
                                "4thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                                IF UserRecApp4.GET("4thApprover") THEN;
                                //TODO UserRecApp4.CALCFIELDS(UserRecApp4.Picture);

                                /*  IF HREmployee.GET(UserRecApp4."Employee ID") THEN BEGIN
                                     IF TenantMedia4.GET(HREmployee.Signature.MEDIAID) THEN
                                         TenantMedia4.CALCFIELDS(Content);
                                 END; *///TODO

                            END;
                            IF i = 4 THEN BEGIN
                                "5thApprover" := ApprovalEntries."Approver ID";
                                "5thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                                IF UserRecApp5.GET("5thApprover") THEN;
                                //TODO UserRecApp5.CALCFIELDS(UserRecApp5.Picture);

                                /* IF HREmployee.GET(UserRecApp5."Employee ID") THEN BEGIN
                                    IF TenantMedia5.GET(HREmployee.Signature.MEDIAID) THEN
                                        TenantMedia5.CALCFIELDS(Content);
                                END; *///TODO

                            END;






                        UNTIL ApprovalEntries.NEXT = 0;
                    END;
                END;

                //Get Signatures from the UserSetup Table****End

            end;

            trigger OnPreDataItem()
            begin

                LastFieldNo := FIELDNO("No.");
                CurrCode := 'KES';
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
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
        ;
    end;

    var
        StrCopyText: Text[30];
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        DimVal: Record "Dimension Value";
        DimValName: Text[30];
        TTotal: Decimal;
        CheckReport: Report 1401;
        NumberText: array[2] of Text[80];
        STotal: Decimal;
        InvoiceCurrCode: Code[10];
        CurrCode: Code[10];
        GLSetup: Record 98;
        DOCNAME: Text[30];
        CompanyInfo: Record 79;
        CreationDoc: Boolean;
        PayeeNamesII: Text;
        RefferenceNew: Code[30];
        i: Integer;
        UserRec: Record "User Setup";
        "1stApprover": Text[100];
        "2ndApprover": Text[100];
        "1stapproverDate": DateTime;
        "2ndapproverdate": DateTime;
        UserRecApp1: Record "User Setup";
        UserRecApp2: Record "User Setup";
        UserRecApp3: Record "User Setup";
        "3rdApprover": Text[100];
        "3rdApproverdate": DateTime;
        ApprovalEntries: Record "Approval Entry";
        CompanyInformation: Record 79;
        VATCaptionLbl: Label 'VAT';
        PAYMENT_DETAILSCaptionLbl: Label 'PAYMENT DETAILS';
        AMOUNTCaptionLbl: Label 'AMOUNT';
        NET_AMOUNTCaptionLbl: Label 'AMOUNT';
        W_TAXCaptionLbl: Label 'W/TAX';
        Document_No___CaptionLbl: Label '"Document No.":';
        Currency_CaptionLbl: Label 'Currency:';
        Payment_To_CaptionLbl: Label 'Payment To:';
        Document_Date_CaptionLbl: Label 'Document Date:';
        Cheque_No__CaptionLbl: Label 'Cheque No.:';
        R_CENTERCaptionLbl: Label 'R.CENTER CODE';
        PROJECTCaptionLbl: Label 'PROJECT CODE';
        TotalCaptionLbl: Label 'Total';
        Printed_By_CaptionLbl: Label 'Printed By:';
        Amount_in_wordsCaptionLbl: Label 'Amount in words';
        EmptyStringCaptionLbl: Label '================================================================================================================================================================================================';
        EmptyStringCaption_Control1102755013Lbl: Label '================================================================================================================================================================================================';
        Amount_in_wordsCaption_Control1102755021Lbl: Label 'Amount in words';
        Printed_By_Caption_Control1102755026Lbl: Label 'Printed By:';
        TotalCaption_Control1102755033Lbl: Label 'Total';
        Signature_CaptionLbl: Label 'Signature:';
        Date_CaptionLbl: Label 'Date:';
        Name_CaptionLbl: Label 'Name:';
        RecipientCaptionLbl: Label 'Recipient';
        BudgetLbl: Label 'Budget';
        CHEQUEVOUCHER: Label 'CHEQUE PAYMENT VOUCHER';
        DUPLICATE: Label 'DUPLICATE';
        "4thApprover": Text[100];
        "4thApproverdate": DateTime;
        UserRecApp4: Record "User Setup";
        "5thApprover": Text[100];
        "5thApproverdate": DateTime;
        UserRecApp5: Record "User Setup";
        TenantMedia1: Record 2000000184;
        TenantMedia2: Record 2000000184;
        TenantMedia3: Record 2000000184;
        TenantMedia4: Record 2000000184;
        TenantMedia5: Record 2000000184;
        TenantMedia6: Record 2000000184;
        TenantMedia7: Record 2000000184;
        TenantMedia8: Record 2000000184;
        HREmployee: Record "HR Employee";
}

