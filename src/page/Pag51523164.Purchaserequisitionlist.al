
page 51523164 "Purchase requisition list"
{
    CardPageID = "Purchase Req Header";
    DeleteAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Purchase Req Header";
    SourceTableView = WHERE(Status = FILTER('New | Pending'));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Date Requisitioned"; Rec."Date Requisitioned")
                {
                }
                field("Date Required"; Rec."Date Required")
                {
                }
                field("Requisitioned By"; Rec."Requisitioned By")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Entered By"; Rec."Entered By")
                {
                }
                field("Units Due"; Rec."Units Due")
                {
                }
                field("Units Issued"; Rec."Units Issued")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("No. Series"; Rec."No. Series")
                {
                }
                field(Remaining; Rec.Remaining)
                {
                }
                field(Select; Rec.Select)
                {
                }
                field("Prepared By"; Rec."Prepared By")
                {
                }
                field("Date Prepared"; Rec."Date Prepared")
                {
                }
                field("Time Prepared"; Rec."Time Prepared")
                {
                }
                field(AppStatus; Rec.AppStatus)
                {
                }
                field(Department; Rec.Department)
                {
                }
                field("Dept. Name"; Rec."Dept. Name")
                {
                }
                field("Proc Officer ID"; Rec."Proc Officer ID")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.SETFILTER("Requisitioned By", USERID);
    end;
}

