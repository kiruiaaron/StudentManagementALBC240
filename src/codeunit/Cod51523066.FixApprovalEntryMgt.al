codeunit 51523066 "Fix Approval Entry Mgt"
{
    Permissions = TableData 454=rimd;

    trigger OnRun()
    begin
    end;

    var
       //TODO SharedManagement: Codeunit Programme;

    procedure FixAllMemos()
    var
        MemoHeader: Record "Memo Header";
        EntryNo: Integer;
    begin
        MemoHeader.RESET;
        MemoHeader.SETRANGE("Document Date", 20250101D, TODAY);
        MemoHeader.SETRANGE("Approval Status", MemoHeader."Approval Status"::"Pending Approval");
        IF MemoHeader.FINDSET THEN BEGIN
          REPEAT
            IF IsFullyApproved(MemoHeader."No.") THEN BEGIN
              IF MemoHeader."Approval Status"=MemoHeader."Approval Status"::"Pending Approval" THEN BEGIN
                MemoHeader."Approval Status":=MemoHeader."Approval Status"::Approved;
                MemoHeader.MODIFY;
              END;
            END ELSE BEGIN
              IF NOT HasOpenStatus(MemoHeader."No.") THEN BEGIN
                EntryNo:=GetEntryNoForFirstCreatedStatus(MemoHeader."No.");
                ModifyApprovalEntry(EntryNo);
              END;
            END
          UNTIL MemoHeader.NEXT=0;
        END;
    end;

    procedure FixAllImprests()
    var
        ImprestHeader: Record "Imprest Header";
        EntryNo: Integer;
    begin
        ImprestHeader.RESET;
        ImprestHeader.SETRANGE(Date, 20250101D, TODAY);
        ImprestHeader.SETRANGE(Status, ImprestHeader.Status::"Pending Approval");
        IF ImprestHeader.FINDSET THEN BEGIN
          REPEAT
            IF IsFullyApproved(ImprestHeader."No.") THEN BEGIN
              IF ImprestHeader.Status=ImprestHeader.Status::"Pending Approval" THEN BEGIN
                ImprestHeader.Status:=ImprestHeader.Status::Released;
                ImprestHeader.MODIFY;
              END;
            END ELSE BEGIN
              IF NOT HasOpenStatus(ImprestHeader."No.") THEN BEGIN
                EntryNo:=GetEntryNoForFirstCreatedStatus(ImprestHeader."No.");
                ModifyApprovalEntry(EntryNo);
              END;
            END
          UNTIL ImprestHeader.NEXT=0;
        END;
    end;

    procedure FixAllImprestSurrenders()
    var
        ImprestSurrenderHeader: Record "Imprest Surrender Header";
        EntryNo: Integer;
    begin
        ImprestSurrenderHeader.RESET;
        ImprestSurrenderHeader.SETRANGE("Surrender Date", 20250101D, TODAY);
        ImprestSurrenderHeader.SETRANGE(Status, ImprestSurrenderHeader.Status::"Pending Approval");
        IF ImprestSurrenderHeader.FINDSET THEN BEGIN
          REPEAT
            IF IsFullyApproved(ImprestSurrenderHeader.No) THEN BEGIN
              IF ImprestSurrenderHeader.Status=ImprestSurrenderHeader.Status::"Pending Approval" THEN BEGIN
                ImprestSurrenderHeader.Status:=ImprestSurrenderHeader.Status::Released;
                ImprestSurrenderHeader.MODIFY;
              END;
            END ELSE BEGIN
              IF NOT HasOpenStatus(ImprestSurrenderHeader.No) THEN BEGIN
                EntryNo:=GetEntryNoForFirstCreatedStatus(ImprestSurrenderHeader.No);
                ModifyApprovalEntry(EntryNo);
              END;
            END
          UNTIL ImprestSurrenderHeader.NEXT=0;
        END;
    end;

    procedure FixAllPOs()
    var
        PurchaseHeader: Record "Purchase Header";
        EntryNo: Integer;
    begin
        PurchaseHeader.RESET;
        PurchaseHeader.SETRANGE("Document Date", 20250101D, TODAY);
        PurchaseHeader.SETRANGE(Status, PurchaseHeader.Status::"Pending Approval");
        IF PurchaseHeader.FINDSET THEN BEGIN
          REPEAT
            IF IsFullyApproved(PurchaseHeader."No.") THEN BEGIN
              IF PurchaseHeader.Status=PurchaseHeader.Status::"Pending Approval" THEN BEGIN
                PurchaseHeader.Status:=PurchaseHeader.Status::Released;
                PurchaseHeader.MODIFY;
              END;
            END ELSE BEGIN
              IF NOT HasOpenStatus(PurchaseHeader."No.") THEN BEGIN
                EntryNo:=GetEntryNoForFirstCreatedStatus(PurchaseHeader."No.");
                ModifyApprovalEntry(EntryNo);
              END;
            END
          UNTIL PurchaseHeader.NEXT=0;
        END;
    end;

    procedure FixAllPRs()
    var
        PurchaseReqHeader: Record "Purchase Req Header";
        EntryNo: Integer;
    begin
        PurchaseReqHeader.RESET;
        PurchaseReqHeader.SETRANGE("Document Date", 20250101D, TODAY);
        PurchaseReqHeader.SETRANGE(Status, PurchaseReqHeader.Status::Pending);
        IF PurchaseReqHeader.FINDSET THEN BEGIN
          REPEAT
            IF IsFullyApproved(PurchaseReqHeader."No.") THEN BEGIN
              IF PurchaseReqHeader.Status=PurchaseReqHeader.Status::Pending THEN BEGIN
                PurchaseReqHeader.Status:=PurchaseReqHeader.Status::Approved;
                PurchaseReqHeader.MODIFY;
              END;
            END ELSE BEGIN
              IF NOT HasOpenStatus(PurchaseReqHeader."No.") THEN BEGIN
                EntryNo:=GetEntryNoForFirstCreatedStatus(PurchaseReqHeader."No.");
                ModifyApprovalEntry(EntryNo);
              END;
            END
          UNTIL PurchaseReqHeader.NEXT=0;
        END;
    end;

    procedure FixAllPVs()
    var
        PaymentsHeader: Record "Payments Header";
        EntryNo: Integer;
    begin
        PaymentsHeader.RESET;
        PaymentsHeader.SETRANGE(Date, 20250101D, TODAY);
        PaymentsHeader.SETRANGE(Status, PaymentsHeader.Status::"Pending Approval");
        IF PaymentsHeader.FINDSET THEN BEGIN
          REPEAT
            IF IsFullyApproved(PaymentsHeader."No.") THEN BEGIN
              IF PaymentsHeader.Status=PaymentsHeader.Status::"Pending Approval" THEN BEGIN
                PaymentsHeader.Status:=PaymentsHeader.Status::Released;
                PaymentsHeader.MODIFY;
              END;
            END ELSE BEGIN
              IF NOT HasOpenStatus(PaymentsHeader."No.") THEN BEGIN
                EntryNo:=GetEntryNoForFirstCreatedStatus(PaymentsHeader."No.");
                ModifyApprovalEntry(EntryNo);
              END;
            END
          UNTIL PaymentsHeader.NEXT=0;
        END;
    end;

    procedure FixAllClearances()
    var
        ACAClearance: Record "ACA-Clearance";
        EntryNo: Integer;
    begin
        ACAClearance.RESET;
        ACAClearance.SETRANGE("Clearance Date", 20250101D, TODAY);
        ACAClearance.SETRANGE("Approval Status", ACAClearance."Approval Status"::"Pending Approval");
        IF ACAClearance.FINDSET THEN BEGIN
          REPEAT
            IF IsFullyApproved(ACAClearance."No.") THEN BEGIN
              IF ACAClearance."Approval Status"=ACAClearance."Approval Status"::"Pending Approval" THEN BEGIN
                ACAClearance."Approval Status":=ACAClearance."Approval Status"::Released;
                ACAClearance.MODIFY;
              END;
            END ELSE BEGIN
              IF NOT HasOpenStatus(ACAClearance."No.") THEN BEGIN
                EntryNo:=GetEntryNoForFirstCreatedStatus(ACAClearance."No.");
                ModifyApprovalEntry(EntryNo);
              END;
            END
          UNTIL ACAClearance.NEXT=0;
        END;
    end;

    local procedure IsFullyApproved(DocumentNo: Code[20]) IsFullyApproved: Boolean
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        IsFullyApproved := TRUE;
        CLEAR(ApprovalEntry);

        ApprovalEntry.RESET;
        ApprovalEntry.SETRANGE("Document No.", DocumentNo);
        ApprovalEntry.SETFILTER(Status, '<>%1&<>%2', ApprovalEntry.Status::Canceled, ApprovalEntry.Status::Rejected);
        IF ApprovalEntry.FINDSET THEN
        REPEAT
          IF (ApprovalEntry.Status = ApprovalEntry.Status::Open) OR
              (ApprovalEntry.Status = ApprovalEntry.Status::Created) THEN BEGIN
            IsFullyApproved := FALSE;
            EXIT;
          END;
        UNTIL ApprovalEntry.NEXT = 0;

        EXIT(IsFullyApproved);
    end;

    local procedure HasOpenStatus(DocumentNo: Code[20]) IsOpenExists: Boolean
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        IsOpenExists := FALSE;
        CLEAR(ApprovalEntry);

        ApprovalEntry.RESET;
        ApprovalEntry.SETRANGE("Document No.", DocumentNo);
        ApprovalEntry.SETFILTER(Status, '<>%1&<>%2', ApprovalEntry.Status::Canceled, ApprovalEntry.Status::Rejected);
        IF ApprovalEntry.FINDSET THEN
          REPEAT
            IF ApprovalEntry.Status = ApprovalEntry.Status::Open THEN BEGIN
              IsOpenExists := TRUE;
              EXIT;
            END;
          UNTIL ApprovalEntry.NEXT = 0;
        EXIT(IsOpenExists);
    end;

    local procedure GetEntryNoForFirstCreatedStatus(DocumentNo: Code[20]): Integer
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        CLEAR(ApprovalEntry);

        ApprovalEntry.RESET;
        ApprovalEntry.SETRANGE("Document No.", DocumentNo);
        ApprovalEntry.SETFILTER(Status, '<>%1&<>%2', ApprovalEntry.Status::Canceled, ApprovalEntry.Status::Rejected);
        IF ApprovalEntry.FINDSET THEN
        REPEAT
          IF ApprovalEntry.Status = ApprovalEntry.Status::Created THEN BEGIN
            EXIT(ApprovalEntry."Entry No.");
          END;
        UNTIL ApprovalEntry.NEXT = 0;
    end;

    local procedure ModifyApprovalEntry(EntryNo: Integer)
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        CLEAR(ApprovalEntry);

        IF ApprovalEntry.GET(EntryNo) THEN BEGIN
          ApprovalEntry.Status := ApprovalEntry.Status::Open;
          IF ApprovalEntry.MODIFY(TRUE) THEN
            MESSAGE('Approval Entry Updated Successfully')
          ELSE
             MESSAGE('Approval Entry NOT Updated')
        END ELSE
          ERROR('Approval Entry not found.');
    end;

    [EventSubscriber(ObjectType::Table, 454, 'OnAfterModifyEvent', '', false, false)]
    local procedure NotifyUserOnApprovalEntryStatus(var Rec: Record "Approval Entry";var xRec: Record "Approval Entry";RunTrigger: Boolean)
    var
        UserSetup: Record "User Setup";
        HREmployee: Record "HR Employee";
        SenderNameTxt: Label 'KCAU Approvals';
        SubjectTxt: Label 'KCAU Approval Status-%1';
        Subject: Text[100];
        Body: Text;
        BodyTxt: Label 'Dear %1,Your document %2 has been %3 by %4';
    begin
        IF Rec."Document Type"=Rec."Document Type"::Payment THEN
          EXIT;

        IF Rec.Status IN [Rec.Status::Canceled,Rec.Status::Created,Rec.Status::Open] THEN
          EXIT;

        IF NOT UserSetup.GET(Rec."Sender ID") THEN
          EXIT;
        IF NOT HREmployee.GET(UserSetup."Employee ID") THEN
          EXIT;

        IF NOT IsValidEmail(HREmployee."Company E-Mail") THEN
          EXIT;
        IF Rec.Status=Rec.Status::Approved THEN
          Body:=STRSUBSTNO(BodyTxt,Rec."Sender ID",Rec."Document No.",'approved',Rec."Approver ID");
        IF Rec.Status=Rec.Status::Rejected THEN
          Body:=STRSUBSTNO(BodyTxt,Rec."Sender ID",Rec."Document No.",'rejected',Rec."Approver ID");

        Subject:=STRSUBSTNO(SubjectTxt,Rec."Document No.");
      //TODO  SharedManagement.SendEmail(SenderNameTxt,HREmployee."Company E-Mail",Subject,Body);
    end;

    local procedure IsValidEmail(Email: Text[100]): Boolean
    var
      //TODO  RegEx: DotNet Regex0;
    begin
        //TODO RegEx := RegEx.Regex('^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,4}$');
        //TODO EXIT(RegEx.IsMatch(Email));
    end;
}

