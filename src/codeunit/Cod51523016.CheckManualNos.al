

codeunit 51523016 "Check Manual Nos"
{

    trigger OnRun()
    begin
    end;

    procedure SalesOrderNoUsed(var OrderNo: Code[20]) Used: Boolean
    var
        SalesInvHeader: Record 112;
    begin
        //check if the order number has already been used within the system
        Used := FALSE;
        SalesInvHeader.RESET;
        SalesInvHeader.SETRANGE(SalesInvHeader."Order No.", OrderNo);
        IF SalesInvHeader.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;
    end;

    procedure InvoiceNoUsed(var InvoiceNo: Code[20]) Used: Boolean
    var
        SalesInvHeader: Record 112;
    begin
        //check if the order number has already been used within the system
        Used := FALSE;
        SalesInvHeader.RESET;
        SalesInvHeader.SETRANGE(SalesInvHeader."Pre-Assigned No.", InvoiceNo);
        IF SalesInvHeader.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;
    end;

    procedure CreditMemoUsed(var CrMemoNo: Code[20]) Used: Boolean
    var
        SalesCrMemo: Record 114;
    begin
        //check if the credit memo number has already been used within the system
        Used := FALSE;
        SalesCrMemo.RESET;
        SalesCrMemo.SETRANGE(SalesCrMemo."Pre-Assigned No.", CrMemoNo);
        IF SalesCrMemo.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;
    end;

    procedure SalesReturnNoUsed(var ReturnNo: Code[20]) Used: Boolean
    var
        SalesReturn: Record 6660;
    begin
        //check if the sales return order has been used in the system
        Used := FALSE;
        SalesReturn.RESET;
        SalesReturn.SETRANGE(SalesReturn."Return Order No.", ReturnNo);
        IF SalesReturn.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;
    end;

    procedure WhsePostedShipmentNoUsed(var ShipNo: Code[20]) Used: Boolean
    var
        PostedWhseShpmtHeader: Record 7322;
    begin
        //check if the warehouse shipment header no has already been used
        Used := FALSE;
        PostedWhseShpmtHeader.RESET;
        PostedWhseShpmtHeader.SETRANGE(PostedWhseShpmtHeader."Whse. Shipment No.", ShipNo);
        IF PostedWhseShpmtHeader.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;
    end;

    procedure WhsePostedReceiptNoUsed(var ReceiptNo: Code[20]) Used: Boolean
    var
        WhsePostedRcptHeader: Record 7318;
    begin
        //check if the warehuse receipt number has already been used
        Used := FALSE;
        WhsePostedRcptHeader.RESET;
        WhsePostedRcptHeader.SETRANGE(WhsePostedRcptHeader."Whse. Receipt No.", ReceiptNo);
        IF WhsePostedRcptHeader.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;
    end;

    procedure TransferOrderNoUsed(var TransferOrderNo: Code[20]) Used: Boolean
    var
        TransferReceipt: Record 5746;
        TransferShipment: Record 5744;
    begin
        //check if the transfer order number has already been used
        Used := FALSE;
        TransferReceipt.RESET;
        TransferReceipt.SETRANGE(TransferReceipt."Transfer Order No.", TransferOrderNo);
        IF TransferReceipt.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;

        TransferShipment.RESET;
        TransferShipment.SETRANGE(TransferShipment."Transfer Order No.", TransferOrderNo);
        IF TransferShipment.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;
    end;

    procedure PurchaseOrderNoUsed(var PurchOrderNo: Code[20]) Used: Boolean
    var
        PurchInv: Record 122;
    begin
        //check if the purchase order number has been used within the system
        Used := FALSE;
        PurchInv.RESET;
        PurchInv.SETRANGE(PurchInv."Order No.", PurchOrderNo);
        IF PurchInv.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;
    end;

    procedure PurchaseInvoiceNoUsed(var InvoiceNo: Code[20]) Used: Boolean
    var
        PurchInvHeader: Record 122;
    begin
        //check if the purchase invoice number has been used within the system
        Used := FALSE;
        PurchInvHeader.RESET;
        PurchInvHeader.SETRANGE(PurchInvHeader."Pre-Assigned No.", InvoiceNo);
        IF PurchInvHeader.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;
    end;

    procedure PurchaseReturnOrderNoUsed(var ReturnOrderNo: Code[20]) Used: Boolean
    var
        RetOrder: Record 6650;
    begin
        //check if the return order number has been used within the system
        Used := FALSE;
        RetOrder.RESET;
        RetOrder.SETRANGE(RetOrder."Return Order No.", ReturnOrderNo);
        IF RetOrder.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;
    end;

    procedure PurchaseCreditMemoNoUsed(var CrMemoNo: Code[20]) Used: Boolean
    var
        CrMemo: Record 124;
    begin
        //check if the credit memo number has already been used within the system
        Used := FALSE;
        CrMemo.RESET;
        CrMemo.SETRANGE(CrMemo."Pre-Assigned No.", CrMemoNo);
        IF CrMemo.COUNT > 0 THEN BEGIN
            Used := TRUE;
        END
        ELSE BEGIN
            Used := FALSE;
        END;
    end;
}

