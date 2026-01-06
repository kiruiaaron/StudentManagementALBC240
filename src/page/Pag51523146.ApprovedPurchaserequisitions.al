page 51523146 "Approved Purchase requisitions"
{
    CardPageID = "Approved Purchase Req Header";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Purchase Req Header";
    SourceTableView = WHERE(Status=FILTER(Approved));

    layout
    {
        area(content)
        {
            repeater("")
            {
                field("No.";Rec."No.")
                {
                }
                field("Document Date";Rec."Document Date")
                {
                }
                field("Date Requisitioned";Rec."Date Requisitioned")
                {
                }
                field("Proc Officer ID";Rec."Proc Officer ID")
                {
                }
                field("Date Allocated";Rec."Date Allocated")
                {
                }
                field("Date Required";Rec."Date Required")
                {
                }
                field("Requisitioned By";Rec."Requisitioned By")
                {
                }
                field(Campus;Rec.Campus)
                {
                }
                field(Remarks;Rec.Remarks)
                {
                }
                field("Entered By";Rec."Entered By")
                {
                }
                field("Units Due";Rec."Units Due")
                {
                    Visible = false;
                }
                field("Units Issued";Rec."Units Issued")
                {
                    Visible = false;
                }
                field(Status;Rec.Status)
                {
                }
                field("No. Series";Rec."No. Series")
                {
                    Visible = false;
                }
                field(Remaining;Rec.Remaining)
                {
                    Visible = false;
                }
                field(Select;Rec.Select)
                {
                    Visible = false;
                }
                field("Prepared By";Rec."Prepared By")
                {
                    Visible = false;
                }
                field("Date Prepared";Rec."Date Prepared")
                {
                    Visible = false;
                }
                field("Time Prepared";Rec."Time Prepared")
                {
                    Visible = false;
                }
                field(AppStatus;Rec.AppStatus)
                {
                    Visible = false;
                }
                field(Department;Rec.Department)
                {
                }
                field("Dept. Name";Rec."Dept. Name")
                {
                    Visible = false;
                }
                field(PoNo;PoNo)
                {
                    Caption = 'PO No.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        PoNo:='';
        PurchaseHeaderRec.RESET;
      //todo  PurchaseHeaderRec.SETRANGE("PRN No",Rec."No.");
        PurchaseHeaderRec.SETRANGE("Document Type",PurchaseHeaderRec."Document Type"::Order);
        IF PurchaseHeaderRec.FINDFIRST THEN
          PoNo:=PurchaseHeaderRec."No.";
    end;

    var
        PoNo: Code[20];
        PurchaseHeaderRec: Record "Purchase Header";
}

