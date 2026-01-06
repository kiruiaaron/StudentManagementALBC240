

report 51523214 "Memo Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Memo Report.rdlc';

    dataset
    {
        dataitem("Memo Header"; "Memo Header")
        {
            column(CompanyInformation_Picture; CompanyInformation.Picture)
            {
            }
            column(No_MemoHeader; "Memo Header"."No.")
            {
            }
            column(DocumentDate_MemoHeader; "Memo Header"."Document Date")
            {
            }
            column(DepartmentCode_MemoHeader; "Memo Header"."Department Code")
            {
            }
            column(Campus_MemoHeader; "Memo Header".Campus)
            {
            }
            column(EmployeeNo_MemoHeader; "Memo Header"."Employee No.")
            {
            }
            column(EmployeeName_MemoHeader; "Memo Header"."Employee Name")
            {
            }
            column(ApprovalStatus_MemoHeader; "Memo Header"."Approval Status")
            {
            }
            column(Subject_MemoHeader; "Memo Header".Subject)
            {
            }
            column(Description2_MemoHeader; "Memo Header"."Description 2")
            {
            }
            column(Description_MemoHeader; "Memo Header".Description)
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
            column(Approver7; "7thApprover")
            {
            }
            column(Approverdate7; "7thApproverdate")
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
            dataitem("Memo Line"; "Memo Line")
            {
                DataItemLink = "No." = FIELD("No.");
                column(No_MemoLine; "Memo Line"."No.")
                {
                }
                column(LineNo_MemoLine; "Memo Line"."Line No.")
                {
                }
                column(Item_MemoLine; "Memo Line".Item)
                {
                }
                column(UnitCost_MemoLine; "Memo Line"."Unit Cost")
                {
                }
                column(Quantity_MemoLine; "Memo Line".Quantity)
                {
                }
                column(Amount_MemoLine; "Memo Line".Amount)
                {
                }
                column(UserEmployeeNo_MemoLine; "Memo Line"."User Employee No.")
                {
                }
                column(Name_MemoLine; "Memo Line".Name)
                {
                }
            }
            dataitem("Approval Entry"; "Approval Entry")
            {
                DataItemLink = "Document No." = FIELD("No.");
                column(SenderID_ApprovalEntry; "Approval Entry"."Sender ID")
                {
                }
                column(ApproverID_ApprovalEntry; "Approval Entry"."Approver ID")
                {
                }
                column(Status_ApprovalEntry; "Approval Entry".Status)
                {
                }
                column(LastDateTimeModified_ApprovalEntry; "Approval Entry"."Last Date-Time Modified")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                ApprovalEntries.RESET;
                //ApprovalEntries.SETRANGE(ApprovalEntries."Table ID",50002);
                ApprovalEntries.SETRANGE(ApprovalEntries."Document No.", "No.");
                ApprovalEntries.SETRANGE(ApprovalEntries.Status, ApprovalEntries.Status::Approved);
                IF ApprovalEntries.FIND('-') THEN BEGIN
                    i := 0;
                    REPEAT
                        i := i + 1;
                        IF ApprovalEntries."Sequence No." = 1 THEN BEGIN

                            "1stApprover" := ApprovalEntries."Sender ID";
                            "2ndApprover" := ApprovalEntries."Approver ID";
                            "1stapproverDate" := ApprovalEntries."Date-Time Sent for Approval";
                            "2ndapproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp1.GET("1stApprover") THEN;
                            /* IF HREmployee.GET(UserRecApp1."Employee ID") THEN BEGIN
                                IF TenantMedia1.GET(HREmployee.Signature.MEDIAID) THEN
                                    TenantMedia1.CALCFIELDS(Content);
                            END; *///TODO


                        END;
                        //MESSAGE("1stApprover");

                        //MESSAGE("2ndApprover");

                        // IF i=2 THEN BEGIN
                        // "2ndApprover":=ApprovalEntries."Approver ID";
                        // "2ndapproverdate":=ApprovalEntries."Last Date-Time Modified";
                        IF UserRecApp2.GET("2ndApprover") THEN
                            /*  IF HREmployee.GET(UserRecApp2."Employee ID") THEN BEGIN
                                 IF TenantMedia2.GET(HREmployee.Signature.MEDIAID) THEN
                                     TenantMedia2.CALCFIELDS(Content);
                             END; *///TODO


                            //MESSAGE("2ndApprover");
                            IF ApprovalEntries."Sequence No." = 2 THEN BEGIN
                                "3rdApprover" := ApprovalEntries."Approver ID";
                                "3rdApproverdate" := ApprovalEntries."Last Date-Time Modified";
                                IF UserRecApp3.GET("3rdApprover") THEN;
                                /* IF HREmployee.GET(UserRecApp3."Employee ID") THEN BEGIN
                                    IF TenantMedia3.GET(HREmployee.Signature.MEDIAID) THEN
                                        TenantMedia3.CALCFIELDS(Content);
                                END; *///TODO

                            END;

                        IF ApprovalEntries."Sequence No." = 3 THEN BEGIN
                            /* IF ApprovalEntries."Delegate By" <> '' THEN BEGIN
                                "4thApprover" := ApprovalEntries."Delegate By";
                                "4thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                                IF UserRecApp4.GET("4thApprover") THEN
                                    IF HREmployee.GET(UserRecApp4."Employee ID") THEN BEGIN
                                        IF TenantMedia4.GET(HREmployee.Signature.MEDIAID) THEN
                                            TenantMedia4.CALCFIELDS(Content);
                                    END;

                                //fifth Approver
                                "5thApprover" := ApprovalEntries."Approver ID";
                                "5thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                                IF UserRecApp5.GET("5thApprover") THEN
                                    IF HREmployee.GET(UserRecApp5."Employee ID") THEN BEGIN
                                        IF TenantMedia5.GET(HREmployee.Signature.MEDIAID) THEN
                                            TenantMedia5.CALCFIELDS(Content);
                                    END;
                            END ELSE BEGIN
                                "4thApprover" := ApprovalEntries."Approver ID";
                                "4thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                                IF UserRecApp4.GET("4thApprover") THEN
                                    IF HREmployee.GET(UserRecApp4."Employee ID") THEN BEGIN
                                        IF TenantMedia4.GET(HREmployee.Signature.MEDIAID) THEN
                                            TenantMedia4.CALCFIELDS(Content);
                                    END;
                            END; *///TODO
                        END;
                    /* IF ApprovalEntries."Sequence No." = 4 THEN BEGIN
                        IF ApprovalEntries."Delegate By" <> '' THEN BEGIN
                            "5thApprover" := ApprovalEntries."Delegate By";
                            "5thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp5.GET("5thApprover") THEN
                                IF HREmployee.GET(UserRecApp5."Employee ID") THEN BEGIN
                                    IF TenantMedia5.GET(HREmployee.Signature.MEDIAID) THEN
                                        TenantMedia5.CALCFIELDS(Content);
                                END;     //6th
                            "6thApprover" := ApprovalEntries."Approver ID";
                            "6thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp6.GET("6thApprover") THEN
                                IF HREmployee.GET(UserRecApp6."Employee ID") THEN BEGIN
                                    IF TenantMedia6.GET(HREmployee.Signature.MEDIAID) THEN
                                        TenantMedia6.CALCFIELDS(Content);
                                END;

                        END ELSE BEGIN
                            "5thApprover" := ApprovalEntries."Approver ID";
                            "5thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp5.GET("5thApprover") THEN
                                IF HREmployee.GET(UserRecApp5."Employee ID") THEN BEGIN
                                    IF TenantMedia5.GET(HREmployee.Signature.MEDIAID) THEN
                                        TenantMedia5.CALCFIELDS(Content);
                                END;
                        END;
                    END; *///TODO
                           /* IF ApprovalEntries."Sequence No." = 5 THEN BEGIN
                               "6thApprover" := ApprovalEntries."Approver ID";
                               "6thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                               IF UserRecApp6.GET("6thApprover") THEN
                                   IF HREmployee.GET(UserRecApp6."Employee ID") THEN BEGIN
                                       IF TenantMedia6.GET(HREmployee.Signature.MEDIAID) THEN
                                           TenantMedia6.CALCFIELDS(Content);
                                   END;
                           END;
                           IF ApprovalEntries."Sequence No." = 6 THEN BEGIN
                               "7thApprover" := ApprovalEntries."Approver ID";
                               "7thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                               IF UserRecApp7.GET("7thApprover") THEN
                                   IF HREmployee.GET(UserRecApp7."Employee ID") THEN BEGIN
                                       IF TenantMedia7.GET(HREmployee.Signature.MEDIAID) THEN
                                           TenantMedia7.CALCFIELDS(Content);
                                   END;
                           END; *///TODO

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

    trigger OnPreReport()
    begin
        CompanyInformation.GET;
        CompanyInformation.CALCFIELDS(Picture);
    end;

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
        "7thApprover": Text[100];
        "7thApproverdate": DateTime;
        UserRecApp7: Record "User Setup";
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

