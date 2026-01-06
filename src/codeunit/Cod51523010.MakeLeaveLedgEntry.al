

codeunit 51523010 "Make Leave Ledg. Entry"
{

    trigger OnRun()
    begin
    end;

   /*  procedure CopyFromJnlLine(var InsCoverageLedgEntry: Record "39006105";var InsuranceJnlLine: Record "39006118")
    begin
        WITH InsCoverageLedgEntry DO BEGIN
          "User ID" := USERID;
          "Leave Application No." := InsuranceJnlLine."Leave Application No.";
          "Staff No." := InsuranceJnlLine."Staff No.";
          "Staff Name" := InsuranceJnlLine."Staff Name";
          "Posting Date" := InsuranceJnlLine."Posting Date";
          "Leave Recalled No.":=InsuranceJnlLine."Leave Recalled No.";
          "Leave Entry Type" := InsuranceJnlLine."Leave Entry Type";
          "Leave Type":=InsuranceJnlLine."Leave Type Code";
          "Leave Approval Date" := InsuranceJnlLine."Leave Approval Date";
          IF "Leave Approval Date" = 0D THEN
            "Leave Approval Date" := "Posting Date";
          "Document No." :=  InsuranceJnlLine."Document No.";
          "External Document No." := InsuranceJnlLine."External Document No.";
          IF InsuranceJnlLine."Leave Entry Type"=InsuranceJnlLine."Leave Entry Type"::Negative THEN BEGIN
          "Leave Transaction Type":=InsuranceJnlLine."Negative Transaction Type";

          "No. of days" := InsuranceJnlLine."No. of Days"*-1
         END ELSE
          "Leave Transaction Type":=InsuranceJnlLine."Positive Transaction Type";
          "No. of days" := InsuranceJnlLine."No. of Days";
          "Leave Posting Description" := InsuranceJnlLine.Description;
          "Global Dimension 1 Code" := InsuranceJnlLine."Shortcut Dimension 1 Code";
          "Global Dimension 2 Code" := InsuranceJnlLine."Shortcut Dimension 2 Code";
          "Source Code" := InsuranceJnlLine."Source Code";
          "Journal Batch Name" := InsuranceJnlLine."Journal Batch Name";
          "Reason Code" := InsuranceJnlLine."Reason Code";
          "Disposed FA" := SetDisposedFA(InsCoverageLedgEntry."Staff No.");
          "No. Series" := InsuranceJnlLine."Posting No. Series";
        END;
    end;

    procedure CopyFromInsuranceCard(var InsCoverageLedgEntry: Record "39006105";var Insurance: Record "39006175")
    begin
        /*WITH InsCoverageLedgEntry DO BEGIN
          "FA Class Code" := Insurance."FA Class Code";
          "FA Subclass Code" := Insurance."FA Subclass Code";
          "FA Location Code" := Insurance."FA Location Code";
          "Location Code" := Insurance."Location Code";
        END;

    end;

    procedure SetDisposedFA(FANo: Code[20]): Boolean
    var
        FASetup: Record "39006146";
    begin
        FASetup.GET;
        FASetup.TESTFIELD("Insurance Depr. Book");
        IF FADeprBook.GET(FANo,FASetup."Insurance Depr. Book") THEN
          EXIT(FADeprBook."Disposal Date" > 0D)
        ELSE
          EXIT(FALSE);
         

    end;

    procedure UpdateLeaveApp(LeaveCode: Code[20];Status: Option)
    var
        LeaveApplication: Record "39006175";
    begin
    end; *///TODO
}

