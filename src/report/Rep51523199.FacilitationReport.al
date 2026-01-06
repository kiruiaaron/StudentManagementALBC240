

report 51523199 "Facilitation Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Facilitation Report.rdlc';

    dataset
    {
        dataitem("Imprest Header"; "Imprest Header")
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
            column(Purpose_ImprestHeader; "Imprest Header".Purpose)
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
                            /* IF HREmployee.GET(UserRecApp1."Employee ID") THEN BEGIN
                                IF TenantMedia1.GET(HREmployee.Signature.MEDIAID) THEN
                                    TenantMedia1.CALCFIELDS(Content);
                            END; *///TODO
                                   //
                            IF UserRecApp2.GET("2ndApprover") THEN;
                            /*  IF HREmployee.GET(UserRecApp2."Employee ID") THEN BEGIN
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
                        IF ApprovalEntries."Sequence No." = 2 THEN BEGIN
                            "3rdApprover" := ApprovalEntries."Approver ID";
                            "3rdApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp3.GET("3rdApprover") THEN;
                            /*  IF HREmployee.GET(UserRecApp3."Employee ID") THEN BEGIN
                                 IF TenantMedia3.GET(HREmployee.Signature.MEDIAID) THEN
                                     TenantMedia3.CALCFIELDS(Content);
                             END; *///TODO
                        END;

                        IF ApprovalEntries."Sequence No." = 3 THEN BEGIN
                            "4thApprover" := ApprovalEntries."Approver ID";
                            "4thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp4.GET("4thApprover") THEN;
                            /* IF HREmployee.GET(UserRecApp4."Employee ID") THEN BEGIN
                                IF TenantMedia4.GET(HREmployee.Signature.MEDIAID) THEN
                                    TenantMedia4.CALCFIELDS(Content);
                            END; *///TODO

                        END;
                        IF ApprovalEntries."Sequence No." = 4 THEN BEGIN
                            "5thApprover" := ApprovalEntries."Approver ID";
                            "5thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp5.GET("5thApprover") THEN;
                            /* IF HREmployee.GET(UserRecApp5."Employee ID") THEN BEGIN
                                IF TenantMedia5.GET(HREmployee.Signature.MEDIAID) THEN
                                    TenantMedia5.CALCFIELDS(Content);
                            END; *///TODO
                        END;
                        IF ApprovalEntries."Sequence No." = 5 THEN BEGIN
                            "6thApprover" := ApprovalEntries."Approver ID";
                            "6thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp6.GET("6thApprover") THEN;
                            /* IF HREmployee.GET(UserRecApp6."Employee ID") THEN BEGIN
                                IF TenantMedia6.GET(HREmployee.Signature.MEDIAID) THEN
                                    TenantMedia6.CALCFIELDS(Content);
                            END; *///TODO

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

