

page 51523554 "Pending approvals Cues"
{
    PageType = CardPart;
    SourceTable = "Approvals Cue";

    layout
    {
        area(content)
        {
            cuegroup("Pending Approvals")
            {
                Caption = 'Pending Approvals';
                field("Pending Purchase Requitions"; Rec.Preq)
                {
                    Caption = 'Pending Purchase Requitions';

                    trigger OnDrillDown()
                    begin
                        Preqsto;
                    end;
                }
                field("Pending Purchase Orders"; Rec.PO)
                {
                    Caption = 'Pending Purchase Orders';

                    trigger OnDrillDown()
                    begin
                        PurchOrders;
                    end;
                }
                field("Pending Imprest Approvals"; Rec.IMP)
                {
                    Caption = 'Pending Facilitation/Imprest Approvals';

                    trigger OnDrillDown()
                    begin
                        Imprest;
                    end;
                }
                field("Pending Payment Vouchers"; Rec.PVS)
                {
                    Caption = 'Pending Payment Vouchers';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.RESET;
        IF NOT Rec.GET THEN BEGIN
            REC.INIT;
            rEC.INSERT;
        END;
    end;

    var
        ApprovalEntry: Record "Approval Entry";
      //todo  RequeststoApprovePage: Page "654";

    local procedure Preqsto()
    begin
        ApprovalEntry.RESET;
        ApprovalEntry.SETFILTER("Approval Code", '%1', 'MS-SQAPW-02-ICT');
        ApprovalEntry.SETFILTER("Approver ID", '%1', USERID);
        // RequeststoApprovePage.SETTABLEVIEW(ApprovalEntry);
        // RequeststoApprovePage.RUN;//todo
    end;

    local procedure PurchOrders()
    begin
        ApprovalEntry.RESET;
        ApprovalEntry.SETFILTER("Approval Code", '%1', 'MS-POAPW-01 MAIN ICT');
        ApprovalEntry.SETFILTER("Approver ID", '%1', USERID);
        // RequeststoApprovePage.SETTABLEVIEW(ApprovalEntry);
        // RequeststoApprovePage.RUN;//todo
    end;

    local procedure Imprest()
    begin
        ApprovalEntry.RESET;
        ApprovalEntry.SETFILTER("Approval Code", '%1', 'MS-SQAPW-01');
        ApprovalEntry.SETFILTER("Approver ID", '%1', USERID);
        // RequeststoApprovePage.SETTABLEVIEW(ApprovalEntry);
        // RequeststoApprovePage.RUN;//todo
    end;
}

