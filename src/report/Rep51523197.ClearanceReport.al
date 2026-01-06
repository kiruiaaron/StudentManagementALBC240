

report 51523197 "Clearance Report"
{
    RDLCLayout = './src/reportLayouts/Clearance Report.rdlc';
    WordLayout = './src/reportLayouts/Clearance Report.docx';
    DefaultLayout = Word;

    dataset
    {
        dataitem("ACA-Clearance"; "ACA-Clearance")
        {
            RequestFilterFields = "No.";
            column(No_ACAClearance; "ACA-Clearance"."No.")
            {
            }
            column(Programme_ACAClearance; "ACA-Clearance".Programme)
            {
            }
            column(Name_ACAClearance; "ACA-Clearance".Name)
            {
            }
            column(GlobalDimension1Code_ACAClearance; "ACA-Clearance"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_ACAClearance; "ACA-Clearance"."Global Dimension 2 Code")
            {
            }
            column(ClearedforGraduation_ACAClearance; "ACA-Clearance"."Cleared for Graduation")
            {
            }
            column(GraduationPeriod_ACAClearance; "ACA-Clearance"."Graduation Period")
            {
            }
            column(UnitsCleared_ACAClearance; "ACA-Clearance"."Units Cleared")
            {
            }
            column(GraduationClearedDate_ACAClearance; "ACA-Clearance"."Graduation Cleared Date")
            {
            }
            column(GraduationClearedBy_ACAClearance; "ACA-Clearance"."Graduation Cleared By")
            {
            }
            column(ClearanceStatus_ACAClearance; "ACA-Clearance"."Clearance Status")
            {
            }
            column(ClearanceInitiatedBy_ACAClearance; "ACA-Clearance"."Clearance Initiated By")
            {
            }
            column(ClearanceInitiatedDate_ACAClearance; "ACA-Clearance"."Clearance Initiated Date")
            {
            }
            column(ClearanceInitiatedTime_ACAClearance; "ACA-Clearance"."Clearance Initiated Time")
            {
            }
            column(ClearanceSemester_ACAClearance; "ACA-Clearance"."Clearance Semester")
            {
            }
            column(ClearanceAcademicYear_ACAClearance; "ACA-Clearance"."Clearance Academic Year")
            {
            }
            column(IntakeCode_ACAClearance; "ACA-Clearance"."Intake Code")
            {
            }
            column(ClearanceReason_ACAClearance; "ACA-Clearance"."Clearance Reason")
            {
            }
            column(BalanceLCY_ACAClearance; "ACA-Clearance"."Balance (LCY)")
            {
            }
            column(PhoneNo_ACAClearance; "ACA-Clearance"."Phone No.")
            {
            }
            column(Gender_ACAClearance; "ACA-Clearance".Gender)
            {
            }
            column(ClearanceDate_ACAClearance; "ACA-Clearance"."Clearance Date")
            {
            }
            column(ProgrammeDepartment_ACAClearance; "ACA-Clearance"."Programme Department")
            {
            }
            column(ProgrammeName_ACAClearance; "ACA-Clearance"."Programme Name")
            {
            }
            column(PendingApprover_ACAClearance; "ACA-Clearance"."Pending Approver")
            {
            }
            column(ApprovalStatus_ACAClearance; "ACA-Clearance"."Approval Status")
            {
            }
            column(Department_ACAClearance; "ACA-Clearance".Department)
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

            trigger OnAfterGetRecord()
            begin
                ApprovalEntries.RESET;
                //ApprovalEntries.SETRANGE(ApprovalEntries."Table ID",50002);
                ApprovalEntries.SETRANGE(ApprovalEntries."Document No.", "ACA-Clearance"."No.");
                ApprovalEntries.SETRANGE(ApprovalEntries.Status, ApprovalEntries.Status::Approved);
                IF ApprovalEntries.FIND('-') THEN //BEGIN
                BEGIN
                    i := 0;
                    REPEAT
                        i := i + 1;
                        IF ApprovalEntries."Sequence No." = 1 THEN BEGIN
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
                               //TODO UserRecApp3.CALCFIELDS(UserRecApp3.Picture);
                        END;

                        IF ApprovalEntries."Sequence No." = 3 THEN BEGIN
                            "4thApprover" := ApprovalEntries."Approver ID";
                            "4thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp4.GET("4thApprover") THEN;
                               //TODO UserRecApp4.CALCFIELDS(UserRecApp4.Picture);

                        END;
                        IF ApprovalEntries."Sequence No." = 4 THEN BEGIN
                            "5thApprover" := ApprovalEntries."Approver ID";
                            "5thApproverdate" := ApprovalEntries."Last Date-Time Modified";
                            IF UserRecApp5.GET("5thApprover") THEN;
                                //TODO UserRecApp5.CALCFIELDS(UserRecApp5.Picture);

                        END;





                    UNTIL ApprovalEntries.NEXT = 0;
                END;

                //Get Signatures from the UserSetup Table****End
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
        "4thApprover": Text[100];
        "4thApproverdate": DateTime;
        UserRecApp4: Record "User Setup";
        "5thApprover": Text[100];
        "5thApproverdate": DateTime;
        UserRecApp5: Record "User Setup";
}

