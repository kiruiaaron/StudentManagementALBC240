

report 51523203 "Travel Requisition Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Travel Requisition Report.rdlc';

    dataset
    {
        dataitem( "Imprest Header"; "Imprest Header")
        {
            RequestFilterFields = "No.";
            column(Type_ImprestHeader; "Imprest Header".Type)
            {
            }
            column(No_ImprestHeader; "Imprest Header"."No.")
            {
            }
            column(Date_ImprestHeader; "Imprest Header".Date)
            {
            }
            column(Payee_ImprestHeader; "Imprest Header".Payee)
            {
            }
            column(OnBehalfOf_ImprestHeader; "Imprest Header"."On Behalf Of")
            {
            }
            column(Cashier_ImprestHeader; "Imprest Header".Cashier)
            {
            }
            column(TotalPaymentAmount_ImprestHeader; "Imprest Header"."Total Payment Amount")
            {
            }
            column(TotalVATAmount_ImprestHeader; "Imprest Header"."Total VAT Amount")
            {
            }
            column(TotalNetAmount_ImprestHeader; "Imprest Header"."Total Net Amount")
            {
            }
            column(AccountNo_ImprestHeader; "Imprest Header"."Account No.")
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
            column(ShortcutDimension3Code_ImprestHeader; "Imprest Header"."Shortcut Dimension 3 Code")
            {
            }
            column(ShortcutDimension4Code_ImprestHeader; "Imprest Header"."Shortcut Dimension 4 Code")
            {
            }
            column(DepartmentName_ImprestHeader; "Imprest Header"."Department Name")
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
            column(Approver6; "6thApprover")
            {
            }
            column(Approverdate6; "6thApproverdate")
            {
            }
            column(IsTravel_ImprestHeader; "Imprest Header"."Is Travel")
            {
            }
            column(NatureofBusiness_ImprestHeader; "Imprest Header"."Nature of Business")
            {
            }
            column(DateCommenced_ImprestHeader; "Imprest Header"."Date Commenced")
            {
            }
            column(DateResumedDuty_ImprestHeader; "Imprest Header"."Date Resumed Duty")
            {
            }
            column(ContactPersonCode_ImprestHeader; "Imprest Header"."Contact Person Code")
            {
            }
            column(ContactPersonName_ImprestHeader; "Imprest Header"."Contact Person Name")
            {
            }
            column(ContactPersonDesignation_ImprestHeader; "Imprest Header"."Contact Person Designation")
            {
            }
            column(ContactPersonTelephone_ImprestHeader; "Imprest Header"."Contact Person Telephone")
            {
            }
            column(Designation_ImprestHeader; "Imprest Header".Designation)
            {
            }
            column(Purpose_ImprestHeader; "Imprest Header".Purpose)
            {
            }
            dataitem("Imprest Lines"; "Imprest Lines")
            {
                DataItemLink = No = FIELD("No.");
                column(No_ImprestLines; "Imprest Lines".No)
                {
                }
                column(AccountNo_ImprestLines; "Imprest Lines"."Account No")
                {
                }
                column(AccountName_ImprestLines; "Imprest Lines"."Account Name")
                {
                }
                column(Amount_ImprestLines; "Imprest Lines".Amount)
                {
                }
                column(DueDate_ImprestLines; "Imprest Lines"."Due Date")
                {
                }
                column(ImprestHolder_ImprestLines; "Imprest Lines"."Imprest Holder")
                {
                }
                column(ActualSpent_ImprestLines; "Imprest Lines"."Actual Spent")
                {
                }
                column(GlobalDimension1Code_ImprestLines; "Imprest Lines"."Global Dimension 1 Code")
                {
                }
                column(Applyto_ImprestLines; "Imprest Lines"."Apply to")
                {
                }
                column(ApplytoID_ImprestLines; "Imprest Lines"."Apply to ID")
                {
                }
                column(SurrenderDate_ImprestLines; "Imprest Lines"."Surrender Date")
                {
                }
                column(Surrendered_ImprestLines; "Imprest Lines".Surrendered)
                {
                }
                column(MRNo_ImprestLines; "Imprest Lines"."M.R. No")
                {
                }
                column(DateIssued_ImprestLines; "Imprest Lines"."Date Issued")
                {
                }
                column(TypeofSurrender_ImprestLines; "Imprest Lines"."Type of Surrender")
                {
                }
                column(DeptVchNo_ImprestLines; "Imprest Lines"."Dept. Vch. No.")
                {
                }
                column(CashSurrenderAmt_ImprestLines; "Imprest Lines"."Cash Surrender Amt")
                {
                }
                column(BankPettyCash_ImprestLines; "Imprest Lines"."Bank/Petty Cash")
                {
                }
                column(SurrenderDocNo_ImprestLines; "Imprest Lines"."Surrender Doc No.")
                {
                }
                column(DateTaken_ImprestLines; "Imprest Lines"."Date Taken")
                {
                }
                column(Purpose_ImprestLines; "Imprest Lines".Purpose)
                {
                }
                column(ShortcutDimension2Code_ImprestLines; "Imprest Lines"."Shortcut Dimension 2 Code")
                {
                }
                column(BudgetaryControlAC_ImprestLines; "Imprest Lines"."Budgetary Control A/C")
                {
                }
                column(ShortcutDimension3Code_ImprestLines; "Imprest Lines"."Shortcut Dimension 3 Code")
                {
                }
                column(ShortcutDimension4Code_ImprestLines; "Imprest Lines"."Shortcut Dimension 4 Code")
                {
                }
                column(Committed_ImprestLines; "Imprest Lines".Committed)
                {
                }
                column(AdvanceType_ImprestLines; "Imprest Lines"."Advance Type")
                {
                }
                column(CurrencyFactor_ImprestLines; "Imprest Lines"."Currency Factor")
                {
                }
                column(CurrencyCode_ImprestLines; "Imprest Lines"."Currency Code")
                {
                }
                column(AmountLCY_ImprestLines; "Imprest Lines"."Amount LCY")
                {
                }
                column(EFTBankAccountNo_ImprestLines; "Imprest Lines"."EFT Bank Account No")
                {
                }
                column(EFTBankCode_ImprestLines; "Imprest Lines"."EFT Bank Code")
                {
                }
                column(EFTAccountName_ImprestLines; "Imprest Lines"."EFT Account Name")
                {
                }
                column(UnitAmount_ImprestLines; "Imprest Lines"."Unit Amount")
                {
                }
                column(Quantity_ImprestLines; "Imprest Lines".Quantity)
                {
                }
                column(JobGrade_ImprestLines; "Imprest Lines"."Job Grade")
                {
                }
                column(LineNo_ImprestLines; "Imprest Lines"."Line No.")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                ApprovalEntries.RESET;
                //ApprovalEntries.SETRANGE(ApprovalEntries."Table ID",50002);
                ApprovalEntries.SETRANGE(ApprovalEntries."Document No.", "No.");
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
                            IF UserRecApp1.GET("1stApprover") THEN;
                               //TODO UserRecApp1.CALCFIELDS(UserRecApp1.Picture);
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
                        IF ApprovalEntries."Sequence No." = 2 THEN BEGIN
                            "3rdApprover" := ApprovalEntries."Approver ID";
                            "3rdApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp3.GET("3rdApprover") THEN;
                               //TODO  UserRecApp3.CALCFIELDS(UserRecApp3.Picture);
                        END;

                        IF ApprovalEntries."Sequence No." = 3 THEN BEGIN
                            "4thApprover" := ApprovalEntries."Approver ID";
                            "4thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp4.GET("4thApprover") THEN;
                              //TODO  UserRecApp4.CALCFIELDS(UserRecApp4.Picture);

                        END;
                        IF ApprovalEntries."Sequence No." = 4 THEN BEGIN
                            "5thApprover" := ApprovalEntries."Approver ID";
                            "5thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp5.GET("5thApprover") THEN;
                                //TODO UserRecApp5.CALCFIELDS(UserRecApp5.Picture);

                        END;
                        IF ApprovalEntries."Sequence No." = 5 THEN BEGIN
                            "6thApprover" := ApprovalEntries."Approver ID";
                            "6thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp6.GET("6thApprover") THEN;
                               //TODO UserRecApp6.CALCFIELDS(UserRecApp6.Picture);

                        END;



                    UNTIL ApprovalEntries.NEXT = 0;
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

    var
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
        "4thApprover": Text[100];
        "4thApproverdate": DateTime;
        UserRecApp4: Record "User Setup";
        "5thApprover": Text[100];
        "5thApproverdate": DateTime;
        UserRecApp5: Record "User Setup";
        "6thApprover": Text[100];
        "6thApproverdate": DateTime;
        UserRecApp6: Record "User Setup";
        i: Integer;
}

