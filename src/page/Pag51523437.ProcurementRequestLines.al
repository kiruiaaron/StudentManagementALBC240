

page 51523437 "Procurement Request Lines"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Procurement Request Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field(No; Rec.No)
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field("Unit Price"; Rec."Unit Price")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Procurement Plan"; Rec."Procurement Plan")
                {
                }
                field("Procurement Plan Item"; Rec."Procurement Plan Item")
                {
                }
                field("Budget Line"; Rec."Budget Line")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Supplier Category"; Rec."Supplier Category")
                {
                }
                field("Vendor No"; Rec."Vendor No")
                {
                }
                field(Select; Rec.Select)
                {
                }
                field(Ordered; Rec.Ordered)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Generate Purchase Order")
            {
                Caption = 'Generate Purchase Order';
                Image = CreateBinContent;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    /*ProcReq.RESET;
                    ProcReq.SETRANGE(No,"Requisition No");
                    IF ProcReq.FIND('-') THEN BEGIN
                    
                    ProcReq.TESTFIELD("Requisition No");
                    
                    IF ProcReq."Generate Multiple LPO" THEN BEGIN
                    
                    IF CONFIRM('Are you sure you want to generate Purchase Order for the selected Vendor No '+"Vendor No"+ '?',TRUE) THEN BEGIN
                    
                    IF PurchReq.GET(ProcReq."Requisition No") THEN
                    IF USERID = PurchReq."Assigned User ID" THEN BEGIN
                    
                    ProcReqLines.RESET;
                    ProcReqLines.SETRANGE("Requisition No",ProcReq.No);
                    ProcReqLines.SETRANGE(Ordered,FALSE);
                    ProcReqLines.SETRANGE(Select,TRUE);
                    IF ProcReqLines.FIND('-') THEN BEGIN
                    REPEAT
                    TESTFIELD("Vendor No");
                    TESTFIELD("Supplier Category");
                    
                    
                    {
                    IF PurchReq.GET("Requisition No")  THEN
                    IF PurchReq.Status = PurchReq.Status::Released THEN BEGIN
                    CALCFIELDS("Procurement Amount");
                    PurchReq.CALCFIELDS(Amount);
                    
                    IF "Procurement Amount" > PurchReq.Amount THEN
                    ERROR('The Procurement Amount %1 cannot be more than the Purchase Request Approved Amount %2',"Procurement Amount",PurchReq.Amount);
                    END ELSE ERROR(Text000);
                    }
                    
                       PurchReq.CreatePurchaseOrderProcMethodLines(ProcReqLines);
                    
                    UNTIL ProcReqLines.NEXT = 0;
                    END;
                    END  ELSE ERROR( 'User %1 has not been assigned permission to generate Purchase Order for this requisition',USERID);
                      END ELSE EXIT;
                    
                    
                    
                    END ELSE
                    ERROR('This function is only used when Generate LPO is Checked!');
                    END;
                    *///jk

                end;
            }
        }
    }

    var
        ProcReq: Record "Procurement Request";
        PurchReq: Record "Purchase Req Header";
        ProcReqLines: Record "Procurement Request Lines";
}

