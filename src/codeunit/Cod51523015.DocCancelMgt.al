

codeunit 51523015 "Doc-CancelMgt"
{

    trigger OnRun()
    begin
    end;

    procedure CanceSalesDoc(var Rec: Record 36)
    var
        SalesLine: Record 37;
        ReleaseDoc: Codeunit 414;
    begin
        //This function cancels a sales document irrespective of the type
        Rec.TESTFIELD(Status, Rec.Status::Released);
        //Rec.TESTFIELD(Cancelled, FALSE);//TODO
        Rec.MARK := TRUE;


        ReleaseDoc.PerformManualReopen(Rec);
        WITH Rec DO BEGIN

            SalesLine.RESET;
            SalesLine.SETRANGE(SalesLine."Document Type", "Document Type");
            SalesLine.SETRANGE(SalesLine."Document No.", "No.");
            IF SalesLine.COUNT > 0 THEN BEGIN
                SalesLine.FINDFIRST();
                REPEAT
                    //check qty shipped
                    IF SalesLine."Quantity Shipped" <> 0 THEN BEGIN
                        SalesLine.Quantity := SalesLine."Quantity Shipped";
                    END
                    ELSE BEGIN
                        SalesLine.Quantity := 0;
                    END;
                    SalesLine."Qty. to Ship" := 0;
                    SalesLine."Qty. to Invoice" := 0;
                    SalesLine.MODIFY;
                UNTIL SalesLine.NEXT = 0;
            END;
            //update the document to show that it was cancelled
            //Cancelled := TRUE;//TODO
            //"Cancelled By" := USERID;//TODO
            //"Cancelled Date" := TODAY;//TODO
            MODIFY;
        END;

        ReleaseDoc.PerformManualRelease(Rec);
    end;

    procedure CancelPurchaseDoc(var Rec: Record 38)
    var
        PurchLine: Record 39;
        ReleaseDoc: Codeunit 415;
    begin
        //This function cancels a Purchase Document irrespective of the type

        Rec.TESTFIELD(Rec.Status, Rec.Status::Released);
        //Rec.TESTFIELD(Rec.Cancelled, FALSE);//TODO

        Rec.MARK := TRUE;


        ReleaseDoc.PerformManualReopen(Rec);
        WITH Rec DO BEGIN

            PurchLine.RESET;
            PurchLine.SETRANGE(PurchLine."Document Type", "Document Type");
            PurchLine.SETRANGE(PurchLine."Document No.", "No.");
            IF PurchLine.COUNT > 0 THEN BEGIN
                PurchLine.FINDFIRST();
                REPEAT
                    //check qty shipped
                    IF PurchLine."Quantity Received" <> 0 THEN BEGIN
                        PurchLine.Quantity := PurchLine."Quantity Received";
                    END
                    ELSE BEGIN
                        PurchLine.Quantity := 0;
                    END;
                    PurchLine."Qty. to Receive" := 0;
                    PurchLine."Qty. to Invoice" := 0;
                    PurchLine.MODIFY;
                UNTIL PurchLine.NEXT = 0;
            END;
            /* Cancelled := TRUE;
            "Cancelled By" := USERID;
            "Cancelled Date" := TODAY; *///TODO
            MODIFY;
        END;

        //ReleaseDoc.PerformManualRelease(Rec);
    end;
}

